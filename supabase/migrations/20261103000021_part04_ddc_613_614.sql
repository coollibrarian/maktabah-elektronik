-- ====================================================================
-- Maktabah Elektronik — DDC 613–614 (Kesehatan Pribadi, Higiene & Kesehatan Masyarakat) (Bagian 04 dari 24)
-- Total Entri: 95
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613',
            'Kesehatan dan Keamanan Pribadi',
            NULL,
            '613 Kesehatan dan Keamanan Pribadi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesehatan dan keamanan pribadi, atau kesehatan pribadi saja masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang ilmu kesehatan pribadi dan ilmu kesehatan umum, penyuluhan kesehatan, higienis perseorangan, higienis"},{"type":"note","text":"individu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kebersihan pribadi; kelaskan di 613.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk keamanan pribadi saja; kelaskan di 613.6."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":27,"raw_title":"613 Kesehatan dan Keamanan Pribadi"}]'::jsonb,
            27,
            'Kesehatan dan keamanan pribadi, atau kesehatan pribadi saja masuk ke kelas ini.
Karya komprehensif tentang ilmu kesehatan pribadi dan ilmu kesehatan umum, penyuluhan kesehatan, higienis perseorangan, higienis
individu masuk ke kelas ini.
Jangan digunakan untuk kebersihan pribadi; kelaskan di 613.4.
Jangan digunakan untuk keamanan pribadi saja; kelaskan di 613.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614',
            'Kedokteran Forensik, Penyebab Penyakit, Pencegahan Penyakit pada Masyarakat',
            NULL,
            '614 Kedokteran Forensik, Penyebab Penyakit, Pencegahan Penyakit pada Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '610' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk kedokteran forensik saja; kelaskan di 614.1."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyebab luka saja; kelaskan di 614.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyebab penyakit saja; kelaskan di 614.42."},{"type":"exclusion_note","text":"Jangan digunakan untuk pencegahan penyakit pada masyarakat saja; kelaskan di 614.44."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"614 Kedokteran Forensik, Penyebab Penyakit, Pencegahan Penyakit pada Masyarakat"}]'::jsonb,
            31,
            'Jangan digunakan untuk kedokteran forensik saja; kelaskan di 614.1.
Jangan digunakan untuk penyebab luka saja; kelaskan di 614.3.
Jangan digunakan untuk penyebab penyakit saja; kelaskan di 614.42.
Jangan digunakan untuk pencegahan penyakit pada masyarakat saja; kelaskan di 614.44.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.1',
            'Kesehatan Lingkungan, Faktor Lingkungan yang Memengaruhi Kesehatan Pribadi',
            NULL,
            '613.1 Kesehatan Lingkungan, Faktor Lingkungan yang Memengaruhi Kesehatan Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang ilmu kesehatan lingkungan masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang kesehatan lingkungan pribadi masuk ke kelas ini."},{"type":"note","text":"Begitu juga faktor cuaca dan iklim, faktor kelembapan udara, faktor perubahan cuaca, faktor sinar matahari, faktor udara dan cahaya."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":27,"raw_title":"613.1 Kesehatan Lingkungan, Faktor Lingkungan yang Memengaruhi Kesehatan Pribadi"}]'::jsonb,
            27,
            'Karya komprehensif tentang ilmu kesehatan lingkungan masuk ke kelas ini.
Karya komprehensif tentang kesehatan lingkungan pribadi masuk ke kelas ini.
Begitu juga faktor cuaca dan iklim, faktor kelembapan udara, faktor perubahan cuaca, faktor sinar matahari, faktor udara dan cahaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.2',
            'Diet, Ilmu Diet',
            NULL,
            '613.2 Diet, Ilmu Diet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Aplikasi nutrisi/nutrisi terapan, karya komprehensif tentang nilai kandungan nutrisi dalam makanan, panduan makanan dan minuman"},{"type":"note","text":"bergizi, susunan makanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu gizi dan nutrisi terapan, ilmu gizi, dan nutrisi kedokteran."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":27,"raw_title":"613.2 Diet, Ilmu Diet"}]'::jsonb,
            27,
            'Aplikasi nutrisi/nutrisi terapan, karya komprehensif tentang nilai kandungan nutrisi dalam makanan, panduan makanan dan minuman
bergizi, susunan makanan masuk ke kelas ini.
Begitu juga ilmu gizi dan nutrisi terapan, ilmu gizi, dan nutrisi kedokteran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.04',
            'Kesehatan Pribadi untuk Jenis Kelamin, Usia, dan Kelompok Tertentu',
            NULL,
            '613.04 Kesehatan Pribadi untuk Jenis Kelamin, Usia, dan Kelompok Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang kesehatan dan pribadi untuk jenis kelamin, usia, dan kelompok tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga promosi kesehatan untuk laki-laki, promosi kesehatan untuk perempuan, promosi kesehatan untuk bayi, promosi kesehatan"},{"type":"note","text":"untuk anak-anak, remaja, dan orang tua."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":27,"raw_title":"613.04 Kesehatan Pribadi untuk Jenis Kelamin, Usia, dan Kelompok Tertentu"}]'::jsonb,
            27,
            'Karya komprehensif tentang kesehatan dan pribadi untuk jenis kelamin, usia, dan kelompok tertentu masuk ke kelas ini.
Begitu juga promosi kesehatan untuk laki-laki, promosi kesehatan untuk perempuan, promosi kesehatan untuk bayi, promosi kesehatan
untuk anak-anak, remaja, dan orang tua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.4',
            'Pola Hidup Bersih, Pola Hidup Sehat, Kebersihan Pribadi, Kebersihan Diri dan Individu',
            NULL,
            '613.4 Pola Hidup Bersih, Pola Hidup Sehat, Kebersihan Pribadi, Kebersihan Diri dan Individu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.4 Pola Hidup Bersih, Pola Hidup Sehat, Kebersihan Pribadi, Kebersihan Diri dan Individu"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.5',
            'Kesehatan di Lingkungan Buatan',
            NULL,
            '613.5 Kesehatan di Lingkungan Buatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesehatan di ruang tertutup, kesehatan di rumah, kesehatan di kantor, temperatur ruang, temperatur kamar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.5 Kesehatan di Lingkungan Buatan"}]'::jsonb,
            29,
            'Kesehatan di ruang tertutup, kesehatan di rumah, kesehatan di kantor, temperatur ruang, temperatur kamar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.6',
            'Keselamatan Pribadi dan Topik Khusus tentang Kesehatan',
            NULL,
            '613.6 Keselamatan Pribadi dan Topik Khusus tentang Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Keselamatan personal, keselamatan pribadi, pertahanan diri, kesehatan dalam bepergian, survival dari kecelakaan dan bencana masuk"},{"type":"note","text":"ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.6 Keselamatan Pribadi dan Topik Khusus tentang Kesehatan"}]'::jsonb,
            29,
            'Keselamatan personal, keselamatan pribadi, pertahanan diri, kesehatan dalam bepergian, survival dari kecelakaan dan bencana masuk
ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.7',
            'Kesehatan dan Kesegaran Jasmani',
            NULL,
            '613.7 Kesehatan dan Kesegaran Jasmani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang diet dan fitness masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk diet saja; kelaskan di 613.2."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.7 Kesehatan dan Kesegaran Jasmani"}]'::jsonb,
            29,
            'Karya komprehensif tentang diet dan fitness masuk ke kelas ini.
Jangan digunakan untuk diet saja; kelaskan di 613.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.8',
            'Pencegahan Personal terhadap Kecanduan dan Ketagihan, Penyalahgunaan Narkoba',
            NULL,
            '613.8 Pencegahan Personal terhadap Kecanduan dan Ketagihan, Penyalahgunaan Narkoba',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Pencegahan terhadap kecanduan obat terlarang, pencegahan terhadap kecanduan alkohol dan minuman keras masuk ke kelas ini."},{"type":"note","text":"Begitu juga pencegahan terhadap kecanduan rokok, nikotin, dan tembakau."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang penyalahgunaan bahan kimia dan obat-obatan; kelaskan di 362.29."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyalahgunaan obat-obatan; kelaskan di 616.86."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyalahgunaan alkohol; kelaskan di 616.861."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyalahgunaan tembakau; kelaskan di 616.865."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.8 Pencegahan Personal terhadap Kecanduan dan Ketagihan, Penyalahgunaan Narkoba"}]'::jsonb,
            30,
            'Pencegahan terhadap kecanduan obat terlarang, pencegahan terhadap kecanduan alkohol dan minuman keras masuk ke kelas ini.
Begitu juga pencegahan terhadap kecanduan rokok, nikotin, dan tembakau.
Jangan digunakan untuk karya interdisipliner tentang penyalahgunaan bahan kimia dan obat-obatan; kelaskan di 362.29.
Jangan digunakan untuk penyalahgunaan obat-obatan; kelaskan di 616.86.
Jangan digunakan untuk penyalahgunaan alkohol; kelaskan di 616.861.
Jangan digunakan untuk penyalahgunaan tembakau; kelaskan di 616.865.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.9',
            'Teknologi Reproduksi dan Kesehatan Seks',
            NULL,
            '613.9 Teknologi Reproduksi dan Kesehatan Seks',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk kesehatan seks saja; kelaskan di 613.95."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.9 Teknologi Reproduksi dan Kesehatan Seks"}]'::jsonb,
            30,
            'Jangan digunakan untuk kesehatan seks saja; kelaskan di 613.95.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.1',
            'Kedokteran Forensik, Forensik Kedokteran, Jurisprudensi Kedokteran, Jurisprudensi Medis',
            NULL,
            '614.1 Kedokteran Forensik, Forensik Kedokteran, Jurisprudensi Kedokteran, Jurisprudensi Medis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Patologi forensik masuk ke kelas ini."},{"type":"note","text":"Begitu juga keperawatan forensik, kimia forensik, toksikologi forensik, psikologi dan psikiatri forensik, antropologi forensik, osteologi"},{"type":"note","text":"forensik, kedokteran gigi forensik."},{"type":"note","text":"Begitu juga autopsi/otopsi, bedah mayat."},{"type":"exclusion_note","text":"Jangan digunakan untuk patologi; kelaskan di 616.07."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"614.1 Kedokteran Forensik, Forensik Kedokteran, Jurisprudensi Kedokteran, Jurisprudensi Medis"}]'::jsonb,
            31,
            'Patologi forensik masuk ke kelas ini.
Begitu juga keperawatan forensik, kimia forensik, toksikologi forensik, psikologi dan psikiatri forensik, antropologi forensik, osteologi
forensik, kedokteran gigi forensik.
Begitu juga autopsi/otopsi, bedah mayat.
Jangan digunakan untuk patologi; kelaskan di 616.07.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.3',
            'Penyebab Luka dan Cedera',
            NULL,
            '614.3 Penyebab Luka dan Cedera',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sebab-sebab luka dan luasnya luka masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang luka; kelaskan di 617.1."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"614.3 Penyebab Luka dan Cedera"}]'::jsonb,
            31,
            'Sebab-sebab luka dan luasnya luka masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang luka; kelaskan di 617.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.4',
            'Epidemiologi',
            NULL,
            '614.4 Epidemiologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Epidemiologi: ilmu yang mempelajari penyebaran penyakit dan penyakit-penyakit epidemik."},{"type":"note","text":"Epidemi, pandemi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.4 Epidemiologi"}]'::jsonb,
            32,
            'Epidemiologi: ilmu yang mempelajari penyebaran penyakit dan penyakit-penyakit epidemik.
Epidemi, pandemi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5',
            'Timbulnya Penyakit, Penyebaran Penyakit, dan Pengawasan Penyakit Tertentu',
            NULL,
            '614.5 Timbulnya Penyakit, Penyebaran Penyakit, dan Pengawasan Penyakit Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyebab, penyebaran, pencegahan penyakit tertentu masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit medis; kelaskan di 616."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular; kelaskan di 616.9."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.5 Timbulnya Penyakit, Penyebaran Penyakit, dan Pengawasan Penyakit Tertentu"}]'::jsonb,
            33,
            'Penyebab, penyebaran, pencegahan penyakit tertentu masuk ke kelas ini.
Jangan digunakan untuk penyakit medis; kelaskan di 616.
Jangan digunakan untuk penyakit menular; kelaskan di 616.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.6',
            'Pengurusan dan Penatalaksanaan Jenazah',
            NULL,
            '614.6 Pengurusan dan Penatalaksanaan Jenazah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyebab kematian ditinjau dari segi medis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kematian medis; kelaskan di 616.078."},{"type":"note","text":"Farmakologi dan Terapi"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.6 Pengurusan dan Penatalaksanaan Jenazah"}]'::jsonb,
            38,
            'Penyebab kematian ditinjau dari segi medis masuk ke kelas ini.
Jangan digunakan untuk kematian medis; kelaskan di 616.078.
Farmakologi dan Terapi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.423 - 614.429'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.423 - 614.429',
            'Penyebab dan Timbulnya Wabah Penyakit di Lokasi Tertentu, Survei Kesehatan di Lokasi Tertentu, Geografi',
            NULL,
            '614.423 - 614.429 Penyebab dan Timbulnya Wabah Penyakit di Lokasi Tertentu, Survei Kesehatan di Lokasi Tertentu, Geografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Medis di Lokasi Tertentu"},{"type":"note","text":"Tambahkan pada nomor dasar 614.42 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: wabah penyakit di Amerika Serikat 614.4273, survei kesehatan di Amerika Serikat 614.4273, geografi medis di India 614.4254."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.423 - 614.429 Penyebab dan Timbulnya Wabah Penyakit di Lokasi Tertentu, Survei Kesehatan di Lokasi Tertentu, Geografi"}]'::jsonb,
            32,
            'Medis di Lokasi Tertentu
Tambahkan pada nomor dasar 614.42 notasi 3 - 9 dari Tabel 2 .
Contoh: wabah penyakit di Amerika Serikat 614.4273, survei kesehatan di Amerika Serikat 614.4273, geografi medis di India 614.4254.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.23',
            'Diet Kalori',
            NULL,
            '613.23 Diet Kalori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.23 Diet Kalori"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.24',
            'Diet Penambahan Berat Badan',
            NULL,
            '613.24 Diet Penambahan Berat Badan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.24 Diet Penambahan Berat Badan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.25',
            'Diet Pengurangan Berat Badan',
            NULL,
            '613.25 Diet Pengurangan Berat Badan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.25 Diet Pengurangan Berat Badan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.26',
            'Pengaturan Diet Lainnya',
            NULL,
            '613.26 Pengaturan Diet Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Diet susu, diet serat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.26 Pengaturan Diet Lainnya"}]'::jsonb,
            28,
            'Diet susu, diet serat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.27',
            'Diet Makanan Tertentu',
            NULL,
            '613.27 Diet Makanan Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.27 Diet Makanan Tertentu"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.28',
            'Diet Elemen Nutrisi Tertentu',
            NULL,
            '613.28 Diet Elemen Nutrisi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Diet rendah korbohidrat, diet bebas gula, diet rendah lemak, diet rendah kolesterol, diet rendah garam, diet bebas garam masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.28 Diet Elemen Nutrisi Tertentu"}]'::jsonb,
            28,
            'Diet rendah korbohidrat, diet bebas gula, diet rendah lemak, diet rendah kolesterol, diet rendah garam, diet bebas garam masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.41',
            'Mandi',
            NULL,
            '613.41 Mandi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Sauna, shower, cuci muka, cuci tangan, membersihkan diri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.41 Mandi"}]'::jsonb,
            29,
            'Sauna, shower, cuci muka, cuci tangan, membersihkan diri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.71',
            'Latihan dan Olahraga',
            NULL,
            '613.71 Latihan dan Olahraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Aerobik, senam kesegaran jasmani masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.71 Latihan dan Olahraga"}]'::jsonb,
            29,
            'Aerobik, senam kesegaran jasmani masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.95',
            'Kesehatan Seks',
            NULL,
            '613.95 Kesehatan Seks',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesehatan reproduksi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"613.95 Kesehatan Seks"}]'::jsonb,
            31,
            'Kesehatan reproduksi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.96',
            'Teknik Hubungan Seksual',
            NULL,
            '613.96 Teknik Hubungan Seksual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Teknik berhubungan seks masuk ke kelas ini."},{"type":"note","text":"Kedokteran Forensik, Penyebab Penyakit, Pencegahan Penyakit pada Masyarakat"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"613.96 Teknik Hubungan Seksual"}]'::jsonb,
            31,
            'Teknik berhubungan seks masuk ke kelas ini.
Kedokteran Forensik, Penyebab Penyakit, Pencegahan Penyakit pada Masyarakat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.262',
            'Diet Vegetarian',
            NULL,
            '613.262 Diet Vegetarian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.262 Diet Vegetarian"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.286',
            'Antioksidan',
            NULL,
            '613.286 Antioksidan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.28' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.286 Antioksidan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.704',
            'Topik Khusus tentang Kesegaran Jasmani',
            NULL,
            '613.704 Topik Khusus tentang Kesegaran Jasmani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kesegaran jasmani untuk anak, kesegaran jasmani untuk remaja, kesegaran jasmani untuk dewasa, kesegaran jasmani untuk pria,"},{"type":"note","text":"kesegaran jasmani untuk wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.704 Topik Khusus tentang Kesegaran Jasmani"}]'::jsonb,
            29,
            'Kesegaran jasmani untuk anak, kesegaran jasmani untuk remaja, kesegaran jasmani untuk dewasa, kesegaran jasmani untuk pria,
kesegaran jasmani untuk wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.711',
            'Kesehatan Personal Atlet',
            NULL,
            '613.711 Kesehatan Personal Atlet',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.711 Kesehatan Personal Atlet"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.712',
            'Latihan untuk Mengurangi Berat Badan',
            NULL,
            '613.712 Latihan untuk Mengurangi Berat Badan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.712 Latihan untuk Mengurangi Berat Badan"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.713',
            'Binaraga',
            NULL,
            '613.713 Binaraga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya interdisipliner tentang binaraga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.713 Binaraga"}]'::jsonb,
            30,
            'Karya interdisipliner tentang binaraga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.714'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.714',
            'Latihan Gimnastik',
            NULL,
            '613.714 Latihan Gimnastik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.714 Latihan Gimnastik"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.716'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.716',
            'Latihan Air',
            NULL,
            '613.716 Latihan Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Berenang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.716 Latihan Air"}]'::jsonb,
            30,
            'Berenang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.717'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.717',
            'Berlari dan Berjalan, Lari dan Jalan',
            NULL,
            '613.717 Berlari dan Berjalan, Lari dan Jalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Jogging masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.717 Berlari dan Berjalan, Lari dan Jalan"}]'::jsonb,
            30,
            'Jogging masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.792',
            'Relaksasi',
            NULL,
            '613.792 Relaksasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.792 Relaksasi"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.2082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.2082',
            'Diet untuk Wanita',
            NULL,
            '613.2082 Diet untuk Wanita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.2082 Diet untuk Wanita"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.2083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.2083',
            'Diet untuk Anak-anak dan Remaja',
            NULL,
            '613.2083 Diet untuk Anak-anak dan Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.2083 Diet untuk Anak-anak dan Remaja"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.7046'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.7046',
            'Latihan Yoga',
            NULL,
            '613.7046 Latihan Yoga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":29,"raw_title":"613.7046 Latihan Yoga"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.7149'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.7149',
            'Latihan Isometrik',
            NULL,
            '613.7149 Latihan Isometrik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.714' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.7149 Latihan Isometrik"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.7182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.7182',
            'Latihan Pemanasan',
            NULL,
            '613.7182 Latihan Pemanasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.71' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":30,"raw_title":"613.7182 Latihan Pemanasan"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.9071'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.9071',
            'Pendidikan Seks, Pendidikan Reproduksi',
            NULL,
            '613.9071 Pendidikan Seks, Pendidikan Reproduksi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":31,"raw_title":"613.9071 Pendidikan Seks, Pendidikan Reproduksi"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '613.20832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '613.20832',
            'Diet untuk Bayi, Diet untuk Balita',
            NULL,
            '613.20832 Diet untuk Bayi, Diet untuk Balita',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '613.2083' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":28,"raw_title":"613.20832 Diet untuk Bayi, Diet untuk Balita"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.42',
            'Penyebab dan Timbulnya Wabah Penyakit',
            NULL,
            '614.42 Penyebab dan Timbulnya Wabah Penyakit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Survei kesehatan, geografi medis masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit medis; kelaskan di 616."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.42 Penyebab dan Timbulnya Wabah Penyakit"}]'::jsonb,
            32,
            'Survei kesehatan, geografi medis masuk ke kelas ini.
Jangan digunakan untuk penyakit medis; kelaskan di 616.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.43',
            'Vektor Penyakit dan Penyebaran Penyakit oleh Air',
            NULL,
            '614.43 Vektor Penyakit dan Penyebaran Penyakit oleh Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Vektor merupakan organisme invertebrata yang tidak menyebabkan penyakit tetapi menyebarkannya dengan membawa patogen dari"},{"type":"note","text":"satu inang ke yang lain."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.43 Vektor Penyakit dan Penyebaran Penyakit oleh Air"}]'::jsonb,
            32,
            'Vektor merupakan organisme invertebrata yang tidak menyebabkan penyakit tetapi menyebarkannya dengan membawa patogen dari
satu inang ke yang lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.44',
            'Pencegahan Penyakit Masyarakat, Tindakan Preventif Masyarakat terhadap Penyakit',
            NULL,
            '614.44 Pencegahan Penyakit Masyarakat, Tindakan Preventif Masyarakat terhadap Penyakit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karya komprehensif tentang tindakan preventif dan pencegahan penyakit di masyarakat masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pencegahan penyakit dengan obat; kelaskan di 615.1."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.44 Pencegahan Penyakit Masyarakat, Tindakan Preventif Masyarakat terhadap Penyakit"}]'::jsonb,
            33,
            'Karya komprehensif tentang tindakan preventif dan pencegahan penyakit di masyarakat masuk ke kelas ini.
Jangan digunakan untuk pencegahan penyakit dengan obat; kelaskan di 615.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.45',
            'Isolasi Pasien',
            NULL,
            '614.45 Isolasi Pasien',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.45 Isolasi Pasien"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.46',
            'Karantina',
            NULL,
            '614.46 Karantina',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Karantina wilayah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.46 Karantina"}]'::jsonb,
            33,
            'Karantina wilayah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.47',
            'Imunisasi, Vaksinasi',
            NULL,
            '614.47 Imunisasi, Vaksinasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.47 Imunisasi, Vaksinasi"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.48',
            'Desinfeksi, Fumigasi, Sterilisasi',
            NULL,
            '614.48 Desinfeksi, Fumigasi, Sterilisasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Desinfektan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembasmian kuman."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.48 Desinfeksi, Fumigasi, Sterilisasi"}]'::jsonb,
            33,
            'Desinfektan masuk ke kelas ini.
Begitu juga pembasmian kuman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.49',
            'Sejarah Epidemi, Sejarah Pandemi',
            NULL,
            '614.49 Sejarah Epidemi, Sejarah Pandemi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tambahkan pada nomor dasar 614.49 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sejarah epidemi di Inggris 614.4941, sejarah pandemi di Inggris 614.4941."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.49 Sejarah Epidemi, Sejarah Pandemi"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 614.49 notasi 1 - 9 dari Tabel 2 .
Contoh: sejarah epidemi di Inggris 614.4941, sejarah pandemi di Inggris 614.4941.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.55',
            'Penyebab, Penyebaran, dan Pencegahan Mikosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan',
            NULL,
            '614.55 Penyebab, Penyebaran, dan Pencegahan Mikosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"oleh Jamur"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit mikosis; kelaskan di 616.969."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.55 Penyebab, Penyebaran, dan Pencegahan Mikosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan"}]'::jsonb,
            36,
            'oleh Jamur
Jangan digunakan untuk penyakit mikosis; kelaskan di 616.969.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.56',
            'Penyebab, Penyebaran, dan Pencegahan Zoonosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang',
            NULL,
            '614.56 Penyebab, Penyebaran, dan Pencegahan Zoonosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Disebabkan oleh Hewan; Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Binatang"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit zoonosis; kelaskan di 616.959."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.56 Penyebab, Penyebaran, dan Pencegahan Zoonosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang"}]'::jsonb,
            36,
            'Disebabkan oleh Hewan; Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Binatang
Jangan digunakan untuk penyakit zoonosis; kelaskan di 616.959.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.57',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Bakteri',
            NULL,
            '614.57 Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Bakteri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena infeksi bakteri; kelaskan di 616.92."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.57 Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Bakteri"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit menular karena infeksi bakteri; kelaskan di 616.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.58',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit karena Virus',
            NULL,
            '614.58 Penyebab, Penyebaran, dan Pencegahan Penyakit karena Virus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena virus; kelaskan di 616.91."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.58 Penyebab, Penyebaran, dan Pencegahan Penyakit karena Virus"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit menular karena virus; kelaskan di 616.91.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.59',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit pada Punggung, Sistem, dan Organ',
            NULL,
            '614.59 Penyebab, Penyebaran, dan Pencegahan Penyakit pada Punggung, Sistem, dan Organ',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit pada punggung; kelaskan di 617.564."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.59 Penyebab, Penyebaran, dan Pencegahan Penyakit pada Punggung, Sistem, dan Organ"}]'::jsonb,
            38,
            'Jangan digunakan untuk penyakit pada punggung; kelaskan di 617.564.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.422',
            'Penyebab dan Timbulnya Wabah Penyakit di area Secara Umum, Survei Kesehatan di Area Secara Umum, Geografi',
            NULL,
            '614.422 Penyebab dan Timbulnya Wabah Penyakit di area Secara Umum, Survei Kesehatan di Area Secara Umum, Geografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Medis di Area Secara Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 614.422 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 ."},{"type":"example","text":"Contoh: wabah penyakit di daerah kutub 614.4221 (bukan 614.42211), survei kesehatan di daerah kutub 614.4221 (bukan 614.42211),"},{"type":"note","text":"geografi medis di daerah tropis 614.4223 (bukan 614.42213)."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.422 Penyebab dan Timbulnya Wabah Penyakit di area Secara Umum, Survei Kesehatan di Area Secara Umum, Geografi"}]'::jsonb,
            32,
            'Medis di Area Secara Umum
Tambahkan pada nomor dasar 614.422 dengan mengikuti angka 1 notasi 11 - 19 dari Tabel 2 .
Contoh: wabah penyakit di daerah kutub 614.4221 (bukan 614.42211), survei kesehatan di daerah kutub 614.4221 (bukan 614.42211),
geografi medis di daerah tropis 614.4223 (bukan 614.42213).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.511',
            'Penyebab, Penyebaran, dan Pencegahan Infeksi Salmonella',
            NULL,
            '614.511 Penyebab, Penyebaran, dan Pencegahan Infeksi Salmonella',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk infeksi pada umumnya; kelaskan di 616.9."},{"type":"exclusion_note","text":"Jangan digunakan untuk infeksi salmonella; kelaskan di 616.927."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.511 Penyebab, Penyebaran, dan Pencegahan Infeksi Salmonella"}]'::jsonb,
            34,
            'Jangan digunakan untuk infeksi pada umumnya; kelaskan di 616.9.
Jangan digunakan untuk infeksi salmonella; kelaskan di 616.927.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.512',
            'Penyebab, Penyebaran, dan Pencegahan Infeksi Clostridium',
            NULL,
            '614.512 Penyebab, Penyebaran, dan Pencegahan Infeksi Clostridium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit infeksi clostridium; kelaskan di 616.931."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.512 Penyebab, Penyebaran, dan Pencegahan Infeksi Clostridium"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit infeksi clostridium; kelaskan di 616.931.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.514',
            'Penyebab, Penyebaran, dan Pencegahan Kolera',
            NULL,
            '614.514 Penyebab, Penyebaran, dan Pencegahan Kolera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit kolera; kelaskan di 616.932."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.514 Penyebab, Penyebaran, dan Pencegahan Kolera"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit kolera; kelaskan di 616.932.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.516'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.516',
            'Penyebab, Penyebaran, dan Pencegahan Disentri',
            NULL,
            '614.516 Penyebab, Penyebaran, dan Pencegahan Disentri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit disentri; kelaskan di 616.935."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.516 Penyebab, Penyebaran, dan Pencegahan Disentri"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit disentri; kelaskan di 616.935.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.518'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.518',
            'Penyebab, Penyebaran, dan Pencegahan Influensa;Penyebab, Penyebaran, dan Pencegahan Flu',
            NULL,
            '614.518 Penyebab, Penyebaran, dan Pencegahan Influensa;Penyebab, Penyebaran, dan Pencegahan Flu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit flu; kelaskan di 616.203."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.518 Penyebab, Penyebaran, dan Pencegahan Influensa;Penyebab, Penyebaran, dan Pencegahan Flu"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit flu; kelaskan di 616.203.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.521',
            'Penyebab, Penyebaran, dan Pencegahan Cacar',
            NULL,
            '614.521 Penyebab, Penyebaran, dan Pencegahan Cacar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit cacar; kelaskan di 616.912."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.521 Penyebab, Penyebaran, dan Pencegahan Cacar"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit cacar; kelaskan di 616.912.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.523',
            'Penyebab, Penyebaran, dan Pencegahan Campak',
            NULL,
            '614.523 Penyebab, Penyebaran, dan Pencegahan Campak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit campak; kelaskan di 616.915."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.523 Penyebab, Penyebaran, dan Pencegahan Campak"}]'::jsonb,
            35,
            'Jangan digunakan untuk penyakit campak; kelaskan di 616.915.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.524'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.524',
            'Penyebab, Penyebaran, dan Pencegahan Rubella',
            NULL,
            '614.524 Penyebab, Penyebaran, dan Pencegahan Rubella',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit rubella; kelaskan di 616.916."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.524 Penyebab, Penyebaran, dan Pencegahan Rubella"}]'::jsonb,
            35,
            'Jangan digunakan untuk penyakit rubella; kelaskan di 616.916.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.525'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.525',
            'Penyebab, Penyebaran, dan Pencegahan Cacar Air',
            NULL,
            '614.525 Penyebab, Penyebaran, dan Pencegahan Cacar Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit cacar air; kelaskan di 616.914."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.525 Penyebab, Penyebaran, dan Pencegahan Cacar Air"}]'::jsonb,
            35,
            'Jangan digunakan untuk penyakit cacar air; kelaskan di 616.914.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.532',
            'Penyebab, Penyebaran, dan Pencegahan Malaria',
            NULL,
            '614.532 Penyebab, Penyebaran, dan Pencegahan Malaria',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit malaria; kelaskan di 616.9362."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.532 Penyebab, Penyebaran, dan Pencegahan Malaria"}]'::jsonb,
            35,
            'Jangan digunakan untuk penyakit malaria; kelaskan di 616.9362.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.541',
            'Penyebab, Penyebaran, dan Pencegahan Demam Kuning',
            NULL,
            '614.541 Penyebab, Penyebaran, dan Pencegahan Demam Kuning',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit demam kuning; kelaskan di 616.91854."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.541 Penyebab, Penyebaran, dan Pencegahan Demam Kuning"}]'::jsonb,
            35,
            'Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205.
Jangan digunakan untuk penyakit demam kuning; kelaskan di 616.91854.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.542',
            'Penyebab, Penyebaran, dan Pencegahan Tuberculosis; Penyebab, Penyebaran, dan Pencegahan TBC',
            NULL,
            '614.542 Penyebab, Penyebaran, dan Pencegahan Tuberculosis; Penyebab, Penyebaran, dan Pencegahan TBC',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit TBC; kelaskan di 616.995."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.542 Penyebab, Penyebaran, dan Pencegahan Tuberculosis; Penyebab, Penyebaran, dan Pencegahan TBC"}]'::jsonb,
            35,
            'Jangan digunakan untuk penyakit TBC; kelaskan di 616.995.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.543',
            'Penyebab, Penyebaran, dan Pencegahan Batuk Rejan',
            NULL,
            '614.543 Penyebab, Penyebaran, dan Pencegahan Batuk Rejan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk batuk rejan; kelaskan di 616.204."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.543 Penyebab, Penyebaran, dan Pencegahan Batuk Rejan"}]'::jsonb,
            35,
            'Jangan digunakan untuk batuk rejan; kelaskan di 616.204.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.544',
            'Penyebab, Penyebaran, dan Pencegahan Gondong',
            NULL,
            '614.544 Penyebab, Penyebaran, dan Pencegahan Gondong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit gondong; kelaskan di 616.313."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.544 Penyebab, Penyebaran, dan Pencegahan Gondong"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit gondong; kelaskan di 616.313.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.546'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.546',
            'Penyebab, Penyebaran, dan Pencegahan Kusta; Penyebab, Penyebaran, dan Pencegahan Lepra',
            NULL,
            '614.546 Penyebab, Penyebaran, dan Pencegahan Kusta; Penyebab, Penyebaran, dan Pencegahan Lepra',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit lepra; kelaskan di 616.998."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.546 Penyebab, Penyebaran, dan Pencegahan Kusta; Penyebab, Penyebaran, dan Pencegahan Lepra"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit lepra; kelaskan di 616.998.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.547'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.547',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit Menular Seksual',
            NULL,
            '614.547 Penyebab, Penyebaran, dan Pencegahan Penyakit Menular Seksual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular seksual; kelaskan di 616.951."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.547 Penyebab, Penyebaran, dan Pencegahan Penyakit Menular Seksual"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit menular seksual; kelaskan di 616.951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.549'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.549',
            'Penyebab, Penyebaran, dan Pencegahan Polio',
            NULL,
            '614.549 Penyebab, Penyebaran, dan Pencegahan Polio',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit polio; kelaskan di 616.835."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.549 Penyebab, Penyebaran, dan Pencegahan Polio"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit polio; kelaskan di 616.835.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.561'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.561',
            'Penyebab, Penyebaran, dan Pencegahan Antraks',
            NULL,
            '614.561 Penyebab, Penyebaran, dan Pencegahan Antraks',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit antraks; kelaskan di 616.956."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.561 Penyebab, Penyebaran, dan Pencegahan Antraks"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit antraks; kelaskan di 616.956.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.562'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.562',
            'Penyebab, Penyebaran, dan Pencegahan Trikinosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang',
            NULL,
            '614.562 Penyebab, Penyebaran, dan Pencegahan Trikinosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Disebabkan oleh Cacing Gelang"}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.562 Penyebab, Penyebaran, dan Pencegahan Trikinosis; Penyebab, Penyebaran, dan Pencegahan Penyakit yang"}]'::jsonb,
            37,
            'Disebabkan oleh Cacing Gelang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.563'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.563',
            'Penyebab, Penyebaran, dan Pencegahan Rabies; Penyebab, Penyebaran, dan Pencegahan Penyakit Anjing Gila',
            NULL,
            '614.563 Penyebab, Penyebaran, dan Pencegahan Rabies; Penyebab, Penyebaran, dan Pencegahan Penyakit Anjing Gila',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit rabies; kelaskan di 616.953."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.563 Penyebab, Penyebaran, dan Pencegahan Rabies; Penyebab, Penyebaran, dan Pencegahan Penyakit Anjing Gila"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit rabies; kelaskan di 616.953.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.564'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.564',
            'Penyebab, Penyebaran, dan Pencegahan Glander',
            NULL,
            '614.564 Penyebab, Penyebaran, dan Pencegahan Glander',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit glander; kelaskan di 616.954."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.564 Penyebab, Penyebaran, dan Pencegahan Glander"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit glander; kelaskan di 616.954.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.565'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.565',
            'Penyebab, Penyebaran, dan Pencegahan Brucellosis',
            NULL,
            '614.565 Penyebab, Penyebaran, dan Pencegahan Brucellosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit brucellosis; kelaskan di 616.957."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.565 Penyebab, Penyebaran, dan Pencegahan Brucellosis"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit brucellosis; kelaskan di 616.957.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.566'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.566',
            'Penyebab, Penyebaran, dan Pencegahan Psittacosis',
            NULL,
            '614.566 Penyebab, Penyebaran, dan Pencegahan Psittacosis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.56' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit psittacosis; kelaskan di 616.958."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.566 Penyebab, Penyebaran, dan Pencegahan Psittacosis"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit psittacosis; kelaskan di 616.958.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.598',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit pada Otak',
            NULL,
            '614.598 Penyebab, Penyebaran, dan Pencegahan Penyakit pada Otak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Kerusakan pada otak, gegar otak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.598 Penyebab, Penyebaran, dan Pencegahan Penyakit pada Otak"}]'::jsonb,
            38,
            'Kerusakan pada otak, gegar otak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5112',
            'Penyebab, Penyebaran, dan Pencegahan Demam Tifoid',
            NULL,
            '614.5112 Penyebab, Penyebaran, dan Pencegahan Demam Tifoid',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.511' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit demam tifoid; kelaskan di 616.9272."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.5112 Penyebab, Penyebaran, dan Pencegahan Demam Tifoid"}]'::jsonb,
            34,
            'Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205.
Jangan digunakan untuk penyakit demam tifoid; kelaskan di 616.9272.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5123',
            'Penyebab, Penyebaran, dan Pencegahan Difteri',
            NULL,
            '614.5123 Penyebab, Penyebaran, dan Pencegahan Difteri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.512' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit difteri; kelaskan di 616.9313."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.5123 Penyebab, Penyebaran, dan Pencegahan Difteri"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit difteri; kelaskan di 616.9313.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5128',
            'Penyebab, Penyebaran, dan Pencegahan Tetanus',
            NULL,
            '614.5128 Penyebab, Penyebaran, dan Pencegahan Tetanus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.512' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit tetanus; kelaskan di 616.9318."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":34,"raw_title":"614.5128 Penyebab, Penyebaran, dan Pencegahan Tetanus"}]'::jsonb,
            34,
            'Jangan digunakan untuk penyakit tetanus; kelaskan di 616.9318.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5262',
            'Penyebab, Penyebaran, dan Pencegahan Demam Tifus',
            NULL,
            '614.5262 Penyebab, Penyebaran, dan Pencegahan Demam Tifus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit tifus; kelaskan di 616.9222."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":35,"raw_title":"614.5262 Penyebab, Penyebaran, dan Pencegahan Demam Tifus"}]'::jsonb,
            35,
            'Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205.
Jangan digunakan untuk penyakit tifus; kelaskan di 616.9222.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5472',
            'Penyebab, Penyebaran, dan Pencegahan Sifilis',
            NULL,
            '614.5472 Penyebab, Penyebaran, dan Pencegahan Sifilis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.547' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit sifilis; kelaskan di 616.9513."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.5472 Penyebab, Penyebaran, dan Pencegahan Sifilis"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit sifilis; kelaskan di 616.9513.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5478',
            'Penyebab, Penyebaran, dan Pencegahan Kencing Nanah',
            NULL,
            '614.5478 Penyebab, Penyebaran, dan Pencegahan Kencing Nanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.547' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit kencing nanah; kelaskan di 616.9515."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":36,"raw_title":"614.5478 Penyebab, Penyebaran, dan Pencegahan Kencing Nanah"}]'::jsonb,
            36,
            'Jangan digunakan untuk penyakit kencing nanah; kelaskan di 616.9515.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5812',
            'Penyebab, Penyebaran, dan Pencegahan Virus Herpes',
            NULL,
            '614.5812 Penyebab, Penyebaran, dan Pencegahan Virus Herpes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit menular karena virus herpes; kelaskan di 616.9112."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.5812 Penyebab, Penyebaran, dan Pencegahan Virus Herpes"}]'::jsonb,
            37,
            'Jangan digunakan untuk penyakit menular karena virus herpes; kelaskan di 616.9112.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5993'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5993',
            'Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Sistem Imun',
            NULL,
            '614.5993 Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Sistem Imun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyebab, penyebaran, dan pencegahan penyakit karena alergi;penyebab, penyebaran, dan pencegahan penyakit karena kegagalan"},{"type":"note","text":"imunitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.5993 Penyebab, Penyebaran, dan Pencegahan Penyakit yang Disebabkan oleh Sistem Imun"}]'::jsonb,
            38,
            'Penyebab, penyebaran, dan pencegahan penyakit karena alergi;penyebab, penyebaran, dan pencegahan penyakit karena kegagalan
imunitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.5999'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.5999',
            'Penyebab, Penyebaran, dan Pencegahan Kanker; Penyebab, Penyebaran, dan Pencegahan Tumor',
            NULL,
            '614.5999 Penyebab, Penyebaran, dan Pencegahan Kanker; Penyebab, Penyebaran, dan Pencegahan Tumor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.59' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit kanker; kelaskan di 616.994."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.5999 Penyebab, Penyebaran, dan Pencegahan Kanker; Penyebab, Penyebaran, dan Pencegahan Tumor"}]'::jsonb,
            38,
            'Jangan digunakan untuk penyakit kanker; kelaskan di 616.994.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.42598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.42598',
            'Penyebab dan Timbulnya Wabah Penyakit di Indonesia, Penyakit di Indonesia, Survei Kesehatan di Indonesia,',
            NULL,
            '614.42598 Penyebab dan Timbulnya Wabah Penyakit di Indonesia, Penyakit di Indonesia, Survei Kesehatan di Indonesia,',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.42' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Geografi Medis di Indonesia"},{"type":"note","text":"Tambahkan pada nomor dasar 614.42 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: penyebab dan timbulnya wabah penyakit di kota Solo 614.425982691, survei kesehatan di di kota Solo 614.425982691,"},{"type":"note","text":"geografi medis kota Denpasar 614.425986221."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":32,"raw_title":"614.42598 Penyebab dan Timbulnya Wabah Penyakit di Indonesia, Penyakit di Indonesia, Survei Kesehatan di Indonesia,"}]'::jsonb,
            32,
            'Geografi Medis di Indonesia
Tambahkan pada nomor dasar 614.42 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: penyebab dan timbulnya wabah penyakit di kota Solo 614.425982691, survei kesehatan di di kota Solo 614.425982691,
geografi medis kota Denpasar 614.425986221.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.49598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.49598',
            'Sejarah Epidemi di Indonesia, Sejarah Pandemi di Indonesia',
            NULL,
            '614.49598 Sejarah Epidemi di Indonesia, Sejarah Pandemi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.49' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Tambahkan pada nomor dasar 614.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sejarah epidemi di Provinsi Papua 614.4959881, sejarah pandemi di Provinsi Papua 614.4959881."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":33,"raw_title":"614.49598 Sejarah Epidemi di Indonesia, Sejarah Pandemi di Indonesia"}]'::jsonb,
            33,
            'Tambahkan pada nomor dasar 614.49 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sejarah epidemi di Provinsi Papua 614.4959881, sejarah pandemi di Provinsi Papua 614.4959881.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.58852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.58852',
            'Penyebab, Penyebaran, dan Pencegahan Virus Dengue; Penyebab, Penyebaran, dan Pencegahan Demam Berdarah',
            NULL,
            '614.58852 Penyebab, Penyebaran, dan Pencegahan Virus Dengue; Penyebab, Penyebaran, dan Pencegahan Demam Berdarah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.58' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"note","text":"Penyebab, penyebaran, dan pencegahan virus zika; penyebab, penyebaran, dan pencegahan chikungunya masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit demam berdarah dengue, penyakit zika, penyakit chikungunya; kelaskan di 616.91852."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":37,"raw_title":"614.58852 Penyebab, Penyebaran, dan Pencegahan Virus Dengue; Penyebab, Penyebaran, dan Pencegahan Demam Berdarah"}]'::jsonb,
            37,
            'Penyebab, penyebaran, dan pencegahan virus zika; penyebab, penyebaran, dan pencegahan chikungunya masuk ke kelas ini.
Jangan digunakan untuk demam pada umumnya; kelaskan di 616.205.
Jangan digunakan untuk penyakit demam berdarah dengue, penyakit zika, penyakit chikungunya; kelaskan di 616.91852.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '614.599392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '614.599392',
            'Penyebab, Penyebaran, dan Pencegahan AIDS; Penyebab, Penyebaran, dan Pencegahan Virus HIV',
            NULL,
            '614.599392 Penyebab, Penyebaran, dan Pencegahan AIDS; Penyebab, Penyebaran, dan Pencegahan Virus HIV',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '614.5993' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Kedokteran dan Kesehatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk penyakit AIDS; kelaskan di 616.9792."}]'::jsonb,
            '[{"file":"Kelas 610-619.pdf","page":38,"raw_title":"614.599392 Penyebab, Penyebaran, dan Pencegahan AIDS; Penyebab, Penyebaran, dan Pencegahan Virus HIV"}]'::jsonb,
            38,
            'Jangan digunakan untuk penyakit AIDS; kelaskan di 616.9792.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 613–614 (Kesehatan Pribadi, Higiene & Kesehatan Masyarakat) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
