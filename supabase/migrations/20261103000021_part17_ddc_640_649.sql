-- ====================================================================
-- Maktabah Elektronik — DDC 640–649 (Manajemen Rumah Tangga, Makanan & Keluarga) (Bagian 17 dari 24)
-- Total Entri: 161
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640',
            'Manajemen Rumah Tangga dan Manajemen Keluarga',
            NULL,
            '640 Manajemen Rumah Tangga dan Manajemen Keluarga',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Manajemen kehidupan pribadi masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang manajemen perekonomian keluarga dan pengaturan keuangan keluarga masuk ke kelas ini."},{"type":"note","text":"Begitu juga kesejahteraan keluarga, kesejahteraan rumah tangga."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen rumah sakit; kelaskan di 362.1068."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen apartemen; kelaskan di 647.92."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen hotel; kelaskan di 647.94068."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen restoran; kelaskan di 647.95."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen umum; kelaskan di 658."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640 Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            1,
            'Manajemen kehidupan pribadi masuk ke kelas ini.
Karya komprehensif tentang manajemen perekonomian keluarga dan pengaturan keuangan keluarga masuk ke kelas ini.
Begitu juga kesejahteraan keluarga, kesejahteraan rumah tangga.
Jangan digunakan untuk manajemen rumah sakit; kelaskan di 362.1068.
Jangan digunakan untuk manajemen apartemen; kelaskan di 647.92.
Jangan digunakan untuk manajemen hotel; kelaskan di 647.94068.
Jangan digunakan untuk manajemen restoran; kelaskan di 647.95.
Jangan digunakan untuk manajemen umum; kelaskan di 658.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.1',
            'Mesin Jahit dan Perlengkapan Menjahit',
            NULL,
            '646.1 Mesin Jahit dan Perlengkapan Menjahit',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya interdisipliner tentang perlengkapan dan bahan-bahan untuk menjahit masuk ke kelas ini."},{"type":"note","text":"Begitu juga benang jahit, kain, bahan dari kulit, bahan dari bulu, jarum jahit, gunting jahit, barang kelontong."},{"type":"note","text":"Begitu juga kapstok/gantungan baju, manekin, peniti, kancing."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.1 Mesin Jahit dan Perlengkapan Menjahit"}]'::jsonb,
            15,
            'Karya interdisipliner tentang perlengkapan dan bahan-bahan untuk menjahit masuk ke kelas ini.
Begitu juga benang jahit, kain, bahan dari kulit, bahan dari bulu, jarum jahit, gunting jahit, barang kelontong.
Begitu juga kapstok/gantungan baju, manekin, peniti, kancing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.2',
            'Menjahit dan Pekerjaan yang Berkaitan',
            NULL,
            '646.2 Menjahit dan Pekerjaan yang Berkaitan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Obras, menambal, tambalan, menisik, menjahit dengan mesin masuk ke kelas ini."},{"type":"note","text":"Begitu juga petunjuk menjahit, pedoman menjahit."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.2 Menjahit dan Pekerjaan yang Berkaitan"}]'::jsonb,
            15,
            'Obras, menambal, tambalan, menisik, menjahit dengan mesin masuk ke kelas ini.
Begitu juga petunjuk menjahit, pedoman menjahit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.3',
            'Berpakaian dan Memakai Aksesoris Pakaian',
            NULL,
            '646.3 Berpakaian dan Memakai Aksesoris Pakaian',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pakaian untuk pria, pakaian untuk wanita, pakaian untuk bayi, pakaian untuk anak dan remaja, pakaian untuk orang sakit, pakaian"},{"type":"note","text":"untuk orang cacat masuk ke kelas ini."},{"type":"note","text":"Begitu juga busana muslim/busana muslimah."},{"type":"exclusion_note","text":"Jangan digunakan untuk pembuatan pakaian; kelaskan di 646.4."},{"type":"exclusion_note","text":"Jangan digunakan untuk pembuatan kopiah, jilbab, kerudung; kelaskan di 646.5."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.3 Berpakaian dan Memakai Aksesoris Pakaian"}]'::jsonb,
            15,
            'Pakaian untuk pria, pakaian untuk wanita, pakaian untuk bayi, pakaian untuk anak dan remaja, pakaian untuk orang sakit, pakaian
untuk orang cacat masuk ke kelas ini.
Begitu juga busana muslim/busana muslimah.
Jangan digunakan untuk pembuatan pakaian; kelaskan di 646.4.
Jangan digunakan untuk pembuatan kopiah, jilbab, kerudung; kelaskan di 646.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.4',
            'Konstruksi Pakaian, Tata Busana, Mode Busana',
            NULL,
            '646.4 Konstruksi Pakaian, Tata Busana, Mode Busana',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pembuatan pakaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.4 Konstruksi Pakaian, Tata Busana, Mode Busana"}]'::jsonb,
            15,
            'Pembuatan pakaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.5',
            'Konstruksi Penutup Kepala',
            NULL,
            '646.5 Konstruksi Penutup Kepala',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pembuatan topi, helm, masker, topeng, kopiah, blankon, kerpus, kopiah, songkok, jilbab, kerudung masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk busana muslim/busana muslimah; kelaskan di 646.3."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.5 Konstruksi Penutup Kepala"}]'::jsonb,
            16,
            'Pembuatan topi, helm, masker, topeng, kopiah, blankon, kerpus, kopiah, songkok, jilbab, kerudung masuk ke kelas ini.
Jangan digunakan untuk busana muslim/busana muslimah; kelaskan di 646.3.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.6',
            'Pemeliharaan Pakaian',
            NULL,
            '646.6 Pemeliharaan Pakaian',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Mencuci pakaian, mencelup pakaian, menyimpan pakaian, mengepak pakaian masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pencucian pakaian ditinjau dari segi pekerjaan rumah tangga; kelaskan di 648.1."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.6 Pemeliharaan Pakaian"}]'::jsonb,
            16,
            'Mencuci pakaian, mencelup pakaian, menyimpan pakaian, mengepak pakaian masuk ke kelas ini.
Jangan digunakan untuk pencucian pakaian ditinjau dari segi pekerjaan rumah tangga; kelaskan di 648.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.7',
            'Manajemen Keperluan Pribadi, Tata Rias, Ketrampilan Hidup, Gaya Hidup, Manajemen Kecakapan Hidup',
            NULL,
            '646.7 Manajemen Keperluan Pribadi, Tata Rias, Ketrampilan Hidup, Gaya Hidup, Manajemen Kecakapan Hidup',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Manajemen life skill/kecakapan hidup masuk ke kelas ini."},{"type":"note","text":"Begitu juga merias diri, mendandani diri, berdandan, berhias, bersolek, perawatan tubuh, perawatan kecantikan, tata rias untuk pria,"},{"type":"note","text":"tata rias untuk wanita, tata rias untuk anak-anak."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.7 Manajemen Keperluan Pribadi, Tata Rias, Ketrampilan Hidup, Gaya Hidup, Manajemen Kecakapan Hidup"}]'::jsonb,
            16,
            'Manajemen life skill/kecakapan hidup masuk ke kelas ini.
Begitu juga merias diri, mendandani diri, berdandan, berhias, bersolek, perawatan tubuh, perawatan kecantikan, tata rias untuk pria,
tata rias untuk wanita, tata rias untuk anak-anak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.1',
            'Mengasuh Anak',
            NULL,
            '649.1 Mengasuh Anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pelatihan pengasuhan anak masuk ke kelas ini."},{"type":"note","text":"Begitu juga parenting skill."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.1 Mengasuh Anak"}]'::jsonb,
            19,
            'Pelatihan pengasuhan anak masuk ke kelas ini.
Begitu juga parenting skill.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.3',
            'Memberi Makan Anak',
            NULL,
            '649.3 Memberi Makan Anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memberi makan dengan cara menyusui masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.3 Memberi Makan Anak"}]'::jsonb,
            19,
            'Memberi makan dengan cara menyusui masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.4',
            'Memberi Pakaian dan Kesehatan Anak',
            NULL,
            '649.4 Memberi Pakaian dan Kesehatan Anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.4 Memberi Pakaian dan Kesehatan Anak"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.5',
            'Aktivitas untuk Anak',
            NULL,
            '649.5 Aktivitas untuk Anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Olahraga untuk anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.5 Aktivitas untuk Anak"}]'::jsonb,
            19,
            'Olahraga untuk anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.6',
            'Pelatihan untuk Anak-anak',
            NULL,
            '649.6 Pelatihan untuk Anak-anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Latihan menggunakan toilet, latihan disiplin untuk anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.6 Pelatihan untuk Anak-anak"}]'::jsonb,
            19,
            'Latihan menggunakan toilet, latihan disiplin untuk anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.7',
            'Pelatihan Pembentukan Moral dan Karakter untuk Anak-anak',
            NULL,
            '649.7 Pelatihan Pembentukan Moral dan Karakter untuk Anak-anak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":20,"raw_title":"649.7 Pelatihan Pembentukan Moral dan Karakter untuk Anak-anak"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.8',
            'Perawatan Orang Sakit dan Orang Lemah di Rumah',
            NULL,
            '649.8 Perawatan Orang Sakit dan Orang Lemah di Rumah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Perawatan di rumah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":20,"raw_title":"649.8 Perawatan Orang Sakit dan Orang Lemah di Rumah"}]'::jsonb,
            20,
            'Perawatan di rumah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.1 - 640.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.1 - 640.9',
            'Subdivisi Standar dari Manajemen Rumah Tangga',
            NULL,
            '640.1 - 640.9 Subdivisi Standar dari Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640.1 - 640.9 Subdivisi Standar dari Manajemen Rumah Tangga"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.3',
            'Kamus Manajemen Rumah Tangga, Ensiklopedia Manajemen Rumah Tangga, Konkordans Manajemen Rumah Tangga',
            NULL,
            '640.3 Kamus Manajemen Rumah Tangga, Ensiklopedia Manajemen Rumah Tangga, Konkordans Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640.3 Kamus Manajemen Rumah Tangga, Ensiklopedia Manajemen Rumah Tangga, Konkordans Manajemen Rumah Tangga"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.4',
            'Aspek-aspek Khusus dalam Manajemen Rumah Tangga',
            NULL,
            '640.4 Aspek-aspek Khusus dalam Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640.4 Aspek-aspek Khusus dalam Manajemen Rumah Tangga"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.5',
            'Terbitan Berseri Manajemen Rumah Tangga, Terbitan Berkala Manajemen Rumah Tangga',
            NULL,
            '640.5 Terbitan Berseri Manajemen Rumah Tangga, Terbitan Berkala Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Majalah manajemen rumah tangga, jurnal manajemen rumah tangga, buletin manajemen rumah tangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.5 Terbitan Berseri Manajemen Rumah Tangga, Terbitan Berkala Manajemen Rumah Tangga"}]'::jsonb,
            2,
            'Majalah manajemen rumah tangga, jurnal manajemen rumah tangga, buletin manajemen rumah tangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.7',
            'Pendidikan Manajemen Rumah Tangga, Pelatihan Manajemen Rumah Tangga',
            NULL,
            '640.7 Pendidikan Manajemen Rumah Tangga, Pelatihan Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Penyuluhan rumah tangga, penyuluhan keluarga, pendidikan keluarga masuk ke kelas ini."},{"type":"note","text":"Begitu juga Pembinaan Kesejahteraan Keluarga/PKK."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.7 Pendidikan Manajemen Rumah Tangga, Pelatihan Manajemen Rumah Tangga"}]'::jsonb,
            2,
            'Penyuluhan rumah tangga, penyuluhan keluarga, pendidikan keluarga masuk ke kelas ini.
Begitu juga Pembinaan Kesejahteraan Keluarga/PKK.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.9',
            'Sejarah Manajemen Rumah Tangga, Lokasi Geografis Tertentu Manajemen Rumah Tangga',
            NULL,
            '640.9 Sejarah Manajemen Rumah Tangga, Lokasi Geografis Tertentu Manajemen Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: manajemen rumah tangga di Indonesia 640.9598, sejarah manajemen rumah tangga di Indonesia 640.9598."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.9 Sejarah Manajemen Rumah Tangga, Lokasi Geografis Tertentu Manajemen Rumah Tangga"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: manajemen rumah tangga di Indonesia 640.9598, sejarah manajemen rumah tangga di Indonesia 640.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641',
            'Makanan dan Minuman',
            NULL,
            '641 Makanan dan Minuman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang makanan dan minuman masuk ke kelas ini."},{"type":"note","text":"Begitu juga kuliner."},{"type":"exclusion_note","text":"Jangan digunakan untuk minuman saja; kelaskan di 641.2."},{"type":"exclusion_note","text":"Jangan digunakan untuk makanan saja; kelaskan di 641.3."},{"type":"exclusion_note","text":"Jangan digunakan untuk teknologi industri makanan dan minuman komersial; kelaskan di 664."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"641 Makanan dan Minuman"}]'::jsonb,
            2,
            'Karya komprehensif tentang makanan dan minuman masuk ke kelas ini.
Begitu juga kuliner.
Jangan digunakan untuk minuman saja; kelaskan di 641.2.
Jangan digunakan untuk makanan saja; kelaskan di 641.3.
Jangan digunakan untuk teknologi industri makanan dan minuman komersial; kelaskan di 664.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642',
            'Penghidangan Makanan dan Layanan Meja Makan',
            NULL,
            '642 Penghidangan Makanan dan Layanan Meja Makan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang layanan meja makan masuk ke kelas ini."},{"type":"note","text":"Menu makanan, menu masakan masuk ke kelas ini."},{"type":"note","text":"Begitu juga buku menu."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"642 Penghidangan Makanan dan Layanan Meja Makan"}]'::jsonb,
            11,
            'Karya komprehensif tentang layanan meja makan masuk ke kelas ini.
Menu makanan, menu masakan masuk ke kelas ini.
Begitu juga buku menu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643',
            'Rumah dan Peralatan Rumah Tangga',
            NULL,
            '643 Rumah dan Peralatan Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya tentang penghuni rumah baik rumah pribadi maupun rumah sewa yang meliputi semua aktivitas di rumah tangga."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643 Rumah dan Peralatan Rumah Tangga"}]'::jsonb,
            12,
            'Karya tentang penghuni rumah baik rumah pribadi maupun rumah sewa yang meliputi semua aktivitas di rumah tangga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '644',
            'Keperluan Rumah Tangga',
            NULL,
            '644 Keperluan Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Konservasi energi untuk rumah tangga masuk ke kelas ini."},{"type":"note","text":"Begitu juga penghematan energi rumah tangga."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"644 Keperluan Rumah Tangga"}]'::jsonb,
            13,
            'Konservasi energi untuk rumah tangga masuk ke kelas ini.
Begitu juga penghematan energi rumah tangga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645',
            'Perabotan Rumah Tangga',
            NULL,
            '645 Perabotan Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645 Perabotan Rumah Tangga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.11',
            'Menjahit Songket',
            NULL,
            '646.11 Menjahit Songket',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang menyongket masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.11 Menjahit Songket"}]'::jsonb,
            15,
            'Karya komprehensif tentang menyongket masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.43',
            'Konstruksi Garmen Tertentu, Konstruksi Pakaian Tertentu',
            NULL,
            '646.43 Konstruksi Garmen Tertentu, Konstruksi Pakaian Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Gaun, baju, celana, rok, daster, blus, kaus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.43 Konstruksi Garmen Tertentu, Konstruksi Pakaian Tertentu"}]'::jsonb,
            16,
            'Gaun, baju, celana, rok, daster, blus, kaus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.45',
            'Konstruksi Pakaian Luar Ruangan',
            NULL,
            '646.45 Konstruksi Pakaian Luar Ruangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Mantel, sweater, jaket, jas hujan, raincoat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.45 Konstruksi Pakaian Luar Ruangan"}]'::jsonb,
            16,
            'Mantel, sweater, jaket, jas hujan, raincoat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.47',
            'Konstruksi Pakaian untuk Keperluan Khusus',
            NULL,
            '646.47 Konstruksi Pakaian untuk Keperluan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pakaian kerja, pakaian dalam, pakaian untuk ibu hamil, pakaian olahraga, pakaian pernikahan, baju pengantin, baju tidur/piyama,"},{"type":"note","text":"kostum pesta, kostum perayaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.47 Konstruksi Pakaian untuk Keperluan Khusus"}]'::jsonb,
            16,
            'Pakaian kerja, pakaian dalam, pakaian untuk ibu hamil, pakaian olahraga, pakaian pernikahan, baju pengantin, baju tidur/piyama,
kostum pesta, kostum perayaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.48',
            'Aksesoris',
            NULL,
            '646.48 Aksesoris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.48 Aksesoris"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.72',
            'Kosmetik, Kosmetika, Kosmetologi',
            NULL,
            '646.72 Kosmetik, Kosmetika, Kosmetologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Kosmetologi: ilmu yang mempelajari kosmetika dan tata rias."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.72 Kosmetik, Kosmetika, Kosmetologi"}]'::jsonb,
            17,
            'Kosmetologi: ilmu yang mempelajari kosmetika dan tata rias.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.76',
            'Kemampuan Bersosialisasi',
            NULL,
            '646.76 Kemampuan Bersosialisasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.76 Kemampuan Bersosialisasi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.77',
            'Berkencan dan Memilih Pasangan',
            NULL,
            '646.77 Berkencan dan Memilih Pasangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.77 Berkencan dan Memilih Pasangan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.78',
            'Kehidupan Keluarga',
            NULL,
            '646.78 Kehidupan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Manajemen Pekerjaan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.78 Kehidupan Keluarga"}]'::jsonb,
            17,
            'Manajemen Pekerjaan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.407'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.407',
            'Pola Pakaian, Pola Jahitan',
            NULL,
            '646.407 Pola Pakaian, Pola Jahitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Desain pakaian, desain baju masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.407 Pola Pakaian, Pola Jahitan"}]'::jsonb,
            15,
            'Desain pakaian, desain baju masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.408'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.408',
            'Memantaskan Pakaian',
            NULL,
            '646.408 Memantaskan Pakaian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Mencoba pakaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":16,"raw_title":"646.408 Memantaskan Pakaian"}]'::jsonb,
            16,
            'Mencoba pakaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.40092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.40092',
            'Penjahit, Tukang Jahit, Desainer Pakaian',
            NULL,
            '646.40092 Penjahit, Tukang Jahit, Desainer Pakaian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":15,"raw_title":"646.40092 Penjahit, Tukang Jahit, Desainer Pakaian"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647',
            'Manajemen Pekerjaan Rumah Tangga',
            NULL,
            '647 Manajemen Pekerjaan Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"647 Manajemen Pekerjaan Rumah Tangga"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '648'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '648',
            'Pekerjaan Rumah Tangga, Sanitasi Rumah Tangga',
            NULL,
            '648 Pekerjaan Rumah Tangga, Sanitasi Rumah Tangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"648 Pekerjaan Rumah Tangga, Sanitasi Rumah Tangga"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.55',
            'Bermain dengan Mainan',
            NULL,
            '649.55 Bermain dengan Mainan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '649.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Bermain game masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.55 Bermain dengan Mainan"}]'::jsonb,
            19,
            'Bermain game masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.65',
            'Pendidikan Seks untuk Anak',
            NULL,
            '649.65 Pendidikan Seks untuk Anak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '649.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.65 Pendidikan Seks untuk Anak"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '649.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '649.122',
            'Mengasuh Bayi',
            NULL,
            '649.122 Mengasuh Bayi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '649.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pengasuh bayi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"649.122 Mengasuh Bayi"}]'::jsonb,
            19,
            'Pengasuh bayi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.41',
            'Aneka Ragam Resep yang Berguna',
            NULL,
            '640.41 Aneka Ragam Resep yang Berguna',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"exclusion_note","text":"Jangan digunakan untuk resep masakan; kelaskan di 641.502."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640.41 Aneka Ragam Resep yang Berguna"}]'::jsonb,
            1,
            'Jangan digunakan untuk resep masakan; kelaskan di 641.502.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.43',
            'Manajemen Waktu Rumah Tangga, Pengaturan Waktu dalam Keluarga',
            NULL,
            '640.43 Manajemen Waktu Rumah Tangga, Pengaturan Waktu dalam Keluarga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":1,"raw_title":"640.43 Manajemen Waktu Rumah Tangga, Pengaturan Waktu dalam Keluarga"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.46',
            'Manajemen Pekerja Rumah Tangga, Manajemen Pengurus Rumah Tangga',
            NULL,
            '640.46 Manajemen Pekerja Rumah Tangga, Manajemen Pengurus Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pengaturan pembantu rumah tangga, pengaturan pengurus rumah tangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.46 Manajemen Pekerja Rumah Tangga, Manajemen Pengurus Rumah Tangga"}]'::jsonb,
            2,
            'Pengaturan pembantu rumah tangga, pengaturan pengurus rumah tangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.73',
            'Evaluasi dan Panduan Belanja, Daftar Belanja Rumah Tangga',
            NULL,
            '640.73 Evaluasi dan Panduan Belanja, Daftar Belanja Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pendidikan konsumen untuk kebutuhan pribadi dan kebutuhan rumah tangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.73 Evaluasi dan Panduan Belanja, Daftar Belanja Rumah Tangga"}]'::jsonb,
            2,
            'Pendidikan konsumen untuk kebutuhan pribadi dan kebutuhan rumah tangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '640.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '640.92',
            'Ahli Manajemen Rumah Tangga',
            NULL,
            '640.92 Ahli Manajemen Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '640.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Nomor opsional: 926.4 biografi ahli manajemen rumah tangga."},{"type":"note","text":"Ahli masalah rumah tangga masuk ke kelas ini."},{"type":"note","text":"Makanan dan Minuman"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":2,"raw_title":"640.92 Ahli Manajemen Rumah Tangga"}]'::jsonb,
            2,
            'Nomor opsional: 926.4 biografi ahli manajemen rumah tangga.
Ahli masalah rumah tangga masuk ke kelas ini.
Makanan dan Minuman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.2',
            'Minuman',
            NULL,
            '641.2 Minuman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya interdisipliner tentang minuman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.2 Minuman"}]'::jsonb,
            3,
            'Karya interdisipliner tentang minuman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.3',
            'Makanan',
            NULL,
            '641.3 Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya interdisipliner tentang makanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.3 Makanan"}]'::jsonb,
            3,
            'Karya interdisipliner tentang makanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.4',
            'Pengawetan dan Penyimpanan Makanan',
            NULL,
            '641.4 Pengawetan dan Penyimpanan Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pengalengan, pengeringan, pengasapan, pembekuan dan pendinginan makanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga penggunaan bahan pengawet makanan."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.4 Pengawetan dan Penyimpanan Makanan"}]'::jsonb,
            6,
            'Pengalengan, pengeringan, pengasapan, pembekuan dan pendinginan makanan masuk ke kelas ini.
Begitu juga penggunaan bahan pengawet makanan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.5',
            'Memasak Masakan, Memasak Makanan',
            NULL,
            '641.5 Memasak Masakan, Memasak Makanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Menyiapkan masakan yang dimasak dengan atau tanpa api."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.5 Memasak Masakan, Memasak Makanan"}]'::jsonb,
            6,
            'Menyiapkan masakan yang dimasak dengan atau tanpa api.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.6',
            'Memasak dengan Bahan-bahan Khusus',
            NULL,
            '641.6 Memasak dengan Bahan-bahan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak dengan bahan non alkohol, memasak dengan bahan beralkohol, memasak dengan cuka, memasak dengan madu masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.6 Memasak dengan Bahan-bahan Khusus"}]'::jsonb,
            9,
            'Memasak dengan bahan non alkohol, memasak dengan bahan beralkohol, memasak dengan cuka, memasak dengan madu masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.7',
            'Proses dan Teknik Khusus Memasak',
            NULL,
            '641.7 Proses dan Teknik Khusus Memasak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Membakar, memanggang, merebus, menggoreng masuk ke kelas ini."},{"type":"note","text":"Begitu juga membuat sate, barbeque."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.7 Proses dan Teknik Khusus Memasak"}]'::jsonb,
            9,
            'Membakar, memanggang, merebus, menggoreng masuk ke kelas ini.
Begitu juga membuat sate, barbeque.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.8',
            'Masakan dari Berbagai Jenis Hidangan Campuran',
            NULL,
            '641.8 Masakan dari Berbagai Jenis Hidangan Campuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.8 Masakan dari Berbagai Jenis Hidangan Campuran"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.013',
            'Gastronomi',
            NULL,
            '641.013 Gastronomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Gastronomi: ilmu yang mempelajari tentang masakan serta keahlian memasak makanan dan minuman, tata boga."},{"type":"note","text":"Makanan lambat saji masuk ke kelas ini."},{"type":"note","text":"Minuman"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.013 Gastronomi"}]'::jsonb,
            3,
            'Gastronomi: ilmu yang mempelajari tentang masakan serta keahlian memasak makanan dan minuman, tata boga.
Makanan lambat saji masuk ke kelas ini.
Minuman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.501 - 641.509'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.501 - 641.509',
            'Subdivisi Standar dari Memasak',
            NULL,
            '641.501 - 641.509 Subdivisi Standar dari Memasak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.501 - 641.509 Subdivisi Standar dari Memasak"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.593 - 641.599'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.593 - 641.599',
            'Masakan dari Lokasi Tertentu',
            NULL,
            '641.593 - 641.599 Masakan dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Tambahkan pada nomor dasar 641.59 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: escargot masakan dari Prancis 641.5944; lasagna masakan dari Italia 641.5945; bebek peking masakan khas Cina 641.5951,"},{"type":"note","text":"sukiyaki masakan khas Jepang 641.5952."},{"type":"exclusion_note","text":"Jangan digunakan untuk sushi; kelaskan di 641.82."},{"type":"exclusion_note","text":"Jangan digunakan untuk spaghetti; kelaskan di 641.822."},{"type":"exclusion_note","text":"Jangan digunakan untuk pizza; kelaskan di 641.8248."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.593 - 641.599 Masakan dari Lokasi Tertentu"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 641.59 notasi 3 - 9 dari Tabel 2 .
Contoh: escargot masakan dari Prancis 641.5944; lasagna masakan dari Italia 641.5945; bebek peking masakan khas Cina 641.5951,
sukiyaki masakan khas Jepang 641.5952.
Jangan digunakan untuk sushi; kelaskan di 641.82.
Jangan digunakan untuk spaghetti; kelaskan di 641.822.
Jangan digunakan untuk pizza; kelaskan di 641.8248.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.1',
            'Penghidangan Makanan untuk di Rumah dan Keluarga',
            NULL,
            '642.1 Penghidangan Makanan untuk di Rumah dan Keluarga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"642.1 Penghidangan Makanan untuk di Rumah dan Keluarga"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.3',
            'Penghidangan Makanan untuk Bekal Kemping, Berkemah, Piknik, dan Perjalanan Wisata',
            NULL,
            '642.3 Penghidangan Makanan untuk Bekal Kemping, Berkemah, Piknik, dan Perjalanan Wisata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"642.3 Penghidangan Makanan untuk Bekal Kemping, Berkemah, Piknik, dan Perjalanan Wisata"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.4',
            'Penghidangan Makanan untuk Pertemuan Sosial',
            NULL,
            '642.4 Penghidangan Makanan untuk Pertemuan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Perjamuan makan, katering masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"642.4 Penghidangan Makanan untuk Pertemuan Sosial"}]'::jsonb,
            11,
            'Perjamuan makan, katering masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.5',
            'Penghidangan Makanan di Tempat Makan Umum',
            NULL,
            '642.5 Penghidangan Makanan di Tempat Makan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Penghidangan makanan di hotel, penghidangan makanan di restoran dan cafetaria masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"642.5 Penghidangan Makanan di Tempat Makan Umum"}]'::jsonb,
            11,
            'Penghidangan makanan di hotel, penghidangan makanan di restoran dan cafetaria masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.6',
            'Layanan di Meja Makan',
            NULL,
            '642.6 Layanan di Meja Makan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"642.6 Layanan di Meja Makan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.7',
            'Perlengkapan Meja Makan',
            NULL,
            '642.7 Perlengkapan Meja Makan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Peralatan makan masuk ke kelas ini."},{"type":"note","text":"Begitu juga piring, sendok, garpu, sumpit, gelas, cangkir, taplak meja, serbet."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"642.7 Perlengkapan Meja Makan"}]'::jsonb,
            12,
            'Peralatan makan masuk ke kelas ini.
Begitu juga piring, sendok, garpu, sumpit, gelas, cangkir, taplak meja, serbet.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '642.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '642.8',
            'Menghias Meja Makan, Menata Meja Makan',
            NULL,
            '642.8 Menghias Meja Makan, Menata Meja Makan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '642' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Rumah dan Peralatan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"642.8 Menghias Meja Makan, Menata Meja Makan"}]'::jsonb,
            12,
            'Rumah dan Peralatan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.1',
            'Rumah dan Perumahan',
            NULL,
            '643.1 Rumah dan Perumahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.1 Rumah dan Perumahan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.2',
            'Jenis-jenis Rumah',
            NULL,
            '643.2 Jenis-jenis Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Rumah perahu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.2 Jenis-jenis Rumah"}]'::jsonb,
            12,
            'Rumah perahu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.3',
            'Dapur dan Perlengkapan Dapur',
            NULL,
            '643.3 Dapur dan Perlengkapan Dapur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Kompor, panci, wajan, spatula, pisau dapur, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"643.3 Dapur dan Perlengkapan Dapur"}]'::jsonb,
            13,
            'Kompor, panci, wajan, spatula, pisau dapur, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.4',
            'Tempat Makan dan Minum',
            NULL,
            '643.4 Tempat Makan dan Minum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Ruang makan, bar dan pub masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"643.4 Tempat Makan dan Minum"}]'::jsonb,
            13,
            'Ruang makan, bar dan pub masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.5',
            'Kamar dan Bagian-bagian Rumah Lainnya',
            NULL,
            '643.5 Kamar dan Bagian-bagian Rumah Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Loteng, ruang bawah tanah, gudang, kamar tidur, ruang kerja, ruang keluarga, ruang tamu, ruang belajar, kamar mandi/toilet,"},{"type":"note","text":"wc/kakus/jamban masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"643.5 Kamar dan Bagian-bagian Rumah Lainnya"}]'::jsonb,
            13,
            'Loteng, ruang bawah tanah, gudang, kamar tidur, ruang kerja, ruang keluarga, ruang tamu, ruang belajar, kamar mandi/toilet,
wc/kakus/jamban masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.6',
            'Pemasangan dan Penggunaan Alat-alat Rumah Tangga',
            NULL,
            '643.6 Pemasangan dan Penggunaan Alat-alat Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"643.6 Pemasangan dan Penggunaan Alat-alat Rumah Tangga"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.7',
            'Renovasi Rumah, Perbaikan Rumah',
            NULL,
            '643.7 Renovasi Rumah, Perbaikan Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Keperluan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"643.7 Renovasi Rumah, Perbaikan Rumah"}]'::jsonb,
            13,
            'Keperluan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '644.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '644.1',
            'Pemanas untuk Rumah Tangga',
            NULL,
            '644.1 Pemanas untuk Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '644' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"644.1 Pemanas untuk Rumah Tangga"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '644.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '644.3',
            'Penerangan untuk Rumah Tangga',
            NULL,
            '644.3 Penerangan untuk Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '644' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":13,"raw_title":"644.3 Penerangan untuk Rumah Tangga"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '644.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '644.5',
            'Ventilasi dan Penyejuk Ruangan untuk Rumah Tangga',
            NULL,
            '644.5 Ventilasi dan Penyejuk Ruangan untuk Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '644' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"644.5 Ventilasi dan Penyejuk Ruangan untuk Rumah Tangga"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '644.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '644.6',
            'Pipa Leding dan Persediaan Air untuk Rumah Tangga',
            NULL,
            '644.6 Pipa Leding dan Persediaan Air untuk Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '644' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Perabotan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"644.6 Pipa Leding dan Persediaan Air untuk Rumah Tangga"}]'::jsonb,
            14,
            'Perabotan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.1',
            'Penutup Lantai',
            NULL,
            '645.1 Penutup Lantai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karpet, permadani, keset masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.1 Penutup Lantai"}]'::jsonb,
            14,
            'Karpet, permadani, keset masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.2',
            'Penutup Dinding dan Langit-langit Rumah',
            NULL,
            '645.2 Penutup Dinding dan Langit-langit Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Cat tembok, wallpaper, hiasan dinding, poster dinding, pigura masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.2 Penutup Dinding dan Langit-langit Rumah"}]'::jsonb,
            14,
            'Cat tembok, wallpaper, hiasan dinding, poster dinding, pigura masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.3',
            'Tirai dan Perabotan yang Berkaitan',
            NULL,
            '645.3 Tirai dan Perabotan yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Gorden masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.3 Tirai dan Perabotan yang Berkaitan"}]'::jsonb,
            14,
            'Gorden masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.4',
            'Furnitur dan Aksesoris Rumah',
            NULL,
            '645.4 Furnitur dan Aksesoris Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Tempat tidur, lemari, bufet, sofa, meja dan kursi, kursi goyang, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.4 Furnitur dan Aksesoris Rumah"}]'::jsonb,
            14,
            'Tempat tidur, lemari, bufet, sofa, meja dan kursi, kursi goyang, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.5',
            'Perlengkapan Penerangan Rumah Tangga',
            NULL,
            '645.5 Perlengkapan Penerangan Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Bola lampu, neon, kabel, saklar, lampu hias, lampu taman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.5 Perlengkapan Penerangan Rumah Tangga"}]'::jsonb,
            14,
            'Bola lampu, neon, kabel, saklar, lampu hias, lampu taman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.6',
            'Perabotan untuk Ruang Khusus',
            NULL,
            '645.6 Perabotan untuk Ruang Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.6 Perabotan untuk Ruang Khusus"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '645.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '645.7',
            'Perabotan untuk Luar Ruangan',
            NULL,
            '645.7 Perabotan untuk Luar Ruangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Menjahit, Berpakaian, Manajemen Diri dan Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":14,"raw_title":"645.7 Perabotan untuk Luar Ruangan"}]'::jsonb,
            14,
            'Menjahit, Berpakaian, Manajemen Diri dan Keluarga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.724'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.724',
            'Perawatan Rambut',
            NULL,
            '646.724 Perawatan Rambut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Potong rambut, keramas, cuci rambut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.724 Perawatan Rambut"}]'::jsonb,
            17,
            'Potong rambut, keramas, cuci rambut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.726'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.726',
            'Perawatan Wajah dan Kulit',
            NULL,
            '646.726 Perawatan Wajah dan Kulit',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Perawatan mata dan bibir masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.726 Perawatan Wajah dan Kulit"}]'::jsonb,
            17,
            'Perawatan mata dan bibir masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '646.727'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '646.727',
            'Perawatan Kuku',
            NULL,
            '646.727 Perawatan Kuku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '646.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"646.727 Perawatan Kuku"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.2',
            'Pekerja Domestik Rumah Tangga',
            NULL,
            '647.2 Pekerja Domestik Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pembantu rumah tangga/PRT masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"647.2 Pekerja Domestik Rumah Tangga"}]'::jsonb,
            17,
            'Pembantu rumah tangga/PRT masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.6',
            'Jam Kerja dan Tugas Pekerja Domestik',
            NULL,
            '647.6 Jam Kerja dan Tugas Pekerja Domestik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Jam kerja dan tugas pekerja rumah tangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"647.6 Jam Kerja dan Tugas Pekerja Domestik"}]'::jsonb,
            17,
            'Jam kerja dan tugas pekerja rumah tangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.9',
            'Jenis Lembaga Rumah Tangga Tertentu',
            NULL,
            '647.9 Jenis Lembaga Rumah Tangga Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":17,"raw_title":"647.9 Jenis Lembaga Rumah Tangga Tertentu"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.953 - 647.959'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.953 - 647.959',
            'Restoran di Lokasi Tertentu',
            NULL,
            '647.953 - 647.959 Restoran di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Rumah makan di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan nomor dasar 647.95 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: restoran di Hawaii 647.95969."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"647.953 - 647.959 Restoran di Lokasi Tertentu"}]'::jsonb,
            18,
            'Rumah makan di lokasi tertentu masuk ke kelas ini.
Tambahkan nomor dasar 647.95 notasi 3 - 9 dari Tabel 2 .
Contoh: restoran di Hawaii 647.95969.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '648.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '648.1',
            'Pencucian Pakaian dan Pekerjaan yang Berkaitan',
            NULL,
            '648.1 Pencucian Pakaian dan Pekerjaan yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '648' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Mengeringkan pakaian, menyeterika pakaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"648.1 Pencucian Pakaian dan Pekerjaan yang Berkaitan"}]'::jsonb,
            18,
            'Mengeringkan pakaian, menyeterika pakaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '648.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '648.5',
            'Membersihkan Rumah',
            NULL,
            '648.5 Membersihkan Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '648' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Menyapu dan mengepel lantai masuk ke kelas ini."},{"type":"note","text":"Begitu juga mencuci piring dan perabot rumah."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"648.5 Membersihkan Rumah"}]'::jsonb,
            18,
            'Menyapu dan mengepel lantai masuk ke kelas ini.
Begitu juga mencuci piring dan perabot rumah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '648.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '648.7',
            'Pengendalian Hama di Rumah Tangga',
            NULL,
            '648.7 Pengendalian Hama di Rumah Tangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '648' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"648.7 Pengendalian Hama di Rumah Tangga"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '648.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '648.9',
            'Pindah Rumah',
            NULL,
            '648.9 Pindah Rumah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '648' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Mengasuh Anak, Perawatan Orang Sakit dan Orang Lemah di Rumah"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":19,"raw_title":"648.9 Pindah Rumah"}]'::jsonb,
            19,
            'Mengasuh Anak, Perawatan Orang Sakit dan Orang Lemah di Rumah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.21',
            'Minuman Beralkohol',
            NULL,
            '641.21 Minuman Beralkohol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Wine, bir, tequila, vodka, whiskey, brandy, gin, rum masuk ke kelas ini."},{"type":"note","text":"Begitu juga sake, arak."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.21 Minuman Beralkohol"}]'::jsonb,
            3,
            'Wine, bir, tequila, vodka, whiskey, brandy, gin, rum masuk ke kelas ini.
Begitu juga sake, arak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.26',
            'Minuman Non Alkohol, Minuman Ringan',
            NULL,
            '641.26 Minuman Non Alkohol, Minuman Ringan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Minuman berkarbonat, air berkarbonansi, air mineral, minuman bersoda masuk ke kelas ini."},{"type":"note","text":"Makanan"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.26 Minuman Non Alkohol, Minuman Ringan"}]'::jsonb,
            3,
            'Minuman berkarbonat, air berkarbonansi, air mineral, minuman bersoda masuk ke kelas ini.
Makanan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.33',
            'Makanan yang Terbuat dari Tanaman Persawahan dan Perkebunan',
            NULL,
            '641.33 Makanan yang Terbuat dari Tanaman Persawahan dan Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari gandum, makanan yang terbuat dari oat, makanan yang terbuat dari jagung, makanan yang terbuat dari padi"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang makanan dari tanaman biji-bijian masuk ke kelas ini."},{"type":"note","text":"Begitu juga nasi."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.33 Makanan yang Terbuat dari Tanaman Persawahan dan Perkebunan"}]'::jsonb,
            4,
            'Makanan yang terbuat dari gandum, makanan yang terbuat dari oat, makanan yang terbuat dari jagung, makanan yang terbuat dari padi
masuk ke kelas ini.
Karya komprehensif tentang makanan dari tanaman biji-bijian masuk ke kelas ini.
Begitu juga nasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.34',
            'Makanan dan Minuman yang Terbuat dari Buah-buahan',
            NULL,
            '641.34 Makanan dan Minuman yang Terbuat dari Buah-buahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Jus, jus buah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.34 Makanan dan Minuman yang Terbuat dari Buah-buahan"}]'::jsonb,
            5,
            'Jus, jus buah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.35',
            'Makanan dan Minuman yang Terbuat dari Sayuran',
            NULL,
            '641.35 Makanan dan Minuman yang Terbuat dari Sayuran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.35 Makanan dan Minuman yang Terbuat dari Sayuran"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.36',
            'Daging',
            NULL,
            '641.36 Daging',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari daging masuk ke kelas ini."},{"type":"note","text":"Begitu juga daging asap, dendeng, bakso."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.36 Daging"}]'::jsonb,
            5,
            'Makanan yang terbuat dari daging masuk ke kelas ini.
Begitu juga daging asap, dendeng, bakso.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.38',
            'Madu',
            NULL,
            '641.38 Madu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari madu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.38 Madu"}]'::jsonb,
            6,
            'Makanan yang terbuat dari madu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.39',
            'Makanan dari Hewan Laut',
            NULL,
            '641.39 Makanan dari Hewan Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.39 Makanan dari Hewan Laut"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.51',
            'Masakan Pemula',
            NULL,
            '641.51 Masakan Pemula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.51 Masakan Pemula"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.52',
            'Sarapan, Makan Pagi',
            NULL,
            '641.52 Sarapan, Makan Pagi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.52 Sarapan, Makan Pagi"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.53',
            'Makanan Ringan, Makanan Kecil',
            NULL,
            '641.53 Makanan Ringan, Makanan Kecil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Snack, kerupuk masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.53 Makanan Ringan, Makanan Kecil"}]'::jsonb,
            7,
            'Snack, kerupuk masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.54',
            'Makan Siang, Makan Sore, Makan Malam',
            NULL,
            '641.54 Makan Siang, Makan Sore, Makan Malam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.54 Makan Siang, Makan Sore, Makan Malam"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.57',
            'Memasak Makanan untuk Keperluan Lainnya',
            NULL,
            '641.57 Memasak Makanan untuk Keperluan Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Masakan sekolah, masakan hotel dan restoran, masakan kantin, masakan rumah sakit masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.57 Memasak Makanan untuk Keperluan Lainnya"}]'::jsonb,
            8,
            'Masakan sekolah, masakan hotel dan restoran, masakan kantin, masakan rumah sakit masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.58',
            'Memasak dengan Peralatan Tertentu',
            NULL,
            '641.58 Memasak dengan Peralatan Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak dengan gas, memasak dengan kompor, memasak dengan api, memasak dengan microwave, memasak dengan oven,"},{"type":"note","text":"memasak dengan blender masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.58 Memasak dengan Peralatan Tertentu"}]'::jsonb,
            8,
            'Memasak dengan gas, memasak dengan kompor, memasak dengan api, memasak dengan microwave, memasak dengan oven,
memasak dengan blender masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.81',
            'Hidangan Sampingan, Saus, Menghias Makanan',
            NULL,
            '641.81 Hidangan Sampingan, Saus, Menghias Makanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.81 Hidangan Sampingan, Saus, Menghias Makanan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.82',
            'Hidangan Utama',
            NULL,
            '641.82 Hidangan Utama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Sushi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.82 Hidangan Utama"}]'::jsonb,
            10,
            'Sushi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.83',
            'Salad',
            NULL,
            '641.83 Salad',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.83 Salad"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.84',
            'Roti Isi dan Hidangan yang Berkaitan',
            NULL,
            '641.84 Roti Isi dan Hidangan yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Hotdog, kebab masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.84 Roti Isi dan Hidangan yang Berkaitan"}]'::jsonb,
            10,
            'Hotdog, kebab masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.85',
            'Gula-gula dan Manisan',
            NULL,
            '641.85 Gula-gula dan Manisan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Selai, jeli, permen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.85 Gula-gula dan Manisan"}]'::jsonb,
            10,
            'Selai, jeli, permen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.86',
            'Makanan Pencuci Mulut',
            NULL,
            '641.86 Makanan Pencuci Mulut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang manisan dan makanan pencuci mulut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.86 Makanan Pencuci Mulut"}]'::jsonb,
            10,
            'Karya komprehensif tentang manisan dan makanan pencuci mulut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.302',
            'Makanan Sehat',
            NULL,
            '641.302 Makanan Sehat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan mengandung serat masuk ke kelas ini."},{"type":"note","text":"Begitu juga makanan bergizi."},{"type":"exclusion_note","text":"Jangan digunakan untuk memasak untuk kesehatan; kelaskan di 641.563."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":3,"raw_title":"641.302 Makanan Sehat"}]'::jsonb,
            3,
            'Makanan mengandung serat masuk ke kelas ini.
Begitu juga makanan bergizi.
Jangan digunakan untuk memasak untuk kesehatan; kelaskan di 641.563.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.303',
            'Makanan Mengandung Sayuran',
            NULL,
            '641.303 Makanan Mengandung Sayuran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan vegetarian masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk memasak untuk vegetarian; kelaskan di 641.563."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.303 Makanan Mengandung Sayuran"}]'::jsonb,
            4,
            'Makanan vegetarian masuk ke kelas ini.
Jangan digunakan untuk memasak untuk vegetarian; kelaskan di 641.563.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.306'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.306',
            'Makanan Mengandung Daging',
            NULL,
            '641.306 Makanan Mengandung Daging',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"exclusion_note","text":"Jangan digunakan untuk makanan yang terbuat dari daging; kelaskan di 641.36."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.306 Makanan Mengandung Daging"}]'::jsonb,
            4,
            'Jangan digunakan untuk makanan yang terbuat dari daging; kelaskan di 641.36.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.308'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.308',
            'Penambah Rasa Makanan',
            NULL,
            '641.308 Penambah Rasa Makanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.308 Penambah Rasa Makanan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.336'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.336',
            'Gula',
            NULL,
            '641.336 Gula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang minuman dan makanan yang terbuat dari gula, sirup, tepung masuk ke kelas ini."},{"type":"note","text":"Begitu juga kembang gula, gulali, permen."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.336 Gula"}]'::jsonb,
            4,
            'Karya komprehensif tentang minuman dan makanan yang terbuat dari gula, sirup, tepung masuk ke kelas ini.
Begitu juga kembang gula, gulali, permen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.356',
            'Makanan dan Minuman yang Terbuat dari Kacang-kacangan dan Kedelai',
            NULL,
            '641.356 Makanan dan Minuman yang Terbuat dari Kacang-kacangan dan Kedelai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.35' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Tahu, tempe masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.356 Makanan dan Minuman yang Terbuat dari Kacang-kacangan dan Kedelai"}]'::jsonb,
            5,
            'Tahu, tempe masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.371'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.371',
            'Susu',
            NULL,
            '641.371 Susu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari susu masuk ke kelas ini."},{"type":"note","text":"Begitu juga yogurt."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.371 Susu"}]'::jsonb,
            5,
            'Makanan yang terbuat dari susu masuk ke kelas ini.
Begitu juga yogurt.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.372'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.372',
            'Mentega',
            NULL,
            '641.372 Mentega',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari mentega masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.372 Mentega"}]'::jsonb,
            5,
            'Makanan yang terbuat dari mentega masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.373'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.373',
            'Keju',
            NULL,
            '641.373 Keju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari keju masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.373 Keju"}]'::jsonb,
            5,
            'Makanan yang terbuat dari keju masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.374'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.374',
            'Makanan Pencuci Mulut Beku',
            NULL,
            '641.374 Makanan Pencuci Mulut Beku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang makanan pencuci mulut; kelaskan di 641.8."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.374 Makanan Pencuci Mulut Beku"}]'::jsonb,
            6,
            'Jangan digunakan untuk karya komprehensif tentang makanan pencuci mulut; kelaskan di 641.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.375'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.375',
            'Telur',
            NULL,
            '641.375 Telur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Makanan yang terbuat dari telur masuk ke kelas ini."},{"type":"note","text":"Begitu juga telur rebus, telur goreng, telur asin."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.375 Telur"}]'::jsonb,
            6,
            'Makanan yang terbuat dari telur masuk ke kelas ini.
Begitu juga telur rebus, telur goreng, telur asin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.463',
            'Makanan Terfermentasi, Makanan Hasil Fermentasi',
            NULL,
            '641.463 Makanan Terfermentasi, Makanan Hasil Fermentasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.463 Makanan Terfermentasi, Makanan Hasil Fermentasi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.502'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.502',
            'Aneka Ragam tentang Memasak',
            NULL,
            '641.502 Aneka Ragam tentang Memasak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Resep masakan, resep makanan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.502 Aneka Ragam tentang Memasak"}]'::jsonb,
            7,
            'Resep masakan, resep makanan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.503',
            'Kamus Memasak, Ensiklopedia Memasak, Konkordans Memasak',
            NULL,
            '641.503 Kamus Memasak, Ensiklopedia Memasak, Konkordans Memasak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.503 Kamus Memasak, Ensiklopedia Memasak, Konkordans Memasak"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.505',
            'Terbitan Berseri Memasak, Terbitan Berkala Memasak',
            NULL,
            '641.505 Terbitan Berseri Memasak, Terbitan Berkala Memasak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Majalah memasak, jurnal memasak, buletin memasak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.505 Terbitan Berseri Memasak, Terbitan Berkala Memasak"}]'::jsonb,
            7,
            'Majalah memasak, jurnal memasak, buletin memasak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.507'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.507',
            'Pendidikan Memasak, Pelatihan Memasak',
            NULL,
            '641.507 Pendidikan Memasak, Pelatihan Memasak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.507 Pendidikan Memasak, Pelatihan Memasak"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.509'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.509',
            'Sejarah Memasak, Lokasi Geografis Tertentu Memasak',
            NULL,
            '641.509 Sejarah Memasak, Lokasi Geografis Tertentu Memasak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Sejarah masakan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: memasak di Indonesia 641.509598, sejarah masakan di Indonesia 641.509598."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.509 Sejarah Memasak, Lokasi Geografis Tertentu Memasak"}]'::jsonb,
            7,
            'Sejarah masakan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: memasak di Indonesia 641.509598, sejarah masakan di Indonesia 641.509598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.514',
            'Ahli Pencicip Makanan, Ahli Pencicip Masakan',
            NULL,
            '641.514 Ahli Pencicip Makanan, Ahli Pencicip Masakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.514 Ahli Pencicip Makanan, Ahli Pencicip Masakan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.552',
            'Makanan Hemat',
            NULL,
            '641.552 Makanan Hemat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.552 Makanan Hemat"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.555'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.555',
            'Makanan Cepat Saji',
            NULL,
            '641.555 Makanan Cepat Saji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Junk food masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.555 Makanan Cepat Saji"}]'::jsonb,
            8,
            'Junk food masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.562'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.562',
            'Memasak Makanan untuk Orang-orang dengan Usia Tertentu',
            NULL,
            '641.562 Memasak Makanan untuk Orang-orang dengan Usia Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak makanan khusus untuk bayi, memasak makanan khusus untuk anak-anak, memasak makanan khusus untuk remaja dan"},{"type":"note","text":"dewasa, memasak makanan khusus untuk orang lanjut usia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.562 Memasak Makanan untuk Orang-orang dengan Usia Tertentu"}]'::jsonb,
            8,
            'Memasak makanan khusus untuk bayi, memasak makanan khusus untuk anak-anak, memasak makanan khusus untuk remaja dan
dewasa, memasak makanan khusus untuk orang lanjut usia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.563'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.563',
            'Memasak Makanan untuk Kesehatan',
            NULL,
            '641.563 Memasak Makanan untuk Kesehatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak makanan untuk penderita penyakit jantung, memasak makanan untuk penderita hipertensi dan diabetes, memasak makanan"},{"type":"note","text":"berkalori rendah, memasak makanan berkalori tinggi, memasak makanan vegetarian, memasak makanan berkadar gula rendah,"},{"type":"note","text":"memasak makanan berkadar garam rendah, memasak makanan berkadar kolesterol rendah, memasak makanan berkadar lemak"},{"type":"note","text":"rendah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.563 Memasak Makanan untuk Kesehatan"}]'::jsonb,
            8,
            'Memasak makanan untuk penderita penyakit jantung, memasak makanan untuk penderita hipertensi dan diabetes, memasak makanan
berkalori rendah, memasak makanan berkalori tinggi, memasak makanan vegetarian, memasak makanan berkadar gula rendah,
memasak makanan berkadar garam rendah, memasak makanan berkadar kolesterol rendah, memasak makanan berkadar lemak
rendah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.568'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.568',
            'Memasak Makanan untuk Perayaan Tertentu',
            NULL,
            '641.568 Memasak Makanan untuk Perayaan Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak makanan untuk Natal, memasak makanan untuk Idulfitri, memasak makanan untuk Iduladha, memasak makanan untuk"},{"type":"note","text":"Lebaran, memasak makanan untuk perayaan pesta, memasak makanan untuk ulang tahun masuk ke kelas ini."},{"type":"example","text":"Contoh: ketupat lebaran, kue tar."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":8,"raw_title":"641.568 Memasak Makanan untuk Perayaan Tertentu"}]'::jsonb,
            8,
            'Memasak makanan untuk Natal, memasak makanan untuk Idulfitri, memasak makanan untuk Iduladha, memasak makanan untuk
Lebaran, memasak makanan untuk perayaan pesta, memasak makanan untuk ulang tahun masuk ke kelas ini.
Contoh: ketupat lebaran, kue tar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.813',
            'Sop',
            NULL,
            '641.813 Sop',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.813 Sop"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.815',
            'Roti',
            NULL,
            '641.815 Roti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Crepes, panekuk, wafel, muffin masuk ke kelas ini."},{"type":"note","text":"Begitu juga pembuatan roti di rumah."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.815 Roti"}]'::jsonb,
            10,
            'Crepes, panekuk, wafel, muffin masuk ke kelas ini.
Begitu juga pembuatan roti di rumah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.822',
            'Mie dan Hidangan Pasta',
            NULL,
            '641.822 Mie dan Hidangan Pasta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Spaghetti, makaroni, stew masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.822 Mie dan Hidangan Pasta"}]'::jsonb,
            10,
            'Spaghetti, makaroni, stew masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.862',
            'Es Krim',
            NULL,
            '641.862 Es Krim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Es susu, yogurt beku, serbat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.862 Es Krim"}]'::jsonb,
            10,
            'Es susu, yogurt beku, serbat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.865',
            'Kue Kering, Kue-kue',
            NULL,
            '641.865 Kue Kering, Kue-kue',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Pai, kue tar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"641.865 Kue Kering, Kue-kue"}]'::jsonb,
            11,
            'Pai, kue tar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.3372'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.3372',
            'Teh',
            NULL,
            '641.3372 Teh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang teh sebagai minuman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.3372 Teh"}]'::jsonb,
            4,
            'Karya komprehensif tentang teh sebagai minuman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.3373'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.3373',
            'Kopi',
            NULL,
            '641.3373 Kopi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang kopi sebagai minuman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.3373 Kopi"}]'::jsonb,
            4,
            'Karya komprehensif tentang kopi sebagai minuman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.3374'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.3374',
            'Cokelat',
            NULL,
            '641.3374 Cokelat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang minuman dan makanan yang terbuat dari cokelat masuk ke kelas ini."},{"type":"note","text":"Begitu juga permen cokelat."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":4,"raw_title":"641.3374 Cokelat"}]'::jsonb,
            4,
            'Karya komprehensif tentang minuman dan makanan yang terbuat dari cokelat masuk ke kelas ini.
Begitu juga permen cokelat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.3383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.3383',
            'Rempah-rempah',
            NULL,
            '641.3383 Rempah-rempah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.33' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Karya komprehensif tentang rempah-rempah masuk ke kelas ini."},{"type":"note","text":"Minuman dan makanan yang terbuat dari rempah-rempah masuk ke kelas ini."},{"type":"note","text":"Begitu juga bumbu makanan, bumbu masakan."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":5,"raw_title":"641.3383 Rempah-rempah"}]'::jsonb,
            5,
            'Karya komprehensif tentang rempah-rempah masuk ke kelas ini.
Minuman dan makanan yang terbuat dari rempah-rempah masuk ke kelas ini.
Begitu juga bumbu makanan, bumbu masakan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.5092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.5092',
            'Tukang Masak, Koki',
            NULL,
            '641.5092 Tukang Masak, Koki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.509' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Macam-macam Memasak"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":7,"raw_title":"641.5092 Tukang Masak, Koki"}]'::jsonb,
            7,
            'Macam-macam Memasak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.8248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.8248',
            'Pizza',
            NULL,
            '641.8248 Pizza',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":10,"raw_title":"641.8248 Pizza"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.8644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.8644',
            'Puding, Agar-agar',
            NULL,
            '641.8644 Puding, Agar-agar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"641.8644 Puding, Agar-agar"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.8653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.8653',
            'Kek',
            NULL,
            '641.8653 Kek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Menghias kek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"641.8653 Kek"}]'::jsonb,
            11,
            'Menghias kek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.8654'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.8654',
            'Kukis',
            NULL,
            '641.8654 Kukis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Biskuit, nastar masuk ke kelas ini."},{"type":"note","text":"Penghidangan Makanan dan Layanan Meja Makan"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":11,"raw_title":"641.8654 Kukis"}]'::jsonb,
            11,
            'Biskuit, nastar masuk ke kelas ini.
Penghidangan Makanan dan Layanan Meja Makan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.49353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.49353',
            'Makanan dari Daging Unggas, Daging Ayam Olahan, Nugget',
            NULL,
            '641.49353 Makanan dari Daging Unggas, Daging Ayam Olahan, Nugget',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Memasak"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":6,"raw_title":"641.49353 Makanan dari Daging Unggas, Daging Ayam Olahan, Nugget"}]'::jsonb,
            6,
            'Memasak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '641.59598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '641.59598',
            'Masakan Indonesia',
            NULL,
            '641.59598 Masakan Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '641.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Masakan tradisional Indonesia, makanan tradisional Indonesia, makanan khas Indonesia, kuliner Indonesia, jajanan Indonesia masuk"},{"type":"note","text":"ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 641.59 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: masakan Padang 641.59598137, nasi uduk khas Sunda 641.5959824, sate ayam Ponorogo 641.595982811, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":9,"raw_title":"641.59598 Masakan Indonesia"}]'::jsonb,
            9,
            'Masakan tradisional Indonesia, makanan tradisional Indonesia, makanan khas Indonesia, kuliner Indonesia, jajanan Indonesia masuk
ke kelas ini.
Tambahkan pada nomor dasar 641.59 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: masakan Padang 641.59598137, nasi uduk khas Sunda 641.5959824, sate ayam Ponorogo 641.595982811, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.12',
            'Memilih Rumah, Membeli Rumah, Menjual Rumah',
            NULL,
            '643.12 Memilih Rumah, Membeli Rumah, Menjual Rumah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Panduan pembelian rumah masuk ke kelas ini."},{"type":"note","text":"Begitu juga menyewa rumah."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.12 Memilih Rumah, Membeli Rumah, Menjual Rumah"}]'::jsonb,
            12,
            'Panduan pembelian rumah masuk ke kelas ini.
Begitu juga menyewa rumah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.16',
            'Perlengkapan Keamanan Rumah Tangga',
            NULL,
            '643.16 Perlengkapan Keamanan Rumah Tangga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.16 Perlengkapan Keamanan Rumah Tangga"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.25',
            'Rumah Peristirahatan, Rumah untuk Berlibur, Vila',
            NULL,
            '643.25 Rumah Peristirahatan, Rumah untuk Berlibur, Vila',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.25 Rumah Peristirahatan, Rumah untuk Berlibur, Vila"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '643.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '643.27',
            'Apartemen',
            NULL,
            '643.27 Apartemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '643.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Cottage, flat, condominium, bungalow masuk ke kelas ini."},{"type":"note","text":"Begitu juga rumah kos."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen apartemen; kelaskan di 647.92."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":12,"raw_title":"643.27 Apartemen"}]'::jsonb,
            12,
            'Cottage, flat, condominium, bungalow masuk ke kelas ini.
Begitu juga rumah kos.
Jangan digunakan untuk manajemen apartemen; kelaskan di 647.92.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.92',
            'Manajemen Apartemen',
            NULL,
            '647.92 Manajemen Apartemen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"647.92 Manajemen Apartemen"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.95',
            'Manajemen Restoran, Manajemen Rumah Makan',
            NULL,
            '647.95 Manajemen Restoran, Manajemen Rumah Makan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Kantin, warung makan, warung kopi, cafe, cafetaria, katering masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"647.95 Manajemen Restoran, Manajemen Rumah Makan"}]'::jsonb,
            18,
            'Kantin, warung makan, warung kopi, cafe, cafetaria, katering masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.94068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.94068',
            'Manajemen Hotel, Manajemen Perhotelan',
            NULL,
            '647.94068 Manajemen Hotel, Manajemen Perhotelan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"647.94068 Manajemen Hotel, Manajemen Perhotelan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '647.95598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '647.95598',
            'Restoran di Indonesia',
            NULL,
            '647.95598 Restoran di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '647.95' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Rumah Tangga dan Manajemen Keluarga"},{"type":"note","text":"Tambahkan pada nomor dasar 647.95 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: restoran di Kabupaten Ponorogo 647.955982811, rumah makan di Denpasar 647.955986221."},{"type":"note","text":"Pekerjaan Rumah Tangga"}]'::jsonb,
            '[{"file":"Kelas 640-649.pdf","page":18,"raw_title":"647.95598 Restoran di Indonesia"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 647.95 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: restoran di Kabupaten Ponorogo 647.955982811, rumah makan di Denpasar 647.955986221.
Pekerjaan Rumah Tangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 640–649 (Manajemen Rumah Tangga, Makanan & Keluarga) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
