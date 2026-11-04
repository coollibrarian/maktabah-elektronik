-- ====================================================================
-- Maktabah Elektronik — Bagian 2 (Entri 229-456)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.2',
            'Aneka Ragam tentang Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.2 Aneka Ragam tentang Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Pengolahan dan analisis data perpustakaan dan ilmu informasi, pengolahan dan analisis data arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.2 Aneka Ragam tentang Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Pengolahan dan analisis data perpustakaan dan ilmu informasi, pengolahan dan analisis data arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.21',
            'Statistik Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.21 Statistik Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Statistik arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.21 Statistik Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Statistik arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.25',
            'Direktori Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.25 Direktori Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Direktori arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.25 Direktori Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Direktori arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.3',
            'Kamus Perpustakaan dan Ilmu Informasi, Ensiklopedia Perpustakaan dan Ilmu Informasi, Konkordans Perpustakaan dan',
            NULL,
            '020.3 Kamus Perpustakaan dan Ilmu Informasi, Ensiklopedia Perpustakaan dan Ilmu Informasi, Konkordans Perpustakaan dan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Ilmu Informasi"},{"type":"note","text":"Kamus arsip dan kearsipan, ensiklopedia arsip dan kearsipan, konkordans arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.3 Kamus Perpustakaan dan Ilmu Informasi, Ensiklopedia Perpustakaan dan Ilmu Informasi, Konkordans Perpustakaan dan"}]'::jsonb,
            1,
            'Ilmu Informasi
Kamus arsip dan kearsipan, ensiklopedia arsip dan kearsipan, konkordans arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.5',
            'Terbitan Berseri Perpustakaan dan Ilmu Informasi, Terbitan Berkala Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.5 Terbitan Berseri Perpustakaan dan Ilmu Informasi, Terbitan Berkala Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Majalah perpustakaan dan ilmu informasi, jurnal perpustakaan dan ilmu informasi, buletin perpustakaan dan ilmu informasi masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.5 Terbitan Berseri Perpustakaan dan Ilmu Informasi, Terbitan Berkala Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Majalah perpustakaan dan ilmu informasi, jurnal perpustakaan dan ilmu informasi, buletin perpustakaan dan ilmu informasi masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.62',
            'Organisasi Perpustakaan dan Informasi',
            NULL,
            '020.62 Organisasi Perpustakaan dan Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Organisasi arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.62 Organisasi Perpustakaan dan Informasi"}]'::jsonb,
            2,
            'Organisasi arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.7',
            'Pendidikan Ilmu Perpustakaan, Pelatihan Ilmu Perpustakaan',
            NULL,
            '020.7 Pendidikan Ilmu Perpustakaan, Pelatihan Ilmu Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Pendidikan ilmu arsip dan kearsipan, pelatihan ilmu arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.7 Pendidikan Ilmu Perpustakaan, Pelatihan Ilmu Perpustakaan"}]'::jsonb,
            2,
            'Pendidikan ilmu arsip dan kearsipan, pelatihan ilmu arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.72',
            'Riset Penelitian Ilmu Perpustakaan, Riset Penelitian Perpustakaan, Eksperimen Perpustakaan',
            NULL,
            '020.72 Riset Penelitian Ilmu Perpustakaan, Riset Penelitian Perpustakaan, Eksperimen Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Riset penelitian arsip dan kearsipan, eksperimen arsip dan kearsipan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":2,"raw_title":"020.72 Riset Penelitian Ilmu Perpustakaan, Riset Penelitian Perpustakaan, Eksperimen Perpustakaan"}]'::jsonb,
            2,
            'Riset penelitian arsip dan kearsipan, eksperimen arsip dan kearsipan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.9',
            'Sejarah Ilmu Perpustakaan, Sejarah Perpustakaan, Lokasi Geografis Tertentu Ilmu Perpustakaan, Lokasi Geografis',
            NULL,
            '020.9 Sejarah Ilmu Perpustakaan, Sejarah Perpustakaan, Lokasi Geografis Tertentu Ilmu Perpustakaan, Lokasi Geografis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Tertentu Perpustakaan"},{"type":"note","text":"Perbandingan ilmu kepustakawanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah arsip dan kearsipan, lokasi geografis tertentu arsip dan kearsipan."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu perpustakaan di Indonesia 020.9598, sejarah perpustakaan di indonesia 020.9598, ilmu arsip dan kearsipan di Indonesia"},{"type":"note","text":"020.9598, sejarah arsip dan kearsipan di Indonesia 020.9598."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"020.9 Sejarah Ilmu Perpustakaan, Sejarah Perpustakaan, Lokasi Geografis Tertentu Ilmu Perpustakaan, Lokasi Geografis"}]'::jsonb,
            3,
            'Tertentu Perpustakaan
Perbandingan ilmu kepustakawanan masuk ke kelas ini.
Begitu juga sejarah arsip dan kearsipan, lokasi geografis tertentu arsip dan kearsipan.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu perpustakaan di Indonesia 020.9598, sejarah perpustakaan di indonesia 020.9598, ilmu arsip dan kearsipan di Indonesia
020.9598, sejarah arsip dan kearsipan di Indonesia 020.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.92',
            'Pustakawan, Arsiparis',
            NULL,
            '020.92 Pustakawan, Arsiparis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Nomor opsional: 920.2 biografi pustakawan, biografi arsiparis, biografi kolektor buku."},{"type":"note","text":"Kolektor buku masuk ke kelas ini."},{"type":"note","text":"Hubungan Perpustakaan, Kearsipan, Pusat Informasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"020.92 Pustakawan, Arsiparis"}]'::jsonb,
            3,
            'Nomor opsional: 920.2 biografi pustakawan, biografi arsiparis, biografi kolektor buku.
Kolektor buku masuk ke kelas ini.
Hubungan Perpustakaan, Kearsipan, Pusat Informasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.2',
            'Hubungan Perpustakaan dengan Masyarakat',
            NULL,
            '021.2 Hubungan Perpustakaan dengan Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021.2 Hubungan Perpustakaan dengan Masyarakat"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.3',
            'Hubungan Perpustakaan dengan Lembaga Pendidikan',
            NULL,
            '021.3 Hubungan Perpustakaan dengan Lembaga Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Hubungan perpustakaan dengan museum masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021.3 Hubungan Perpustakaan dengan Lembaga Pendidikan"}]'::jsonb,
            3,
            'Hubungan perpustakaan dengan museum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.6',
            'Kerjasama Perpustakaan, Jaringan Antarperpustakaan',
            NULL,
            '021.6 Kerjasama Perpustakaan, Jaringan Antarperpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021.6 Kerjasama Perpustakaan, Jaringan Antarperpustakaan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.64',
            'Pusat Bibliografi',
            NULL,
            '021.64 Pusat Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021.64 Pusat Bibliografi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.7',
            'Promosi Perpustakaan, Promosi Arsip, Promosi Pusat Informasi',
            NULL,
            '021.7 Promosi Perpustakaan, Promosi Arsip, Promosi Pusat Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Humas perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"021.7 Promosi Perpustakaan, Promosi Arsip, Promosi Pusat Informasi"}]'::jsonb,
            4,
            'Humas perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021.8',
            'Kerjasama Perpustakaan dengan Pemerintah',
            NULL,
            '021.8 Kerjasama Perpustakaan dengan Pemerintah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '021' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bantuan pemerintah untuk perpustakaan masuk ke kelas ini."},{"type":"note","text":"Administrasi Fisik Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"021.8 Kerjasama Perpustakaan dengan Pemerintah"}]'::jsonb,
            4,
            'Bantuan pemerintah untuk perpustakaan masuk ke kelas ini.
Administrasi Fisik Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.1',
            'Lokasi Perpustakaan',
            NULL,
            '022.1 Lokasi Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Denah perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.1 Lokasi Perpustakaan"}]'::jsonb,
            4,
            'Denah perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.3',
            'Gedung Perpustakaan, Bangunan Perpustakaan, Ruang Perpustakaan',
            NULL,
            '022.3 Gedung Perpustakaan, Bangunan Perpustakaan, Ruang Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Perencanaan gedung perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.3 Gedung Perpustakaan, Bangunan Perpustakaan, Ruang Perpustakaan"}]'::jsonb,
            4,
            'Perencanaan gedung perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.4',
            'Rak Buku Perpustakaan',
            NULL,
            '022.4 Rak Buku Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.4 Rak Buku Perpustakaan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.7',
            'Pencahayaan Perpustakaan, Tata Cahaya Perpustakaan',
            NULL,
            '022.7 Pencahayaan Perpustakaan, Tata Cahaya Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.7 Pencahayaan Perpustakaan, Tata Cahaya Perpustakaan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.8',
            'Pemanasan Perpustakaan, Ventilasi Perpustakaan, AC Perpustakaan',
            NULL,
            '022.8 Pemanasan Perpustakaan, Ventilasi Perpustakaan, AC Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.8 Pemanasan Perpustakaan, Ventilasi Perpustakaan, AC Perpustakaan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022.9',
            'Perlengkapan Perpustakaan, Perabot Perpustakaan, Peralatan Perpustakaan',
            NULL,
            '022.9 Perlengkapan Perpustakaan, Perabot Perpustakaan, Peralatan Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '022' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Meja baca perpustakaan, berbagai perabotan perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022.9 Perlengkapan Perpustakaan, Perabot Perpustakaan, Peralatan Perpustakaan"}]'::jsonb,
            4,
            'Meja baca perpustakaan, berbagai perabotan perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.2',
            'Profesional di Perpustakaan, Pustakawan Profesional',
            NULL,
            '023.2 Profesional di Perpustakaan, Pustakawan Profesional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Konsultan perpustakaan, sistem analis perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.2 Profesional di Perpustakaan, Pustakawan Profesional"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan
Konsultan perpustakaan, sistem analis perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.3',
            'Teknisi Perpustakaan',
            NULL,
            '023.3 Teknisi Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.3 Teknisi Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.4',
            'Profesi Administratif Perpustakaan',
            NULL,
            '023.4 Profesi Administratif Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.4 Profesi Administratif Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.7',
            'Job Deskripsi Perpustakaan',
            NULL,
            '023.7 Job Deskripsi Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.7 Job Deskripsi Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.8',
            'Manajemen Pelatihan Layanan Perpustakaan',
            NULL,
            '023.8 Manajemen Pelatihan Layanan Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.8 Manajemen Pelatihan Layanan Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023.9',
            'Bagian dari Manajemen Personalia Perpustakaan',
            NULL,
            '023.9 Bagian dari Manajemen Personalia Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '023' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Peraturan perpustakaan, kode etik perpustakaan, rekruitmen dan seleksi pustakawan, peraturan angka kredit pustakawan, tunjangan"},{"type":"note","text":"fungsional pustakawan masuk ke kelas ini."},{"type":"note","text":"Begitu juga sertifikasi pustakawan, kompetensi pustakawan."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023.9 Bagian dari Manajemen Personalia Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan
Peraturan perpustakaan, kode etik perpustakaan, rekruitmen dan seleksi pustakawan, peraturan angka kredit pustakawan, tunjangan
fungsional pustakawan masuk ke kelas ini.
Begitu juga sertifikasi pustakawan, kompetensi pustakawan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.04',
            'Sistem Penyimpanan dan Temu Kembali Informasi',
            NULL,
            '025.04 Sistem Penyimpanan dan Temu Kembali Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang katalog terpasang terintegrasi, sistem otomatisasi perpustakaan, sistem informasi manajemen"},{"type":"note","text":"perpustakaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga komputerisasi perpustakaan dan ilmu informasi, komputerisasi arsip, katalog online perpustakaan, online public access"},{"type":"note","text":"catalog/OPAC."},{"type":"example","text":"Contoh: Senayan Library Management System/SLiMS, Library Automation Service/LASer, Athenaeum Light, Integrated Library"},{"type":"note","text":"System/Inlis, dan lain-lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.04 Sistem Penyimpanan dan Temu Kembali Informasi"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang katalog terpasang terintegrasi, sistem otomatisasi perpustakaan, sistem informasi manajemen
perpustakaan masuk ke kelas ini.
Begitu juga komputerisasi perpustakaan dan ilmu informasi, komputerisasi arsip, katalog online perpustakaan, online public access
catalog/OPAC.
Contoh: Senayan Library Management System/SLiMS, Library Automation Service/LASer, Athenaeum Light, Integrated Library
System/Inlis, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.06',
            'Sistem Penyimpanan Informasi dengan Tema Tertentu',
            NULL,
            '025.06 Sistem Penyimpanan Informasi dengan Tema Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Perpustakaan digital dengan tema tertentu masuk ke kelas ini."},{"type":"example","text":"Contoh: MEDLINE."},{"type":"note","text":"Administrasi Perpustakaan, Manajemen Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.06 Sistem Penyimpanan Informasi dengan Tema Tertentu"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan
Perpustakaan digital dengan tema tertentu masuk ke kelas ini.
Contoh: MEDLINE.
Administrasi Perpustakaan, Manajemen Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.1',
            'Administrasi Perpustakaan, Manajemen Perpustakaan',
            NULL,
            '025.1 Administrasi Perpustakaan, Manajemen Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang manajemen perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.1 Administrasi Perpustakaan, Manajemen Perpustakaan"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang manajemen perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.11',
            'Keuangan Perpustakaan',
            NULL,
            '025.11 Keuangan Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":6,"raw_title":"025.11 Keuangan Perpustakaan"}]'::jsonb,
            6,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.12',
            'Layanan Duplikasi, Layanan Reprografi',
            NULL,
            '025.12 Layanan Duplikasi, Layanan Reprografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Layanan fotokopi, layanan pencetakan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.12 Layanan Duplikasi, Layanan Reprografi"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Layanan fotokopi, layanan pencetakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.17',
            'Administrasi Koleksi dari Bahan Khusus',
            NULL,
            '025.17 Administrasi Koleksi dari Bahan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang pengolahan koleksi dari bahan khusus, pengolahan bahan pustaka masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengolahan bahan nonbuku."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.17 Administrasi Koleksi dari Bahan Khusus"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang pengolahan koleksi dari bahan khusus, pengolahan bahan pustaka masuk ke kelas ini.
Begitu juga pengolahan bahan nonbuku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.19',
            'Administrasi Koleksi di Perpustakaan Tertentu',
            NULL,
            '025.19 Administrasi Koleksi di Perpustakaan Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pengolahan bahan pustaka di perpustakaan tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 025.19 dengan mengikuti angka 02 notasi 026-027."},{"type":"example","text":"Contoh: administrasi koleksi dan pengolahan bahan pustaka di perpustakaan sekolah dasar 025.1978222 (bukan 025.190278222)."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.19 Administrasi Koleksi di Perpustakaan Tertentu"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Pengolahan bahan pustaka di perpustakaan tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 025.19 dengan mengikuti angka 02 notasi 026-027.
Contoh: administrasi koleksi dan pengolahan bahan pustaka di perpustakaan sekolah dasar 025.1978222 (bukan 025.190278222).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.2',
            'Akuisisi Koleksi dan Pengembangan Koleksi',
            NULL,
            '025.2 Akuisisi Koleksi dan Pengembangan Koleksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Akuisisi dan pengembangan koleksi atau akuisisi koleksi saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang akuisisi koleksi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pengembangan koleksi saja; kelaskan di 025.21."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.2 Akuisisi Koleksi dan Pengembangan Koleksi"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Akuisisi dan pengembangan koleksi atau akuisisi koleksi saja masuk ke kelas ini.
Karya komprehensif tentang akuisisi koleksi masuk ke kelas ini.
Jangan digunakan untuk pengembangan koleksi saja; kelaskan di 025.21.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.21',
            'Pengembangan Koleksi',
            NULL,
            '025.21 Pengembangan Koleksi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pembinaan koleksi, analisis koleksi, evaluasi koleksi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kebijakan seleksi koleksi, prosedur seleksi koleksi."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.21 Pengembangan Koleksi"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Pembinaan koleksi, analisis koleksi, evaluasi koleksi masuk ke kelas ini.
Begitu juga kebijakan seleksi koleksi, prosedur seleksi koleksi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.29',
            'Akuisisi Koleksi dan Pengembangan Koleksi di Lokasi Tertentu',
            NULL,
            '025.29 Akuisisi Koleksi dan Pengembangan Koleksi di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Tambahkan pada nomor dasar 025.29 notasi 1 - 9 dari Tabel 2 ."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":7,"raw_title":"025.29 Akuisisi Koleksi dan Pengembangan Koleksi di Lokasi Tertentu"}]'::jsonb,
            7,
            'Manajemen Personalia Perpustakaan
Tambahkan pada nomor dasar 025.29 notasi 1 - 9 dari Tabel 2 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.3',
            'Analisis dan Pengawasan Bibliografi',
            NULL,
            '025.3 Analisis dan Pengawasan Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"International Standard Book Numbers/ISBN masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.3 Analisis dan Pengawasan Bibliografi"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
International Standard Book Numbers/ISBN masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.31',
            'Katalog',
            NULL,
            '025.31 Katalog',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Bentuk katalog, kartu katalog, katalog manual, struktur katalog masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan katalog, pengkatalogan, peraturan pembuatan katalog, peraturan pengkatalogan."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.31 Katalog"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
Bentuk katalog, kartu katalog, katalog manual, struktur katalog masuk ke kelas ini.
Begitu juga pembuatan katalog, pengkatalogan, peraturan pembuatan katalog, peraturan pengkatalogan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.32',
            'Katalog Deskriptif',
            NULL,
            '025.32 Katalog Deskriptif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Mendeskripsikan katalog masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.32 Katalog Deskriptif"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
Mendeskripsikan katalog masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.34',
            'Pengkatalogan dan Pengindeksan Koleksi Tertentu',
            NULL,
            '025.34 Pengkatalogan dan Pengindeksan Koleksi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"International Standard Serial Numbers/ISSN, International Serials Data Program/ISDP masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":8,"raw_title":"025.34 Pengkatalogan dan Pengindeksan Koleksi Tertentu"}]'::jsonb,
            8,
            'Manajemen Personalia Perpustakaan
International Standard Serial Numbers/ISSN, International Serials Data Program/ISDP masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.4',
            'Analisis Subjek dan Kendali Subjek',
            NULL,
            '025.4 Analisis Subjek dan Kendali Subjek',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.4 Analisis Subjek dan Kendali Subjek"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.41',
            'Pembuatan Abstrak',
            NULL,
            '025.41 Pembuatan Abstrak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang pembuatan abstrak masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.41 Pembuatan Abstrak"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang pembuatan abstrak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.42',
            'Klasifikasi dan Penempatan di Rak',
            NULL,
            '025.42 Klasifikasi dan Penempatan di Rak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Klasifikasi dan penempatan di rak atau untuk klasifikasi saja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.42 Klasifikasi dan Penempatan di Rak"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan
Klasifikasi dan penempatan di rak atau untuk klasifikasi saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.43',
            'Sistem Klasifikasi Umum',
            NULL,
            '025.43 Sistem Klasifikasi Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.43 Sistem Klasifikasi Umum"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.46',
            'Klasifikasi Khusus',
            NULL,
            '025.46 Klasifikasi Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Sistem klasifikasi perluasan agama Islam masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.46 Klasifikasi Khusus"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan
Sistem klasifikasi perluasan agama Islam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.47',
            'Pengindeksan Subjek',
            NULL,
            '025.47 Pengindeksan Subjek',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Thesaurus, daftar istilah terkendali masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":9,"raw_title":"025.47 Pengindeksan Subjek"}]'::jsonb,
            9,
            'Manajemen Personalia Perpustakaan
Thesaurus, daftar istilah terkendali masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.49',
            'Pengkatalogan Subjek dan Pengindeksan Subjek Tertentu',
            NULL,
            '028.49 Pengkatalogan Subjek dan Pengindeksan Subjek Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Tajuk subjek masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"028.49 Pengkatalogan Subjek dan Pengindeksan Subjek Tertentu"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Tajuk subjek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.5',
            'Layanan Kepada Pengguna Perpustakaan, Layanan Kepada Pemustaka',
            NULL,
            '025.5 Layanan Kepada Pengguna Perpustakaan, Layanan Kepada Pemustaka',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.5 Layanan Kepada Pengguna Perpustakaan, Layanan Kepada Pemustaka"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.52',
            'Layanan Referensi dan Layanan Informasi Perpustakaan',
            NULL,
            '025.52 Layanan Referensi dan Layanan Informasi Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Layanan referensi virtual masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.52 Layanan Referensi dan Layanan Informasi Perpustakaan"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Layanan referensi virtual masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.54',
            'Layanan Bimbingan Pembaca untuk Perorangan, Layanan Bimbingan Pembaca untuk Kelompok',
            NULL,
            '025.54 Layanan Bimbingan Pembaca untuk Perorangan, Layanan Bimbingan Pembaca untuk Kelompok',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Bimbingan membaca di perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.54 Layanan Bimbingan Pembaca untuk Perorangan, Layanan Bimbingan Pembaca untuk Kelompok"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Bimbingan membaca di perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.6',
            'Layanan Sirkulasi Perpustakaan',
            NULL,
            '025.6 Layanan Sirkulasi Perpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Layanan peminjaman, pengembalian dan perpanjangan koleksi perpustakaan."},{"type":"note","text":"Koleksi tandon masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan pesan antardokumen."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.6 Layanan Sirkulasi Perpustakaan"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan
Layanan peminjaman, pengembalian dan perpanjangan koleksi perpustakaan.
Koleksi tandon masuk ke kelas ini.
Begitu juga layanan pesan antardokumen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.62',
            'Layanan Peminjaman Antarperpustakaan',
            NULL,
            '025.62 Layanan Peminjaman Antarperpustakaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.62 Layanan Peminjaman Antarperpustakaan"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.7',
            'Persiapan Fisik untuk Penyimpanan dan Penggunaan',
            NULL,
            '025.7 Persiapan Fisik untuk Penyimpanan dan Penggunaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":10,"raw_title":"025.7 Persiapan Fisik untuk Penyimpanan dan Penggunaan"}]'::jsonb,
            10,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.8',
            'Pemeliharaan Koleksi, Pemeliharaan Bahan Pustaka',
            NULL,
            '025.8 Pemeliharaan Koleksi, Pemeliharaan Bahan Pustaka',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"025.8 Pemeliharaan Koleksi, Pemeliharaan Bahan Pustaka"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.81',
            'Akses Koleksi, Akses Bahan Pustaka',
            NULL,
            '025.81 Akses Koleksi, Akses Bahan Pustaka',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Layanan terbuka, layanan tertutup masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"025.81 Akses Koleksi, Akses Bahan Pustaka"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan
Layanan terbuka, layanan tertutup masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.82',
            'Pengamanan Koleksi, Pengamanan Bahan Pustaka',
            NULL,
            '025.82 Pengamanan Koleksi, Pengamanan Bahan Pustaka',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Pengamanan dari pencurian, pengamanan dari bencana masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"025.82 Pengamanan Koleksi, Pengamanan Bahan Pustaka"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan
Pengamanan dari pencurian, pengamanan dari bencana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025.84',
            'Preservasi Koleksi, Preservasi Bahan Pustaka',
            NULL,
            '025.84 Preservasi Koleksi, Preservasi Bahan Pustaka',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '025.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Reparasi, restorasi, konservasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga deasidifikasi, preservasi digital."},{"type":"note","text":"Begitu juga fumigasi, bleaching, laminasi, lining, enkapsulasi."},{"type":"note","text":"Perpustakaan, Kearsipan, Pusat Informasi Subjek Tertentu"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"025.84 Preservasi Koleksi, Preservasi Bahan Pustaka"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan
Reparasi, restorasi, konservasi masuk ke kelas ini.
Begitu juga deasidifikasi, preservasi digital.
Begitu juga fumigasi, bleaching, laminasi, lining, enkapsulasi.
Perpustakaan, Kearsipan, Pusat Informasi Subjek Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.01 - 027.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.01 - 027.09',
            'Perpustakaan-perpustakaan di Lokasi Tertentu',
            NULL,
            '027.01 - 027.09 Perpustakaan-perpustakaan di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Lembaga arsip di lokasi tertentu, pusat informasi di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 027.0 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perpustakaan di Prancis 027.044."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.01 - 027.09 Perpustakaan-perpustakaan di Lokasi Tertentu"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Lembaga arsip di lokasi tertentu, pusat informasi di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 027.0 notasi 1 - 9 dari Tabel 2 .
Contoh: perpustakaan di Prancis 027.044.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.1',
            'Perpustakaan Pribadi dan Perpustakaan Keluarga',
            NULL,
            '027.1 Perpustakaan Pribadi dan Perpustakaan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan yang koleksinya tidak dibuka untuk umum."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.1 Perpustakaan Pribadi dan Perpustakaan Keluarga"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan yang koleksinya tidak dibuka untuk umum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.2',
            'Perpustakaan Swasta',
            NULL,
            '027.2 Perpustakaan Swasta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.2 Perpustakaan Swasta"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.3',
            'Perpustakaan Sewa, Penyewaan Buku',
            NULL,
            '027.3 Perpustakaan Sewa, Penyewaan Buku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Penyewaan komik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.3 Perpustakaan Sewa, Penyewaan Buku"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Penyewaan komik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.4',
            'Perpustakaan Publik, Perpustakaan Umum',
            NULL,
            '027.4 Perpustakaan Publik, Perpustakaan Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan desa, taman bacaan rakyat, taman bacaan masyarakat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.4 Perpustakaan Publik, Perpustakaan Umum"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan desa, taman bacaan rakyat, taman bacaan masyarakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.42',
            'Perpustakaan Keliling',
            NULL,
            '027.42 Perpustakaan Keliling',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027.42 Perpustakaan Keliling"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.43 - 027.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.43 - 027.49',
            'Perpustakaan Umum di Lokasi Tertentu',
            NULL,
            '027.43 - 027.49 Perpustakaan Umum di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.4 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perpustakaan umum di Malaysia 027.45951."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.43 - 027.49 Perpustakaan Umum di Lokasi Tertentu"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.4 notasi 3 - 9 dari Tabel 2 .
Contoh: perpustakaan umum di Malaysia 027.45951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.5',
            'Perpustakaan Pemerintah',
            NULL,
            '027.5 Perpustakaan Pemerintah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan nasional, perpustakaan daerah, perpustakaan negara, perpustakaan provinsi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk perpustakaan nasional di Indonesia; kelaskan di 027.5598."},{"type":"exclusion_note","text":"Jangan digunakan untuk perpustakaan provinsi dan daerah di Indonesia; kelaskan di 027.5981 - 027.5987."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.5 Perpustakaan Pemerintah"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan nasional, perpustakaan daerah, perpustakaan negara, perpustakaan provinsi masuk ke kelas ini.
Jangan digunakan untuk perpustakaan nasional di Indonesia; kelaskan di 027.5598.
Jangan digunakan untuk perpustakaan provinsi dan daerah di Indonesia; kelaskan di 027.5981 - 027.5987.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.53 - 027.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.53 - 027.59',
            'Perpustakaan Pemerintah di Lokasi Tertentu',
            NULL,
            '027.53 - 027.59 Perpustakaan Pemerintah di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.5 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: Library of Congress/Perpustakaan Pemerintah Amerika Serikat 027.573."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.53 - 027.59 Perpustakaan Pemerintah di Lokasi Tertentu"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.5 notasi 3 - 9 dari Tabel 2 .
Contoh: Library of Congress/Perpustakaan Pemerintah Amerika Serikat 027.573.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.55981 - 027.55988'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.55981 - 027.55988',
            'Perpustakaan Provinsi dan Daerah di Indonesia',
            NULL,
            '027.55981 - 027.55988 Perpustakaan Provinsi dan Daerah di Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Dinas Perpustakaan dan Kearsipan Pemerintah Provinsi Jawa Timur 027.559828 (dahulu Badan Perpustakaan dan Kearsipan"},{"type":"note","text":"Pemerintah Provinsi Jawa Timur), Dinas Kearsipan dan Perpustakaan Kabupaten Magetan 027.55982835 (dahulu Kantor Arsip dan"},{"type":"note","text":"Perpustakaan Kabupaten Magetan), Perpustakaan di Provinsi Papua 027.5 59881, Perpustakaan Pemerintah Kota Jayapura"},{"type":"note","text":"027.55988173."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.55981 - 027.55988 Perpustakaan Provinsi dan Daerah di Indonesia"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.5 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Dinas Perpustakaan dan Kearsipan Pemerintah Provinsi Jawa Timur 027.559828 (dahulu Badan Perpustakaan dan Kearsipan
Pemerintah Provinsi Jawa Timur), Dinas Kearsipan dan Perpustakaan Kabupaten Magetan 027.55982835 (dahulu Kantor Arsip dan
Perpustakaan Kabupaten Magetan), Perpustakaan di Provinsi Papua 027.5 59881, Perpustakaan Pemerintah Kota Jayapura
027.55988173.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.6',
            'Perpustakaan untuk Kelompok atau Organisasi Tertentu',
            NULL,
            '027.6 Perpustakaan untuk Kelompok atau Organisasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":13,"raw_title":"027.6 Perpustakaan untuk Kelompok atau Organisasi Tertentu"}]'::jsonb,
            13,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.65',
            'Perpustakaan Badan Legislatif, Perpustakaan Parlemen',
            NULL,
            '027.65 Perpustakaan Badan Legislatif, Perpustakaan Parlemen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan dewan perwakilan rakyat, perpustakaan DPR masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.65 Perpustakaan Badan Legislatif, Perpustakaan Parlemen"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan dewan perwakilan rakyat, perpustakaan DPR masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.67',
            'Perpustakaan untuk Organisasi Keagamanaan',
            NULL,
            '027.67 Perpustakaan untuk Organisasi Keagamanaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan tempat ibadah masuk ke kelas ini."},{"type":"example","text":"Contoh: perpustakaan masjid, perpustakaan gereja, dan lain-lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.67 Perpustakaan untuk Organisasi Keagamanaan"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan tempat ibadah masuk ke kelas ini.
Contoh: perpustakaan masjid, perpustakaan gereja, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.68',
            'Perpustakaan untuk Organisasi Nirlaba',
            NULL,
            '027.68 Perpustakaan untuk Organisasi Nirlaba',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Perpustakaan museum masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.68 Perpustakaan untuk Organisasi Nirlaba"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Perpustakaan museum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.69',
            'Perpustakaan Organisasi Bisnis dan Industri',
            NULL,
            '027.69 Perpustakaan Organisasi Bisnis dan Industri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.69 Perpustakaan Organisasi Bisnis dan Industri"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.7',
            'Perpustakaan Perguruan Tinggi, Perpustakaan Universitas',
            NULL,
            '027.7 Perpustakaan Perguruan Tinggi, Perpustakaan Universitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":14,"raw_title":"027.7 Perpustakaan Perguruan Tinggi, Perpustakaan Universitas"}]'::jsonb,
            14,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.73 - 027.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.73 - 027.79',
            'Perpustakaan Perguruan Tinggi, Perpustakaan Universitas di Lokasi Tertentu',
            NULL,
            '027.73 - 027.79 Perpustakaan Perguruan Tinggi, Perpustakaan Universitas di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.7 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perpustakaan perguruan tinggi di Filipina 027.7599."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.73 - 027.79 Perpustakaan Perguruan Tinggi, Perpustakaan Universitas di Lokasi Tertentu"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.7 notasi 3 - 9 dari Tabel 2 .
Contoh: perpustakaan perguruan tinggi di Filipina 027.7599.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.8',
            'Perpustakaan Sekolah',
            NULL,
            '027.8 Perpustakaan Sekolah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.8 Perpustakaan Sekolah"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.823 - 027.829'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.823 - 027.829',
            'Perpustakaan Sekolah di Lokasi Tertentu',
            NULL,
            '027.823 - 027.829 Perpustakaan Sekolah di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 027.82 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perpustakaan sekolah di Jepang 027.8252."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.823 - 027.829 Perpustakaan Sekolah di Lokasi Tertentu"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Tambahkan pada nomor dasar 027.82 notasi 3 - 9 dari Tabel 2 .
Contoh: perpustakaan sekolah di Jepang 027.8252.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027.83',
            'Perpustakaan Sekolah Keagamaan, Perpustakaan Sekolah Agama',
            NULL,
            '027.83 Perpustakaan Sekolah Keagamaan, Perpustakaan Sekolah Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '027.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Membaca dan Penggunaan Media Informasi Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"027.83 Perpustakaan Sekolah Keagamaan, Perpustakaan Sekolah Agama"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Membaca dan Penggunaan Media Informasi Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.1',
            'Review Buku, Tinjauan Buku, Resensi Buku, Timbangan Buku',
            NULL,
            '028.1 Review Buku, Tinjauan Buku, Resensi Buku, Timbangan Buku',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.1 Review Buku, Tinjauan Buku, Resensi Buku, Timbangan Buku"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.5',
            'Membaca dan Menggunakan Media Informasi untuk Kaum Muda',
            NULL,
            '028.5 Membaca dan Menggunakan Media Informasi untuk Kaum Muda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.5 Membaca dan Menggunakan Media Informasi untuk Kaum Muda"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.53',
            'Penggunaan Media Informasi untuk Kelompok Umur Tertentu',
            NULL,
            '028.53 Penggunaan Media Informasi untuk Kelompok Umur Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.53 Penggunaan Media Informasi untuk Kelompok Umur Tertentu"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.55',
            'Kebiasaan Membaca Kaum Muda, Minat Baca Kaum Muda',
            NULL,
            '028.55 Kebiasaan Membaca Kaum Muda, Minat Baca Kaum Muda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang minat baca; kelaskan di 028.9."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.55 Kebiasaan Membaca Kaum Muda, Minat Baca Kaum Muda"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Jangan digunakan untuk karya komprehensif tentang minat baca; kelaskan di 028.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.7',
            'Penggunaan Buku dan Media Lain Sebagai Sumber Informasi',
            NULL,
            '028.7 Penggunaan Buku dan Media Lain Sebagai Sumber Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.7 Penggunaan Buku dan Media Lain Sebagai Sumber Informasi"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028.9',
            'Kebiasaan Membaca, Minat Baca, Budaya Membaca, Budaya Baca',
            NULL,
            '028.9 Kebiasaan Membaca, Minat Baca, Budaya Membaca, Budaya Baca',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '028' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"exclusion_note","text":"Jangan digunakan untuk kebiasaan membaca kaum muda; kelaskan di 028.55."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"028.9 Kebiasaan Membaca, Minat Baca, Budaya Membaca, Budaya Baca"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Jangan digunakan untuk kebiasaan membaca kaum muda; kelaskan di 028.55.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.1',
            'Ensiklopedia Berbahasa Jerman',
            NULL,
            '033.1 Ensiklopedia Berbahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.1 Ensiklopedia Berbahasa Jerman"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.2',
            'Ensiklopedia Berbahasa Frankonia',
            NULL,
            '033.2 Ensiklopedia Berbahasa Frankonia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.2 Ensiklopedia Berbahasa Frankonia"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.3',
            'Ensiklopedia Berbahasa Swabia',
            NULL,
            '033.3 Ensiklopedia Berbahasa Swabia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.3 Ensiklopedia Berbahasa Swabia"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.4',
            'Ensiklopedia Berbahasa Alsatia',
            NULL,
            '033.4 Ensiklopedia Berbahasa Alsatia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.4 Ensiklopedia Berbahasa Alsatia"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.5',
            'Ensiklopedia Berbahasa Swiss-Jerman',
            NULL,
            '033.5 Ensiklopedia Berbahasa Swiss-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.5 Ensiklopedia Berbahasa Swiss-Jerman"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.8',
            'Ensiklopedia Berbahasa Pensylvania-Jerman',
            NULL,
            '033.8 Ensiklopedia Berbahasa Pensylvania-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.8 Ensiklopedia Berbahasa Pensylvania-Jerman"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.91',
            'Ensiklopedia Berbahasa Yiddish',
            NULL,
            '033.91 Ensiklopedia Berbahasa Yiddish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Jerman Barat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.91 Ensiklopedia Berbahasa Yiddish"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Jerman Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033.92',
            'Ensiklopedia Berbahasa Frisia',
            NULL,
            '033.92 Ensiklopedia Berbahasa Frisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '033' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033.92 Ensiklopedia Berbahasa Frisia"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '034.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '034.1',
            'Ensiklopedia Berbahasa Prancis',
            NULL,
            '034.1 Ensiklopedia Berbahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '034' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"034.1 Ensiklopedia Berbahasa Prancis"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '034.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '034.91',
            'Ensiklopedia Berbahasa Oksitan, Ensiklopedia Berbahasa Franco-Provencal',
            NULL,
            '034.91 Ensiklopedia Berbahasa Oksitan, Ensiklopedia Berbahasa Franco-Provencal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '034' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"034.91 Ensiklopedia Berbahasa Oksitan, Ensiklopedia Berbahasa Franco-Provencal"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '034.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '034.99',
            'Ensiklopedia Berbahasa Katalan',
            NULL,
            '034.99 Ensiklopedia Berbahasa Katalan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '034' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"034.99 Ensiklopedia Berbahasa Katalan"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum
Ensiklopedia Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.1',
            'Ensiklopedia Berbahasa Italia',
            NULL,
            '035.1 Ensiklopedia Berbahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.1 Ensiklopedia Berbahasa Italia"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.7',
            'Ensiklopedia Berbahasa Dalmantia',
            NULL,
            '035.7 Ensiklopedia Berbahasa Dalmantia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.7 Ensiklopedia Berbahasa Dalmantia"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.91',
            'Ensiklopedia Berbahasa Romania',
            NULL,
            '035.91 Ensiklopedia Berbahasa Romania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.91 Ensiklopedia Berbahasa Romania"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035.99',
            'Ensiklopedia Berbahasa Rhaetia, Ensiklopedia Berbahasa Sardinia, Ensiklopedia Berbahasa Korsica',
            NULL,
            '035.99 Ensiklopedia Berbahasa Rhaetia, Ensiklopedia Berbahasa Sardinia, Ensiklopedia Berbahasa Korsica',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '035' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035.99 Ensiklopedia Berbahasa Rhaetia, Ensiklopedia Berbahasa Sardinia, Ensiklopedia Berbahasa Korsica"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036.1',
            'Ensiklopedia Berbahasa Spanyol',
            NULL,
            '036.1 Ensiklopedia Berbahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '036' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036.1 Ensiklopedia Berbahasa Spanyol"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036.7',
            'Ensiklopedia Berbahasa Yudeo-Spanyol',
            NULL,
            '036.7 Ensiklopedia Berbahasa Yudeo-Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '036' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036.7 Ensiklopedia Berbahasa Yudeo-Spanyol"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036.8',
            'Ensiklopedia Berbahasa Papiamento',
            NULL,
            '036.8 Ensiklopedia Berbahasa Papiamento',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '036' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036.8 Ensiklopedia Berbahasa Papiamento"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036.9',
            'Ensiklopedia Berbahasa Portugis',
            NULL,
            '036.9 Ensiklopedia Berbahasa Portugis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '036' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036.9 Ensiklopedia Berbahasa Portugis"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036.99',
            'Ensiklopedia Berbahasa Galisia',
            NULL,
            '036.99 Ensiklopedia Berbahasa Galisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '036.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Gallegan masuk ke kelas ini."},{"type":"note","text":"Ensiklopedia Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036.99 Ensiklopedia Berbahasa Galisia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Gallegan masuk ke kelas ini.
Ensiklopedia Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.1',
            'Ensiklopedia Berbahasa Rusia',
            NULL,
            '037.1 Ensiklopedia Berbahasa Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037.1 Ensiklopedia Berbahasa Rusia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.82',
            'Ensiklopedia Berbahasa Serbia',
            NULL,
            '037.82 Ensiklopedia Berbahasa Serbia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037.82 Ensiklopedia Berbahasa Serbia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.83',
            'Ensiklopedia Berbahasa Kroasia',
            NULL,
            '037.83 Ensiklopedia Berbahasa Kroasia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037.83 Ensiklopedia Berbahasa Kroasia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.84',
            'Ensiklopedia Berbahasa Slovenia',
            NULL,
            '037.84 Ensiklopedia Berbahasa Slovenia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.84 Ensiklopedia Berbahasa Slovenia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.85',
            'Ensiklopedia Berbahasa Polandia',
            NULL,
            '037.85 Ensiklopedia Berbahasa Polandia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.85 Ensiklopedia Berbahasa Polandia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.86',
            'Ensiklopedia Berbahasa Ceko',
            NULL,
            '037.86 Ensiklopedia Berbahasa Ceko',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.86 Ensiklopedia Berbahasa Ceko"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.87',
            'Ensiklopedia Berbahasa Slovakia',
            NULL,
            '037.87 Ensiklopedia Berbahasa Slovakia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.87 Ensiklopedia Berbahasa Slovakia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.88',
            'Ensiklopedia Berbahasa Wendish',
            NULL,
            '037.88 Ensiklopedia Berbahasa Wendish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Sorbia, ensiklopedia berbahasa Lusatia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.88 Ensiklopedia Berbahasa Wendish"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Sorbia, ensiklopedia berbahasa Lusatia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.91',
            'Ensiklopedia Berbahasa Ukrania',
            NULL,
            '037.91 Ensiklopedia Berbahasa Ukrania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.91 Ensiklopedia Berbahasa Ukrania"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037.99',
            'Ensiklopedia Berbahasa Belarus',
            NULL,
            '037.99 Ensiklopedia Berbahasa Belarus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '037' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia Umum Berbahasa Skandinavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"037.99 Ensiklopedia Berbahasa Belarus"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum
Ensiklopedia Umum Berbahasa Skandinavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.61',
            'Ensiklopedia Berbahasa Islandia Kuno',
            NULL,
            '038.61 Ensiklopedia Berbahasa Islandia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"038.61 Ensiklopedia Berbahasa Islandia Kuno"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.7',
            'Ensiklopedia Berbahasa Swedia',
            NULL,
            '038.7 Ensiklopedia Berbahasa Swedia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"038.7 Ensiklopedia Berbahasa Swedia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.81',
            'Ensiklopedia Berbahasa Denmark',
            NULL,
            '038.81 Ensiklopedia Berbahasa Denmark',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"038.81 Ensiklopedia Berbahasa Denmark"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.82',
            'Ensiklopedia Berbahasa Norwegia',
            NULL,
            '038.82 Ensiklopedia Berbahasa Norwegia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"038.82 Ensiklopedia Berbahasa Norwegia"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038.9',
            'Ensiklopedia dalam Bahasa-Bahasa Jerman Timur',
            NULL,
            '038.9 Ensiklopedia dalam Bahasa-Bahasa Jerman Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '038' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Burgundian, ensiklopedia berbahasa Gothic, ensiklopedia berbahasa Vandalic masuk ke kelas ini."},{"type":"note","text":"Ensiklopedia Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"038.9 Ensiklopedia dalam Bahasa-Bahasa Jerman Timur"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Burgundian, ensiklopedia berbahasa Gothic, ensiklopedia berbahasa Vandalic masuk ke kelas ini.
Ensiklopedia Umum dalam Bahasa-bahasa Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.1',
            'Terbitan Berseri Berbahasa Jerman',
            NULL,
            '053.1 Terbitan Berseri Berbahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.1 Terbitan Berseri Berbahasa Jerman"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.2',
            'Terbitan Berseri Berbahasa Frankonia',
            NULL,
            '053.2 Terbitan Berseri Berbahasa Frankonia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.2 Terbitan Berseri Berbahasa Frankonia"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.3',
            'Terbitan Berseri Berbahasa Swabia',
            NULL,
            '053.3 Terbitan Berseri Berbahasa Swabia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.3 Terbitan Berseri Berbahasa Swabia"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.4',
            'Terbitan Berseri Berbahasa Alsatia',
            NULL,
            '053.4 Terbitan Berseri Berbahasa Alsatia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.4 Terbitan Berseri Berbahasa Alsatia"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.5',
            'Terbitan Berseri Berbahasa Swiss-Jerman',
            NULL,
            '053.5 Terbitan Berseri Berbahasa Swiss-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.5 Terbitan Berseri Berbahasa Swiss-Jerman"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.8',
            'Terbitan Berseri Berbahasa Pensylvania-Jerman',
            NULL,
            '053.8 Terbitan Berseri Berbahasa Pensylvania-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.8 Terbitan Berseri Berbahasa Pensylvania-Jerman"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.91',
            'Terbitan Berseri Berbahasa Yiddish',
            NULL,
            '053.91 Terbitan Berseri Berbahasa Yiddish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan berseri berbahasa Jerman Barat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.91 Terbitan Berseri Berbahasa Yiddish"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan berseri berbahasa Jerman Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053.92',
            'Terbitan Berseri Berbahasa Frisia',
            NULL,
            '053.92 Terbitan Berseri Berbahasa Frisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '053' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053.92 Terbitan Berseri Berbahasa Frisia"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '054.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '054.1',
            'Terbitan Berseri Berbahasa Prancis',
            NULL,
            '054.1 Terbitan Berseri Berbahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '054' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"054.1 Terbitan Berseri Berbahasa Prancis"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '054.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '054.91',
            'Terbitan Berseri Berbahasa Oksitan, Terbitan Berseri Berbahasa Franco-Provencal',
            NULL,
            '054.91 Terbitan Berseri Berbahasa Oksitan, Terbitan Berseri Berbahasa Franco-Provencal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '054' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"054.91 Terbitan Berseri Berbahasa Oksitan, Terbitan Berseri Berbahasa Franco-Provencal"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '054.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '054.99',
            'Terbitan Berseri Berbahasa Katalan',
            NULL,
            '054.99 Terbitan Berseri Berbahasa Katalan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '054' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"054.99 Terbitan Berseri Berbahasa Katalan"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan Berseri Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.1',
            'Terbitan Berseri Berbahasa Italia',
            NULL,
            '055.1 Terbitan Berseri Berbahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"055.1 Terbitan Berseri Berbahasa Italia"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.7',
            'Terbitan Berseri Berbahasa Dalmantia',
            NULL,
            '055.7 Terbitan Berseri Berbahasa Dalmantia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"055.7 Terbitan Berseri Berbahasa Dalmantia"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.91',
            'Terbitan Berseri Berbahasa Romania',
            NULL,
            '055.91 Terbitan Berseri Berbahasa Romania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"055.91 Terbitan Berseri Berbahasa Romania"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.99',
            'Terbitan Berseri Berbahasa Rhaetia, Terbitan Berseri Berbahasa Sardinia, Terbitan Berseri Berbahasa Korsica',
            NULL,
            '055.99 Terbitan Berseri Berbahasa Rhaetia, Terbitan Berseri Berbahasa Sardinia, Terbitan Berseri Berbahasa Korsica',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"055.99 Terbitan Berseri Berbahasa Rhaetia, Terbitan Berseri Berbahasa Sardinia, Terbitan Berseri Berbahasa Korsica"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056.1',
            'Terbitan Berseri Berbahasa Spanyol',
            NULL,
            '056.1 Terbitan Berseri Berbahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '056' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056.1 Terbitan Berseri Berbahasa Spanyol"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056.7',
            'Terbitan Berseri Berbahasa Yudeo-Spanyol',
            NULL,
            '056.7 Terbitan Berseri Berbahasa Yudeo-Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '056' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056.7 Terbitan Berseri Berbahasa Yudeo-Spanyol"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056.8',
            'Terbitan Berseri Berbahasa Papiamento',
            NULL,
            '056.8 Terbitan Berseri Berbahasa Papiamento',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '056' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056.8 Terbitan Berseri Berbahasa Papiamento"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056.9',
            'Terbitan Berseri Berbahasa Portugis',
            NULL,
            '056.9 Terbitan Berseri Berbahasa Portugis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '056' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056.9 Terbitan Berseri Berbahasa Portugis"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056.99',
            'Terbitan Berseri Berbahasa Galisia',
            NULL,
            '056.99 Terbitan Berseri Berbahasa Galisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '056.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan berkala berbahasa Gallegan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056.99 Terbitan Berseri Berbahasa Galisia"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan berkala berbahasa Gallegan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.1',
            'Terbitan Berseri Berbahasa Rusia',
            NULL,
            '057.1 Terbitan Berseri Berbahasa Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.1 Terbitan Berseri Berbahasa Rusia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.82',
            'Terbitan Berseri Berbahasa Serbia',
            NULL,
            '057.82 Terbitan Berseri Berbahasa Serbia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.82 Terbitan Berseri Berbahasa Serbia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.83',
            'Terbitan Berseri Berbahasa Kroasia',
            NULL,
            '057.83 Terbitan Berseri Berbahasa Kroasia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.83 Terbitan Berseri Berbahasa Kroasia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.84',
            'Terbitan Berseri Berbahasa Slovenia',
            NULL,
            '057.84 Terbitan Berseri Berbahasa Slovenia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.84 Terbitan Berseri Berbahasa Slovenia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.85',
            'Terbitan Berseri Berbahasa Polandia',
            NULL,
            '057.85 Terbitan Berseri Berbahasa Polandia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.85 Terbitan Berseri Berbahasa Polandia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.86',
            'Terbitan Berseri Berbahasa Ceko',
            NULL,
            '057.86 Terbitan Berseri Berbahasa Ceko',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.86 Terbitan Berseri Berbahasa Ceko"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.87',
            'Terbitan Berseri Berbahasa Slovakia',
            NULL,
            '057.87 Terbitan Berseri Berbahasa Slovakia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.87 Terbitan Berseri Berbahasa Slovakia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.88',
            'Terbitan Berseri Berbahasa Wendish',
            NULL,
            '057.88 Terbitan Berseri Berbahasa Wendish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri berbahasa Sorbia, terbitan berseri berbahasa Lusatia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.88 Terbitan Berseri Berbahasa Wendish"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri berbahasa Sorbia, terbitan berseri berbahasa Lusatia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.91',
            'Terbitan Berseri Berbahasa Ukrania',
            NULL,
            '057.91 Terbitan Berseri Berbahasa Ukrania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057.91 Terbitan Berseri Berbahasa Ukrania"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057.99',
            'Terbitan Berseri Berbahasa Belarus',
            NULL,
            '057.99 Terbitan Berseri Berbahasa Belarus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '057' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Skandinavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"057.99 Terbitan Berseri Berbahasa Belarus"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan Berseri Umum Berbahasa Skandinavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.61',
            'Terbitan Berseri Berbahasa Islandia Kuno',
            NULL,
            '058.61 Terbitan Berseri Berbahasa Islandia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.61 Terbitan Berseri Berbahasa Islandia Kuno"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.7',
            'Terbitan Berseri Berbahasa Swedia',
            NULL,
            '058.7 Terbitan Berseri Berbahasa Swedia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.7 Terbitan Berseri Berbahasa Swedia"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.81',
            'Terbitan Berseri Berbahasa Denmark',
            NULL,
            '058.81 Terbitan Berseri Berbahasa Denmark',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.81 Terbitan Berseri Berbahasa Denmark"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.82',
            'Terbitan Berseri Berbahasa Norwegia',
            NULL,
            '058.82 Terbitan Berseri Berbahasa Norwegia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.82 Terbitan Berseri Berbahasa Norwegia"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058.9',
            'Terbitan Berseri Berbahasa Jerman Timur',
            NULL,
            '058.9 Terbitan Berseri Berbahasa Jerman Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '058' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Terbitan berseri berbahasa Burgundian, terbitan berseri berbahasa Gothic, terbitan berseri berbahasa Vandalic masuk ke kelas ini."},{"type":"note","text":"Terbitan Berseri Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058.9 Terbitan Berseri Berbahasa Jerman Timur"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia
Terbitan berseri berbahasa Burgundian, terbitan berseri berbahasa Gothic, terbitan berseri berbahasa Vandalic masuk ke kelas ini.
Terbitan Berseri Umum dalam Bahasa-bahasa Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '060.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '060.4',
            'Topik Khusus tentang Organisasi Umum',
            NULL,
            '060.4 Topik Khusus tentang Organisasi Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '060' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Organisasi-organisasi Umum di Amerika Utara"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":1,"raw_title":"060.4 Topik Khusus tentang Organisasi Umum"}]'::jsonb,
            1,
            'Organisasi-organisasi Umum
Organisasi-organisasi Umum di Amerika Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '061.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '061.1',
            'Organisasi-organisasi Umum di Kanada',
            NULL,
            '061.1 Organisasi-organisasi Umum di Kanada',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '061' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 061.1 dengan mengikuti angka 71 notasi 711 - 719 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Quebec 061.14 (bukan 061.7114)."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":1,"raw_title":"061.1 Organisasi-organisasi Umum di Kanada"}]'::jsonb,
            1,
            'Organisasi-organisasi Umum
Tambahkan pada nomor dasar 061.1 dengan mengikuti angka 71 notasi 711 - 719 dari Tabel 2 .
Contoh: organisasi umum di Quebec 061.14 (bukan 061.7114).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '061.3 - 061.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '061.3 - 061.9',
            'Organisasi-organisasi Umum di Amerika Serikat',
            NULL,
            '061.3 - 061.9 Organisasi-organisasi Umum di Amerika Serikat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '061' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 061 dengan mengikuti angka 7 notasi 73 - 79 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Ohio 061.71 (bukan 061.771)."},{"type":"note","text":"Organisasi-organisasi Umum di Britania"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":1,"raw_title":"061.3 - 061.9 Organisasi-organisasi Umum di Amerika Serikat"}]'::jsonb,
            1,
            'Organisasi-organisasi Umum
Tambahkan pada nomor dasar 061 dengan mengikuti angka 7 notasi 73 - 79 dari Tabel 2 .
Contoh: organisasi umum di Ohio 061.71 (bukan 061.771).
Organisasi-organisasi Umum di Britania'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '062.1 - 062.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '062.1 - 062.8',
            'Organisasi-organisasi Umum di Inggris',
            NULL,
            '062.1 - 062.8 Organisasi-organisasi Umum di Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '062' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 062 dengan mengikuti angka 42 notasi 42 - 421 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di London 062.1 (bukan 061.421)."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"062.1 - 062.8 Organisasi-organisasi Umum di Inggris"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum
Tambahkan pada nomor dasar 062 dengan mengikuti angka 42 notasi 42 - 421 dari Tabel 2 .
Contoh: organisasi umum di London 062.1 (bukan 061.421).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '062.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '062.9',
            'Organisasi-organisasi Umum di Skotlandia, Organisasi-organisasi Umum di Irlandia, Organisasi-organisasi Umum di',
            NULL,
            '062.9 Organisasi-organisasi Umum di Skotlandia, Organisasi-organisasi Umum di Irlandia, Organisasi-organisasi Umum di',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '062' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Wales"},{"type":"note","text":"Organisasi-organisasi Umum di Jerman dan Eropa Tengah"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"062.9 Organisasi-organisasi Umum di Skotlandia, Organisasi-organisasi Umum di Irlandia, Organisasi-organisasi Umum di"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum
Wales
Organisasi-organisasi Umum di Jerman dan Eropa Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.07',
            'Pendidikan Museologi, Pendidikan Museum, Pelatihan Museologi, Pelatihan Museum',
            NULL,
            '069.07 Pendidikan Museologi, Pendidikan Museum, Pelatihan Museologi, Pelatihan Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.07 Pendidikan Museologi, Pendidikan Museum, Pelatihan Museologi, Pelatihan Museum"}]'::jsonb,
            4,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.08',
            'Manajemen Museum',
            NULL,
            '069.08 Manajemen Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen personalia museum; kelaskan di 069.6."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.08 Manajemen Museum"}]'::jsonb,
            4,
            'Museologi
Jangan digunakan untuk manajemen personalia museum; kelaskan di 069.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.09',
            'Sejarah Museum, Lokasi Geografis Museum, Biografi Tokoh Museum',
            NULL,
            '069.09 Sejarah Museum, Lokasi Geografis Museum, Biografi Tokoh Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"note","text":"Museum dengan subjek tertentu ke dalam subjek utamanya masing-masing ditambahkan dengan notasi -074 dari Tabel 1 masuk ke"},{"type":"note","text":"kelas ini."},{"type":"example","text":"Contoh: museum sejarah sains 508.074."},{"type":"note","text":"Tambahkan pada nomor dasar 069.09 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah museum di Inggris 069.0942, museum di London 069.09421, biografi tokoh museum dari Jerman 069.0943."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.09 Sejarah Museum, Lokasi Geografis Museum, Biografi Tokoh Museum"}]'::jsonb,
            4,
            'Museologi
Museum dengan subjek tertentu ke dalam subjek utamanya masing-masing ditambahkan dengan notasi -074 dari Tabel 1 masuk ke
kelas ini.
Contoh: museum sejarah sains 508.074.
Tambahkan pada nomor dasar 069.09 dari Tabel 2 .
Contoh: sejarah museum di Inggris 069.0942, museum di London 069.09421, biografi tokoh museum dari Jerman 069.0943.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.1',
            'Layanan Museum',
            NULL,
            '069.1 Layanan Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.1 Layanan Museum"}]'::jsonb,
            4,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.2',
            'Manajemen Museum dan Bangunan Museum',
            NULL,
            '069.2 Manajemen Museum dan Bangunan Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069.2 Manajemen Museum dan Bangunan Museum"}]'::jsonb,
            4,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.3',
            'Perlengkapan Museum, Perabotan Museum',
            NULL,
            '069.3 Perlengkapan Museum, Perabotan Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.3 Perlengkapan Museum, Perabotan Museum"}]'::jsonb,
            5,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.5',
            'Koleksi Museum, Pameran Museum',
            NULL,
            '069.5 Koleksi Museum, Pameran Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk museum seni; kelaskan di 708."},{"type":"exclusion_note","text":"Jangan digunakan untuk galeri dan museum seni di Indonesia; kelaskan di 708.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.5 Koleksi Museum, Pameran Museum"}]'::jsonb,
            5,
            'Museologi
Jangan digunakan untuk museum seni; kelaskan di 708.
Jangan digunakan untuk galeri dan museum seni di Indonesia; kelaskan di 708.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.51',
            'Seleksi, Akuisisi, Disposal Koleksi Museum',
            NULL,
            '069.51 Seleksi, Akuisisi, Disposal Koleksi Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.51 Seleksi, Akuisisi, Disposal Koleksi Museum"}]'::jsonb,
            5,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.52',
            'Dokumentasi Museum',
            NULL,
            '069.52 Dokumentasi Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.52 Dokumentasi Museum"}]'::jsonb,
            5,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.53',
            'Perawatan, Konservasi, Preservasi, Restorasi Koleksi Museum',
            NULL,
            '069.53 Perawatan, Konservasi, Preservasi, Restorasi Koleksi Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.53 Perawatan, Konservasi, Preservasi, Restorasi Koleksi Museum"}]'::jsonb,
            5,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.54',
            'Pengamanan Museum, Keamanan Museum',
            NULL,
            '069.54 Pengamanan Museum, Keamanan Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.54 Pengamanan Museum, Keamanan Museum"}]'::jsonb,
            5,
            'Museologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069.6',
            'Manajemen Personalia Museum',
            NULL,
            '069.6 Manajemen Personalia Museum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '069' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"note","text":"Regulasi museum, peraturan dan tata-tertib museum masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":5,"raw_title":"069.6 Manajemen Personalia Museum"}]'::jsonb,
            5,
            'Museologi
Regulasi museum, peraturan dan tata-tertib museum masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.01 - 070.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.01 - 070.08',
            'Subdivisi Standar dari Jurnalisme, Media Berita, Penerbitan',
            NULL,
            '070.01 - 070.08 Subdivisi Standar dari Jurnalisme, Media Berita, Penerbitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.01 - 070.08 Subdivisi Standar dari Jurnalisme, Media Berita, Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.01',
            'Filsafat dan Teori Jurnalisme, Filsafat dan Teori Media Berita, Filsafat dan Teori Penerbitan',
            NULL,
            '070.01 Filsafat dan Teori Jurnalisme, Filsafat dan Teori Media Berita, Filsafat dan Teori Penerbitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Filsafat dan teori jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.01 Filsafat dan Teori Jurnalisme, Filsafat dan Teori Media Berita, Filsafat dan Teori Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan
Filsafat dan teori jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.02',
            'Aneka Ragam tentang Jurnalisme, Aneka Ragam tentang Media Berita, Aneka Ragam tentang Penerbitan',
            NULL,
            '070.02 Aneka Ragam tentang Jurnalisme, Aneka Ragam tentang Media Berita, Aneka Ragam tentang Penerbitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Aneka ragam tentang jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.02 Aneka Ragam tentang Jurnalisme, Aneka Ragam tentang Media Berita, Aneka Ragam tentang Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan
Aneka ragam tentang jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.03',
            'Kamus Jurnalisme, Ensiklopedia Jurnalisme, Konkordans Jurnalisme, Kamus Media Berita, Ensiklopedia Media Berita,',
            NULL,
            '070.03 Kamus Jurnalisme, Ensiklopedia Jurnalisme, Konkordans Jurnalisme, Kamus Media Berita, Ensiklopedia Media Berita,',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Konkordans Media Berita, Kamus Penerbitan, Ensiklopedia Penerbitan, Konkordans Penerbitan"},{"type":"note","text":"Kamus jurnalistik, ensiklopedia jurnalistik, konkordans jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.03 Kamus Jurnalisme, Ensiklopedia Jurnalisme, Konkordans Jurnalisme, Kamus Media Berita, Ensiklopedia Media Berita,"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan
Konkordans Media Berita, Kamus Penerbitan, Ensiklopedia Penerbitan, Konkordans Penerbitan
Kamus jurnalistik, ensiklopedia jurnalistik, konkordans jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.05',
            'Terbitan Berseri Jurnalisme, Terbitan Berkala Media Berita, Terbitan Berkala Penerbitan',
            NULL,
            '070.05 Terbitan Berseri Jurnalisme, Terbitan Berkala Media Berita, Terbitan Berkala Penerbitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Majalah jurnalisme, jurnal jurnalisme, buletin jurnalisme, majalah media berita, jurnal media berita, buletin media berita, majalah"},{"type":"note","text":"penerbitan, jurnal penerbitan, buletin penerbitan, majalah jurnalistik, jurnal jurnalistik, buletin jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.05 Terbitan Berseri Jurnalisme, Terbitan Berkala Media Berita, Terbitan Berkala Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan
Majalah jurnalisme, jurnal jurnalisme, buletin jurnalisme, majalah media berita, jurnal media berita, buletin media berita, majalah
penerbitan, jurnal penerbitan, buletin penerbitan, majalah jurnalistik, jurnal jurnalistik, buletin jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.06',
            'Organisasi dan Manajemen Jurnalisme, Organisasi dan Manajemen Jurnalistik, Dewan Pers',
            NULL,
            '070.06 Organisasi dan Manajemen Jurnalisme, Organisasi dan Manajemen Jurnalistik, Dewan Pers',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.06 Organisasi dan Manajemen Jurnalisme, Organisasi dan Manajemen Jurnalistik, Dewan Pers"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.07',
            'Pendidikan Jurnalisme, Pendidikan Jurnalistik, Pelatihan Jurnalisme, Pelatihan Jurnalistik',
            NULL,
            '070.07 Pendidikan Jurnalisme, Pendidikan Jurnalistik, Pelatihan Jurnalisme, Pelatihan Jurnalistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070.07 Pendidikan Jurnalisme, Pendidikan Jurnalistik, Pelatihan Jurnalisme, Pelatihan Jurnalistik"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.1',
            'Media Dokumenter, Media Edukasional, Media Berita',
            NULL,
            '070.1 Media Dokumenter, Media Edukasional, Media Berita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Karya komprehensif tentang jurnalisme, karya komprehensif tentang produksi dokumenter, karya komprehensif tentang media berita"},{"type":"note","text":"dan edukasional, karya komprehensif tentang jurnalistik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.1 Media Dokumenter, Media Edukasional, Media Berita"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan
Karya komprehensif tentang jurnalisme, karya komprehensif tentang produksi dokumenter, karya komprehensif tentang media berita
dan edukasional, karya komprehensif tentang jurnalistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.17',
            'Media Cetak',
            NULL,
            '070.17 Media Cetak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Media massa masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.17 Media Cetak"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan
Media massa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.18',
            'Film Dokumenter, Film Pendidikan',
            NULL,
            '070.18 Film Dokumenter, Film Pendidikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.18 Film Dokumenter, Film Pendidikan"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.4',
            'Jurnalisme, Jurnalistik, Pers',
            NULL,
            '070.4 Jurnalisme, Jurnalistik, Pers',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.4 Jurnalisme, Jurnalistik, Pers"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.41',
            'Kebijakan Editorial',
            NULL,
            '070.41 Kebijakan Editorial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Kebijakan seleksi berita, presentasi berita, penyajian media berita masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":2,"raw_title":"070.41 Kebijakan Editorial"}]'::jsonb,
            2,
            'Media Berita, Jurnalisme, Penerbitan
Kebijakan seleksi berita, presentasi berita, penyajian media berita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.43',
            'Liputan Berita, Laporan Berita, Pengumpulan Berita',
            NULL,
            '070.43 Liputan Berita, Laporan Berita, Pengumpulan Berita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Reportase masuk ke kelas ini."},{"type":"note","text":"Begitu juga rol film berita."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.43 Liputan Berita, Laporan Berita, Pengumpulan Berita"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Reportase masuk ke kelas ini.
Begitu juga rol film berita.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.5',
            'Penerbitan',
            NULL,
            '070.5 Penerbitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Penerbitan buku, penerbit buku, hubungan penerbit dan penulis/pengarang masuk ke kelas ini."},{"type":"note","text":"Begitu juga klub buku."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":3,"raw_title":"070.5 Penerbitan"}]'::jsonb,
            3,
            'Media Berita, Jurnalisme, Penerbitan
Penerbitan buku, penerbit buku, hubungan penerbit dan penulis/pengarang masuk ke kelas ini.
Begitu juga klub buku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070.92',
            'Jurnalis, Wartawan',
            NULL,
            '070.92 Jurnalis, Wartawan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '070' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Nomor opsional: 920.5 biografi jurnalis."},{"type":"note","text":"Penyiar berita, penyiar radio, penyiar televisi, kuli tinta masuk ke kelas ini."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Amerika Utara"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"070.92 Jurnalis, Wartawan"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan
Nomor opsional: 920.5 biografi jurnalis.
Penyiar berita, penyiar radio, penyiar televisi, kuli tinta masuk ke kelas ini.
Jurnalisme dan Surat Kabar di Amerika Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '071.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '071.1',
            'Jurnalisme di Kanada, Surat Kabar di Kanada',
            NULL,
            '071.1 Jurnalisme di Kanada, Surat Kabar di Kanada',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '071' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 071.1 dengan mengikuti angka 71 notasi 711 - 719 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar di Quebec 071.14 (bukan 071.7114)."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"071.1 Jurnalisme di Kanada, Surat Kabar di Kanada"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 071.1 dengan mengikuti angka 71 notasi 711 - 719 dari Tabel 2 .
Contoh: surat kabar di Quebec 071.14 (bukan 071.7114).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '071.3 - 071.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '071.3 - 071.9',
            'Jurnalisme dan Surat Kabar di Amerika Serikat',
            NULL,
            '071.3 - 071.9 Jurnalisme dan Surat Kabar di Amerika Serikat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '071' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 071 dengan mengikuti angka 7 notasi 73 - 79 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar New York Times di Amerika Serikat 071.47 (bukan 061.747)."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"071.3 - 071.9 Jurnalisme dan Surat Kabar di Amerika Serikat"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 071 dengan mengikuti angka 7 notasi 73 - 79 dari Tabel 2 .
Contoh: surat kabar New York Times di Amerika Serikat 071.47 (bukan 061.747).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072.1 - 072.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072.1 - 072.8',
            'Jurnalisme dan Surat Kabar di Inggris',
            NULL,
            '072.1 - 072.8 Jurnalisme dan Surat Kabar di Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '072' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 072 dengan mengikuti angka 42 notasi 421 - 429 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar Time of London di London 072.1 (bukan 072.421)."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072.1 - 072.8 Jurnalisme dan Surat Kabar di Inggris"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 072 dengan mengikuti angka 42 notasi 421 - 429 dari Tabel 2 .
Contoh: surat kabar Time of London di London 072.1 (bukan 072.421).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.1',
            'Kumpulan Koleksi Umum Berbahasa Jerman',
            NULL,
            '083.1 Kumpulan Koleksi Umum Berbahasa Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.1 Kumpulan Koleksi Umum Berbahasa Jerman"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.2',
            'Kumpulan Koleksi Umum Berbahasa Frankonia',
            NULL,
            '083.2 Kumpulan Koleksi Umum Berbahasa Frankonia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.2 Kumpulan Koleksi Umum Berbahasa Frankonia"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.3',
            'Kumpulan Koleksi Umum Berbahasa Swabia',
            NULL,
            '083.3 Kumpulan Koleksi Umum Berbahasa Swabia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.3 Kumpulan Koleksi Umum Berbahasa Swabia"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.4',
            'Kumpulan Koleksi Umum Berbahasa Alsatia',
            NULL,
            '083.4 Kumpulan Koleksi Umum Berbahasa Alsatia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.4 Kumpulan Koleksi Umum Berbahasa Alsatia"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.5',
            'Kumpulan Koleksi Umum Berbahasa Swiss-Jerman',
            NULL,
            '083.5 Kumpulan Koleksi Umum Berbahasa Swiss-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.5 Kumpulan Koleksi Umum Berbahasa Swiss-Jerman"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.8',
            'Kumpulan Koleksi Umum Berbahasa Pensylvania-Jerman',
            NULL,
            '083.8 Kumpulan Koleksi Umum Berbahasa Pensylvania-Jerman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.8 Kumpulan Koleksi Umum Berbahasa Pensylvania-Jerman"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.91',
            'Kumpulan Koleksi Umum Berbahasa Yiddish',
            NULL,
            '083.91 Kumpulan Koleksi Umum Berbahasa Yiddish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Kumpulan koleksi umum berbahasa Jerman Barat masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.91 Kumpulan Koleksi Umum Berbahasa Yiddish"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum
Kumpulan koleksi umum berbahasa Jerman Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083.92',
            'Kumpulan Koleksi Umum Berbahasa Frisia',
            NULL,
            '083.92 Kumpulan Koleksi Umum Berbahasa Frisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"083.92 Kumpulan Koleksi Umum Berbahasa Frisia"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '084.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '084.1',
            'Kumpulan Koleksi Umum Berbahasa Prancis',
            NULL,
            '084.1 Kumpulan Koleksi Umum Berbahasa Prancis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '084' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"084.1 Kumpulan Koleksi Umum Berbahasa Prancis"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '084.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '084.91',
            'Kumpulan Koleksi Umum Berbahasa Oksitan, Kumpulan Koleksi Umum Berbahasa Franco-Provencal',
            NULL,
            '084.91 Kumpulan Koleksi Umum Berbahasa Oksitan, Kumpulan Koleksi Umum Berbahasa Franco-Provencal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '084' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"084.91 Kumpulan Koleksi Umum Berbahasa Oksitan, Kumpulan Koleksi Umum Berbahasa Franco-Provencal"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '084.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '084.99',
            'Kumpulan Koleksi Umum Berbahasa Katalan',
            NULL,
            '084.99 Kumpulan Koleksi Umum Berbahasa Katalan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '084' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"084.99 Kumpulan Koleksi Umum Berbahasa Katalan"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum
Kumpulan Koleksi Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.1',
            'Kumpulan Koleksi Umum Berbahasa Italia',
            NULL,
            '085.1 Kumpulan Koleksi Umum Berbahasa Italia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.1 Kumpulan Koleksi Umum Berbahasa Italia"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.7',
            'Kumpulan Koleksi Umum Berbahasa Dalmantia',
            NULL,
            '085.7 Kumpulan Koleksi Umum Berbahasa Dalmantia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.7 Kumpulan Koleksi Umum Berbahasa Dalmantia"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.91',
            'Kumpulan Koleksi Umum Berbahasa Romania',
            NULL,
            '085.91 Kumpulan Koleksi Umum Berbahasa Romania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.91 Kumpulan Koleksi Umum Berbahasa Romania"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085.99',
            'Kumpulan Koleksi Umum Berbahasa Rhaetia, Kumpulan Koleksi Umum Berbahasa Sardinia, Kumpulan Koleksi Umum',
            NULL,
            '085.99 Kumpulan Koleksi Umum Berbahasa Rhaetia, Kumpulan Koleksi Umum Berbahasa Sardinia, Kumpulan Koleksi Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '085' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Berbahasa Korsica"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085.99 Kumpulan Koleksi Umum Berbahasa Rhaetia, Kumpulan Koleksi Umum Berbahasa Sardinia, Kumpulan Koleksi Umum"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum
Berbahasa Korsica'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086.1',
            'Kumpulan Koleksi Umum Berbahasa Spanyol',
            NULL,
            '086.1 Kumpulan Koleksi Umum Berbahasa Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '086' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086.1 Kumpulan Koleksi Umum Berbahasa Spanyol"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086.7',
            'Kumpulan Koleksi Umum Berbahasa Yudeo-Spanyol',
            NULL,
            '086.7 Kumpulan Koleksi Umum Berbahasa Yudeo-Spanyol',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '086' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086.7 Kumpulan Koleksi Umum Berbahasa Yudeo-Spanyol"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086.8',
            'Kumpulan Koleksi Umum Berbahasa Papiamento',
            NULL,
            '086.8 Kumpulan Koleksi Umum Berbahasa Papiamento',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '086' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086.8 Kumpulan Koleksi Umum Berbahasa Papiamento"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086.9',
            'Kumpulan Koleksi Umum Berbahasa Portugis',
            NULL,
            '086.9 Kumpulan Koleksi Umum Berbahasa Portugis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '086' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086.9 Kumpulan Koleksi Umum Berbahasa Portugis"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086.99',
            'Kumpulan Koleksi Umum Berbahasa Galisia',
            NULL,
            '086.99 Kumpulan Koleksi Umum Berbahasa Galisia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '086.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Kumpulan koleksi berbahasa Gallegan masuk ke kelas ini."},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086.99 Kumpulan Koleksi Umum Berbahasa Galisia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Kumpulan koleksi berbahasa Gallegan masuk ke kelas ini.
Kumpulan Koleksi Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.1',
            'Kumpulan Koleksi Umum Berbahasa Rusia',
            NULL,
            '087.1 Kumpulan Koleksi Umum Berbahasa Rusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"087.1 Kumpulan Koleksi Umum Berbahasa Rusia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.82',
            'Kumpulan Koleksi Umum Berbahasa Serbia',
            NULL,
            '087.82 Kumpulan Koleksi Umum Berbahasa Serbia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"087.82 Kumpulan Koleksi Umum Berbahasa Serbia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.83',
            'Kumpulan Koleksi Umum Berbahasa Kroasia',
            NULL,
            '087.83 Kumpulan Koleksi Umum Berbahasa Kroasia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.83 Kumpulan Koleksi Umum Berbahasa Kroasia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.84',
            'Kumpulan Koleksi Umum Berbahasa Slovenia',
            NULL,
            '087.84 Kumpulan Koleksi Umum Berbahasa Slovenia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.84 Kumpulan Koleksi Umum Berbahasa Slovenia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.85',
            'Kumpulan Koleksi Umum Berbahasa Polandia',
            NULL,
            '087.85 Kumpulan Koleksi Umum Berbahasa Polandia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.85 Kumpulan Koleksi Umum Berbahasa Polandia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.86',
            'Kumpulan Koleksi Umum Berbahasa Ceko',
            NULL,
            '087.86 Kumpulan Koleksi Umum Berbahasa Ceko',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.86 Kumpulan Koleksi Umum Berbahasa Ceko"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.87',
            'Kumpulan Koleksi Umum Berbahasa Slovakia',
            NULL,
            '087.87 Kumpulan Koleksi Umum Berbahasa Slovakia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.87 Kumpulan Koleksi Umum Berbahasa Slovakia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.88',
            'Kumpulan Koleksi Umum Berbahasa Wendish',
            NULL,
            '087.88 Kumpulan Koleksi Umum Berbahasa Wendish',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Kumpulan koleksi umum berbahasa Sorbia, kumpulan koleksi umum berbahasa Lusatia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.88 Kumpulan Koleksi Umum Berbahasa Wendish"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Kumpulan koleksi umum berbahasa Sorbia, kumpulan koleksi umum berbahasa Lusatia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.91',
            'Kumpulan Koleksi Umum Berbahasa Ukrania',
            NULL,
            '087.91 Kumpulan Koleksi Umum Berbahasa Ukrania',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.91 Kumpulan Koleksi Umum Berbahasa Ukrania"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087.99',
            'Kumpulan Koleksi Umum Berbahasa Belarus',
            NULL,
            '087.99 Kumpulan Koleksi Umum Berbahasa Belarus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '087' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Skandinavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"087.99 Kumpulan Koleksi Umum Berbahasa Belarus"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Kumpulan Koleksi Umum Berbahasa Skandinavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.61',
            'Kumpulan Koleksi Umum Berbahasa Islandia Kuno',
            NULL,
            '088.61 Kumpulan Koleksi Umum Berbahasa Islandia Kuno',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"088.61 Kumpulan Koleksi Umum Berbahasa Islandia Kuno"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.7',
            'Kumpulan Koleksi Umum Berbahasa Swedia',
            NULL,
            '088.7 Kumpulan Koleksi Umum Berbahasa Swedia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"088.7 Kumpulan Koleksi Umum Berbahasa Swedia"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.81',
            'Kumpulan Koleksi Umum Berbahasa Denmark',
            NULL,
            '088.81 Kumpulan Koleksi Umum Berbahasa Denmark',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"088.81 Kumpulan Koleksi Umum Berbahasa Denmark"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.82',
            'Kumpulan Koleksi Umum Berbahasa Norwegia',
            NULL,
            '088.82 Kumpulan Koleksi Umum Berbahasa Norwegia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"088.82 Kumpulan Koleksi Umum Berbahasa Norwegia"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088.9',
            'Kumpulan Koleksi Umum Berbahasa Jerman Timur',
            NULL,
            '088.9 Kumpulan Koleksi Umum Berbahasa Jerman Timur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '088' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Kumpulan koleksi umum berbahasa Burgundian, kumpulan koleksi umum berbahasa Gothic, kumpulan koleksi umum berbahasa"},{"type":"note","text":"Vandalic masuk ke kelas ini."},{"type":"note","text":"Kumpulan Koleksi Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"088.9 Kumpulan Koleksi Umum Berbahasa Jerman Timur"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Kumpulan koleksi umum berbahasa Burgundian, kumpulan koleksi umum berbahasa Gothic, kumpulan koleksi umum berbahasa
Vandalic masuk ke kelas ini.
Kumpulan Koleksi Umum dalam Bahasa-bahasa Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '094.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '094.2',
            'Buku Cetakan Awal',
            NULL,
            '094.2 Buku Cetakan Awal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '094' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku yang dicetak mulai tahun 1501 sampai dengan tahun 1700."}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"094.2 Buku Cetakan Awal"}]'::jsonb,
            2,
            'Buku Langka
Buku yang dicetak mulai tahun 1501 sampai dengan tahun 1700.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '094.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '094.4',
            'Buku Edisi Spesial',
            NULL,
            '094.4 Buku Edisi Spesial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '094' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku edisi pertama, edisi khusus, edisi terbatas masuk ke kelas ini."},{"type":"note","text":"Begitu juga mahakarya tipografis."},{"type":"note","text":"Buku Berjilid Khusus"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"094.4 Buku Edisi Spesial"}]'::jsonb,
            2,
            'Buku Langka
Buku edisi pertama, edisi khusus, edisi terbatas masuk ke kelas ini.
Begitu juga mahakarya tipografis.
Buku Berjilid Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '098.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '098.1',
            'Karya Terlarang',
            NULL,
            '098.1 Karya Terlarang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '098' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"098.1 Karya Terlarang"}]'::jsonb,
            2,
            'Buku Langka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;


    RAISE NOTICE 'Bagian 2 (Entri 229-456) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
