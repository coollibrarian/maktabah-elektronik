-- ====================================================================
-- Maktabah Elektronik — DDC 710–719 (Arsitektur Perkotaan & Lanskap) (Bagian 02 dari 13)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '710'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '710',
            'Arsitektur Perkotaan, Seni Perkotaan',
            NULL,
            '710 Arsitektur Perkotaan, Seni Perkotaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Desain lingkungan fisik tempat yang menyenangkan untuk masyarakat umum masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang arsitektur; kelaskan di 720."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"710 Arsitektur Perkotaan, Seni Perkotaan"}]'::jsonb,
            1,
            'Desain lingkungan fisik tempat yang menyenangkan untuk masyarakat umum masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang arsitektur; kelaskan di 720.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '710.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '710.92',
            'Ahli Arsitektur Perkotaan dan Pertamanan',
            NULL,
            '710.92 Ahli Arsitektur Perkotaan dan Pertamanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Nomor opsional: 927.1 biografi ahli arsitektur perkotaan dan pertamanan."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"710.92 Ahli Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            1,
            'Nomor opsional: 927.1 biografi ahli arsitektur perkotaan dan pertamanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711',
            'Perencanaan Wilayah Perkotaan, Planologi',
            NULL,
            '711 Perencanaan Wilayah Perkotaan, Planologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Planologi: ilmu yang mempelajari sebuah wilayah atau kota beserta unsur yang ada di dalamnya."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711 Perencanaan Wilayah Perkotaan, Planologi"}]'::jsonb,
            1,
            'Planologi: ilmu yang mempelajari sebuah wilayah atau kota beserta unsur yang ada di dalamnya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '712',
            'Arsitektur Pertamanan, Desain Pertamanan',
            NULL,
            '712 Arsitektur Pertamanan, Desain Pertamanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Arsitektur lanskap, desain lanskap, arsitektur taman, desain taman masuk ke kelas ini."},{"type":"note","text":"Begitu juga seni pertamanan, seni taman."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang arsitektur; kelaskan di 720."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"712 Arsitektur Pertamanan, Desain Pertamanan"}]'::jsonb,
            3,
            'Arsitektur lanskap, desain lanskap, arsitektur taman, desain taman masuk ke kelas ini.
Begitu juga seni pertamanan, seni taman.
Jangan digunakan untuk karya komprehensif tentang arsitektur; kelaskan di 720.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '713',
            'Desain Pertamanan untuk Jalur Hijau',
            NULL,
            '713 Desain Pertamanan untuk Jalur Hijau',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan jalur hijau di tepi jalan raya masuk ke kelas ini."},{"type":"note","text":"Desain Pertamanan Berdasarkan Bahan Khusus"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"713 Desain Pertamanan untuk Jalur Hijau"}]'::jsonb,
            3,
            'Perencanaan jalur hijau di tepi jalan raya masuk ke kelas ini.
Desain Pertamanan Berdasarkan Bahan Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '714'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '714',
            'Desain Pertamanan dengan Fitur dari Air',
            NULL,
            '714 Desain Pertamanan dengan Fitur dari Air',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan air terjun, perencanaan air mancur, perencanaan kolam buatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"714 Desain Pertamanan dengan Fitur dari Air"}]'::jsonb,
            4,
            'Perencanaan air terjun, perencanaan air mancur, perencanaan kolam buatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '715'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '715',
            'Teknik Pengaturan Pohon pada Desain Pertamanan',
            NULL,
            '715 Teknik Pengaturan Pohon pada Desain Pertamanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"715 Teknik Pengaturan Pohon pada Desain Pertamanan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '716'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '716',
            'Desain Pertamanan dengan Fitur Bunga-bungaan',
            NULL,
            '716 Desain Pertamanan dengan Fitur Bunga-bungaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan taman bunga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"716 Desain Pertamanan dengan Fitur Bunga-bungaan"}]'::jsonb,
            4,
            'Perencanaan taman bunga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '717'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '717',
            'Bangunan yang Berhubungan dengan Desain Pertamanan',
            NULL,
            '717 Bangunan yang Berhubungan dengan Desain Pertamanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Selasar, teras, gerbang, pagar, pintu masuk taman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"717 Bangunan yang Berhubungan dengan Desain Pertamanan"}]'::jsonb,
            4,
            'Selasar, teras, gerbang, pagar, pintu masuk taman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '718'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '718',
            'Desain Pertamanan untuk Area Perkuburan',
            NULL,
            '718 Desain Pertamanan untuk Area Perkuburan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan area makam, perencanaan tempat pemakaman umum/TPU masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"718 Desain Pertamanan untuk Area Perkuburan"}]'::jsonb,
            4,
            'Perencanaan area makam, perencanaan tempat pemakaman umum/TPU masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '719'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '719',
            'Lanskap Pertamanan Alam',
            NULL,
            '719 Lanskap Pertamanan Alam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '710' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"719 Lanskap Pertamanan Alam"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.1',
            'Prosedur dan Aspek Sosial Arsitektur Perkotaan',
            NULL,
            '711.1 Prosedur dan Aspek Sosial Arsitektur Perkotaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Aspek sosial ekonomi dari arsitektur perkotaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711.1 Prosedur dan Aspek Sosial Arsitektur Perkotaan"}]'::jsonb,
            1,
            'Aspek sosial ekonomi dari arsitektur perkotaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.2',
            'Perencanaan Perkotaan Internasional dan Nasional',
            NULL,
            '711.2 Perencanaan Perkotaan Internasional dan Nasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711.2 Perencanaan Perkotaan Internasional dan Nasional"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.3',
            'Perencanaan Perkotaan Provinsi dan Negara Bagian',
            NULL,
            '711.3 Perencanaan Perkotaan Provinsi dan Negara Bagian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711.3 Perencanaan Perkotaan Provinsi dan Negara Bagian"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.4',
            'Perencanaan Komunitas Lokal, Perencanaan Tata Kota',
            NULL,
            '711.4 Perencanaan Komunitas Lokal, Perencanaan Tata Kota',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Pembaharuan dan penataan kembali kota masuk ke kelas ini."},{"type":"note","text":"Begitu juga pengelolaan kota."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711.4 Perencanaan Komunitas Lokal, Perencanaan Tata Kota"}]'::jsonb,
            1,
            'Pembaharuan dan penataan kembali kota masuk ke kelas ini.
Begitu juga pengelolaan kota.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.5',
            'Perencanaan untuk Jenis Area Tertentu',
            NULL,
            '711.5 Perencanaan untuk Jenis Area Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.5 Perencanaan untuk Jenis Area Tertentu"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.6',
            'Dasar-dasar Struktural Perencanaan Perkotaan',
            NULL,
            '711.6 Dasar-dasar Struktural Perencanaan Perkotaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"711.6 Dasar-dasar Struktural Perencanaan Perkotaan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.7',
            'Perencanaan untuk Fasilitas Transportasi',
            NULL,
            '711.7 Perencanaan untuk Fasilitas Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan untuk jalur sepeda, untuk jalur pejalan kaki, untuk jalur kendaraan dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"711.7 Perencanaan untuk Fasilitas Transportasi"}]'::jsonb,
            3,
            'Perencanaan untuk jalur sepeda, untuk jalur pejalan kaki, untuk jalur kendaraan dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.8',
            'Perencanaan untuk Fasilitas Umum Lainnya',
            NULL,
            '711.8 Perencanaan untuk Fasilitas Umum Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Arsitektur Pertamanan, Desain Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"711.8 Perencanaan untuk Fasilitas Umum Lainnya"}]'::jsonb,
            3,
            'Arsitektur Pertamanan, Desain Pertamanan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.028',
            'Teknik Seni Perkotaan',
            NULL,
            '711.028 Teknik Seni Perkotaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":1,"raw_title":"711.028 Teknik Seni Perkotaan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.4093 - 711.4099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.4093 - 711.4099',
            'Perencanaan Tata Kota di Lokasi Tertentu',
            NULL,
            '711.4093 - 711.4099 Perencanaan Tata Kota di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Tambahkan pada nomor dasar 711.409 notasi 3 - 9 dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia."},{"type":"example","text":"Contoh: perencanaan tata kota di Indonesia 711.409598, perencanaan tata kota di Jakarta 711.40959822, perencanaan tata kota di"},{"type":"note","text":"Tokyo 711.40952135."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.4093 - 711.4099 Perencanaan Tata Kota di Lokasi Tertentu"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 711.409 notasi 3 - 9 dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia.
Contoh: perencanaan tata kota di Indonesia 711.409598, perencanaan tata kota di Jakarta 711.40959822, perencanaan tata kota di
Tokyo 711.40952135.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '712.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '712.5',
            'Desain Pertamanan untuk Fasilitas Umum',
            NULL,
            '712.5 Desain Pertamanan untuk Fasilitas Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '712' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan untuk taman kota, untuk taman hiburan, untuk kebun binatang, untuk kebun raya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"712.5 Desain Pertamanan untuk Fasilitas Umum"}]'::jsonb,
            3,
            'Perencanaan untuk taman kota, untuk taman hiburan, untuk kebun binatang, untuk kebun raya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '712.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '712.6',
            'Desain Pertamanan untuk Pribadi',
            NULL,
            '712.6 Desain Pertamanan untuk Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '712' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan taman untuk rumah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"712.6 Desain Pertamanan untuk Pribadi"}]'::jsonb,
            3,
            'Perencanaan taman untuk rumah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '712.028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '712.028',
            'Teknik Desain Pertamanan',
            NULL,
            '712.028 Teknik Desain Pertamanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '712' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"635.9 untuk ilmu penataan bunga dan tanaman hias masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":3,"raw_title":"712.028 Teknik Desain Pertamanan"}]'::jsonb,
            3,
            '635.9 untuk ilmu penataan bunga dan tanaman hias masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '715.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '715.1',
            'Seni Topiari',
            NULL,
            '715.1 Seni Topiari',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '715' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Topiari: seni memotong semak dan tanaman pagar menjadi bentuk-bentuk hiasan."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"715.1 Seni Topiari"}]'::jsonb,
            4,
            'Topiari: seni memotong semak dan tanaman pagar menjadi bentuk-bentuk hiasan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '718.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '718.8',
            'Desain Pertamanan untuk Taman Makam Pahlawan',
            NULL,
            '718.8 Desain Pertamanan untuk Taman Makam Pahlawan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '718' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan area makam pahlawan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"718.8 Desain Pertamanan untuk Taman Makam Pahlawan"}]'::jsonb,
            4,
            'Perencanaan area makam pahlawan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '719.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '719.3',
            'Kawasan yang Dilindungi',
            NULL,
            '719.3 Kawasan yang Dilindungi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '719' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Suaka alam, cagar alam, taman nasional, hutan lindung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"719.3 Kawasan yang Dilindungi"}]'::jsonb,
            4,
            'Suaka alam, cagar alam, taman nasional, hutan lindung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.41',
            'Perencanaan Kota Berdasarkan Pola Jalan',
            NULL,
            '711.41 Perencanaan Kota Berdasarkan Pola Jalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.41 Perencanaan Kota Berdasarkan Pola Jalan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.42',
            'Perencanaan Kota Berdasarkan Lingkungan, Topografi, dan Iklim',
            NULL,
            '711.42 Perencanaan Kota Berdasarkan Lingkungan, Topografi, dan Iklim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.42 Perencanaan Kota Berdasarkan Lingkungan, Topografi, dan Iklim"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.43',
            'Perencanaan Kota Berdasarkan Ukuran',
            NULL,
            '711.43 Perencanaan Kota Berdasarkan Ukuran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan untuk desa, kota kecil, kota besar, metropolitan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.43 Perencanaan Kota Berdasarkan Ukuran"}]'::jsonb,
            2,
            'Perencanaan untuk desa, kota kecil, kota besar, metropolitan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.55',
            'Perencanaan Kota dengan Fungsi Tertentu',
            NULL,
            '711.55 Perencanaan Kota dengan Fungsi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan untuk alun-alun dan pusat kota, untuk area gedung pemerintahan, untuk area pusat perbelanjaan dan perdagangan,"},{"type":"note","text":"untuk area pusat industri, untuk area parkir, untuk area pertanian dan perkebunan, untuk pusat kesehatan, untuk area rumah tahanan,"},{"type":"note","text":"untuk area hotel dan restoran, untuk area rekreasi, untuk area bermain, taman bermain, dan taman hiburan rakyat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.55 Perencanaan Kota dengan Fungsi Tertentu"}]'::jsonb,
            2,
            'Perencanaan untuk alun-alun dan pusat kota, untuk area gedung pemerintahan, untuk area pusat perbelanjaan dan perdagangan,
untuk area pusat industri, untuk area parkir, untuk area pertanian dan perkebunan, untuk pusat kesehatan, untuk area rumah tahanan,
untuk area hotel dan restoran, untuk area rekreasi, untuk area bermain, taman bermain, dan taman hiburan rakyat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.56',
            'Perencanaan Pusat Keagamaan',
            NULL,
            '711.56 Perencanaan Pusat Keagamaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.56 Perencanaan Pusat Keagamaan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.57',
            'Perencanaan Area Kebudayaan dan Pendidikan',
            NULL,
            '711.57 Perencanaan Area Kebudayaan dan Pendidikan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.57 Perencanaan Area Kebudayaan dan Pendidikan"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '711.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '711.58',
            'Perencanaan Area Perumahan',
            NULL,
            '711.58 Perencanaan Area Perumahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '711.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"},{"type":"note","text":"Perencanaan wilayah pemukiman penduduk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":2,"raw_title":"711.58 Perencanaan Area Perumahan"}]'::jsonb,
            2,
            'Perencanaan wilayah pemukiman penduduk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '719.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '719.36',
            'Lanskap Suaka Margasatwa',
            NULL,
            '719.36 Lanskap Suaka Margasatwa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '719.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Arsitektur Perkotaan dan Pertamanan"}]'::jsonb,
            '[{"file":"Kelas 710-719.pdf","page":4,"raw_title":"719.36 Lanskap Suaka Margasatwa"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 710–719 (Arsitektur Perkotaan & Lanskap) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
