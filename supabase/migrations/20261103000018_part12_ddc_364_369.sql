-- ====================================================================
-- Maktabah Elektronik — DDC 364–369 (Kriminologi, Pemasyarakatan, Asuransi & Asosiasi) (Bagian 12 dari 16)
-- Total Entri: 129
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364',
            'Kriminologi',
            NULL,
            '364 Kriminologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kriminologi: ilmu tentang kejahatan dan tindak pidana."},{"type":"note","text":"Karya komprehensif tentang kriminologi dan hukum kriminal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364 Kriminologi"}]'::jsonb,
            16,
            'Kriminologi: ilmu tentang kejahatan dan tindak pidana.
Karya komprehensif tentang kriminologi dan hukum kriminal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365',
            'Penjara dan Lembaga Pemasyarakatan',
            NULL,
            '365 Penjara dan Lembaga Pemasyarakatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk bangunan penjara; kelaskan di 365.5."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"365 Penjara dan Lembaga Pemasyarakatan"}]'::jsonb,
            22,
            'Jangan digunakan untuk bangunan penjara; kelaskan di 365.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '366'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '366',
            'Perhimpunan dan Asosiasi Rahasia',
            NULL,
            '366 Perhimpunan dan Asosiasi Rahasia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"366 Perhimpunan dan Asosiasi Rahasia"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '367'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '367',
            'Klub-klub Umum',
            NULL,
            '367 Klub-klub Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Klub-klub sosial, kelompok-kelompok belajar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"367 Klub-klub Umum"}]'::jsonb,
            24,
            'Klub-klub sosial, kelompok-kelompok belajar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368',
            'Asuransi',
            NULL,
            '368 Asuransi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang asuransi masuk ke kelas ini."},{"type":"note","text":"Begitu juga layanan asuransi, risiko asuransi, ganti rugi asuransi, industri asuransi."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"368 Asuransi"}]'::jsonb,
            24,
            'Karya komprehensif tentang asuransi masuk ke kelas ini.
Begitu juga layanan asuransi, risiko asuransi, ganti rugi asuransi, industri asuransi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369',
            'Aneka Ragam Asosiasi dan Perkumpulan',
            NULL,
            '369 Aneka Ragam Asosiasi dan Perkumpulan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '360' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Paguyuban, organisasi sosial kemasyarakatan, lembaga swadaya masyarakat/LSM masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369 Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            28,
            'Paguyuban, organisasi sosial kemasyarakatan, lembaga swadaya masyarakat/LSM masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.01',
            'Filsafat dan Teori Kriminologi',
            NULL,
            '364.01 Filsafat dan Teori Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.01 Filsafat dan Teori Kriminologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1',
            'Pelanggaran Kriminal',
            NULL,
            '364.1 Pelanggaran Kriminal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kriminalitas, tindakan kriminal, tindak kejahatan, konspirasi kejahatan, pelaku kriminal masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk kejahatan seksual; kelaskan di 364.153."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.1 Pelanggaran Kriminal"}]'::jsonb,
            16,
            'Kriminalitas, tindakan kriminal, tindak kejahatan, konspirasi kejahatan, pelaku kriminal masuk ke kelas ini.
Jangan digunakan untuk kejahatan seksual; kelaskan di 364.153.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.01 - 364.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.01 - 364.07',
            'Subdivisi Standar dari Kriminologi',
            NULL,
            '364.01 - 364.07 Subdivisi Standar dari Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.01 - 364.07 Subdivisi Standar dari Kriminologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.2',
            'Antropologi Kriminal',
            NULL,
            '364.2 Antropologi Kriminal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Sebab-sebab tindakan kriminal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.2 Antropologi Kriminal"}]'::jsonb,
            21,
            'Sebab-sebab tindakan kriminal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.03',
            'Kamus Kriminologi, Ensiklopedia Kriminologi, Konkordans Kriminologi',
            NULL,
            '364.03 Kamus Kriminologi, Ensiklopedia Kriminologi, Konkordans Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.03 Kamus Kriminologi, Ensiklopedia Kriminologi, Konkordans Kriminologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.3',
            'Pelaku Kejahatan, Psikologi Kriminal, Kriminal Psikologi',
            NULL,
            '364.3 Pelaku Kejahatan, Psikologi Kriminal, Kriminal Psikologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pelanggar hukum, penjahat, residivis, buronan masuk ke kelas ini."},{"type":"note","text":"Begitu juga kondisi kejiwaan pelaku."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.3 Pelaku Kejahatan, Psikologi Kriminal, Kriminal Psikologi"}]'::jsonb,
            21,
            'Pelanggar hukum, penjahat, residivis, buronan masuk ke kelas ini.
Begitu juga kondisi kejiwaan pelaku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.4',
            'Pencegahan Tindakan Kejahatan',
            NULL,
            '364.4 Pencegahan Tindakan Kejahatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.4 Pencegahan Tindakan Kejahatan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.05',
            'Terbitan Berseri Kriminologi, Terbitan Berkala Kriminologi',
            NULL,
            '364.05 Terbitan Berseri Kriminologi, Terbitan Berkala Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Majalah Kriminologi, jurnal kriminologi, buletin kriminologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.05 Terbitan Berseri Kriminologi, Terbitan Berkala Kriminologi"}]'::jsonb,
            16,
            'Majalah Kriminologi, jurnal kriminologi, buletin kriminologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.6',
            'Penologi, Ilmu Pidana',
            NULL,
            '364.6 Penologi, Ilmu Pidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Perlakuan dan penghukuman para pelaku kejahatan dan narapidana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.6 Penologi, Ilmu Pidana"}]'::jsonb,
            21,
            'Perlakuan dan penghukuman para pelaku kejahatan dan narapidana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.07',
            'Pendidikan Kriminologi, Pelatihan Kriminologi',
            NULL,
            '364.07 Pendidikan Kriminologi, Pelatihan Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.07 Pendidikan Kriminologi, Pelatihan Kriminologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.8',
            'Perlakuan terhadap Mantan Narapidana',
            NULL,
            '364.8 Perlakuan terhadap Mantan Narapidana',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.8 Perlakuan terhadap Mantan Narapidana"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.025',
            'Direktori Kriminologi',
            NULL,
            '364.025 Direktori Kriminologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.025 Direktori Kriminologi"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.91 - 364.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.91 - 364.99',
            'Kriminalitas di Lokasi Tertentu',
            NULL,
            '364.91 - 364.99 Kriminalitas di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Sejarah kriminal di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 364.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: masalah kriminalitas di Prancis 364.944."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.91 - 364.99 Kriminalitas di Lokasi Tertentu"}]'::jsonb,
            22,
            'Sejarah kriminal di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 364.9 notasi 01 - 9 dari Tabel 2 .
Contoh: masalah kriminalitas di Prancis 364.944.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.901 - 364.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.901 - 364.905',
            'Periode Sejarah tentang Kriminalitas',
            NULL,
            '364.901 - 364.905 Periode Sejarah tentang Kriminalitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 364.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: kriminalitas dan kejahatan di Abad 20 364.904 (bukan 364.900904)."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.901 - 364.905 Periode Sejarah tentang Kriminalitas"}]'::jsonb,
            22,
            'Tambahkan pada nomor dasar 364.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: kriminalitas dan kejahatan di Abad 20 364.904 (bukan 364.900904).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.9598',
            'Masalah Kriminalitas di Indonesia, Masalah Kejahatan di Indonesia',
            NULL,
            '364.9598 Masalah Kriminalitas di Indonesia, Masalah Kejahatan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Sejarah kriminal di Indonesia, sejarah kejahatan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 364.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: kriminalitas di DKI Jakarta 364.959822, kejahatan di Bandar Lampung 364.95981833."},{"type":"note","text":"Penjara dan Lembaga Pemasyarakatan"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.9598 Masalah Kriminalitas di Indonesia, Masalah Kejahatan di Indonesia"}]'::jsonb,
            22,
            'Sejarah kriminal di Indonesia, sejarah kejahatan di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 364.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: kriminalitas di DKI Jakarta 364.959822, kejahatan di Bandar Lampung 364.95981833.
Penjara dan Lembaga Pemasyarakatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.3',
            'Jenis-jenis Penjara',
            NULL,
            '365.3 Jenis-jenis Penjara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penjara nasional, penjara provinsi, penjara lokal masuk ke kelas ini."},{"type":"note","text":"Begitu juga penjara pengamanan maksimum/maksimum sekuriti."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"365.3 Jenis-jenis Penjara"}]'::jsonb,
            22,
            'Penjara nasional, penjara provinsi, penjara lokal masuk ke kelas ini.
Begitu juga penjara pengamanan maksimum/maksimum sekuriti.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.4',
            'Penjara untuk Golongan-golongan Khusus',
            NULL,
            '365.4 Penjara untuk Golongan-golongan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penjara khusus anak-anak dan remaja, penjara khusus wanita, penjara khusus militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.4 Penjara untuk Golongan-golongan Khusus"}]'::jsonb,
            23,
            'Penjara khusus anak-anak dan remaja, penjara khusus wanita, penjara khusus militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.5',
            'Bangunan Penjara, Gedung Penjara',
            NULL,
            '365.5 Bangunan Penjara, Gedung Penjara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Perlengkapan penjara masuk ke kelas ini."},{"type":"note","text":"Begitu juga lapas/LP, rumah tahanan/rutan."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.5 Bangunan Penjara, Gedung Penjara"}]'::jsonb,
            23,
            'Perlengkapan penjara masuk ke kelas ini.
Begitu juga lapas/LP, rumah tahanan/rutan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.6',
            'Orang Tahanan, Narapidana, Napi',
            NULL,
            '365.6 Orang Tahanan, Narapidana, Napi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tahanan politik/tapol, narapidana politik/napol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.6 Orang Tahanan, Narapidana, Napi"}]'::jsonb,
            23,
            'Tahanan politik/tapol, narapidana politik/napol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.91 - 365.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.91 - 365.99',
            'Penjara dan Lembaga Pemasyarakatan di Lokasi Tertentu',
            NULL,
            '365.91 - 365.99 Penjara dan Lembaga Pemasyarakatan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 365.9 notasi 01 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: lembaga pemasyarakatan di Prancis 365.944."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.91 - 365.99 Penjara dan Lembaga Pemasyarakatan di Lokasi Tertentu"}]'::jsonb,
            23,
            'Tambahkan pada nomor dasar 365.9 notasi 01 - 9 dari Tabel 2 .
Contoh: lembaga pemasyarakatan di Prancis 365.944.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.901 - 365.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.901 - 365.905',
            'Periode Sejarah Penjara dan Lembaga Pemasyarakatan',
            NULL,
            '365.901 - 365.905 Periode Sejarah Penjara dan Lembaga Pemasyarakatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 365.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: sejarah penjara di abad 18 365.9033 (bukan 365.9009033)."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.901 - 365.905 Periode Sejarah Penjara dan Lembaga Pemasyarakatan"}]'::jsonb,
            23,
            'Tambahkan pada nomor dasar 365.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: sejarah penjara di abad 18 365.9033 (bukan 365.9009033).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.9598',
            'Penjara di Indonesia, Lembaga Pemasyarakatan di Indonesia',
            NULL,
            '365.9598 Penjara di Indonesia, Lembaga Pemasyarakatan di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Lapas di Indonesia, rumah tahanan di Indonesia, rutan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 365.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: lapas di Depok 365.95982413, rutan di Semarang 365.95982652."},{"type":"note","text":"Perhimpunan dan Asosiasi Rahasia"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.9598 Penjara di Indonesia, Lembaga Pemasyarakatan di Indonesia"}]'::jsonb,
            23,
            'Lapas di Indonesia, rumah tahanan di Indonesia, rutan di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 365.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: lapas di Depok 365.95982413, rutan di Semarang 365.95982652.
Perhimpunan dan Asosiasi Rahasia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '366.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '366.1',
            'Freemasonry',
            NULL,
            '366.1 Freemasonry',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '366' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Klub-klub Umum"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"366.1 Freemasonry"}]'::jsonb,
            24,
            'Klub-klub Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '367.91 - 367.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '367.91 - 367.99',
            'Klub-klub Umum di Lokasi Tertentu',
            NULL,
            '367.91 - 367.99 Klub-klub Umum di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '367' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 367.9 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: The Lambs (klub aktor dan musisi di New York) 367.9747."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"367.91 - 367.99 Klub-klub Umum di Lokasi Tertentu"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 367.9 notasi 1 - 9 dari Tabel 2 .
Contoh: The Lambs (klub aktor dan musisi di New York) 367.9747.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '367.901 - 367.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '367.901 - 367.905',
            'Periode Klub-klub Umum',
            NULL,
            '367.901 - 367.905 Periode Klub-klub Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '367' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 367.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 ."},{"type":"example","text":"Contoh: sejarah klub umum di Abad 19 367.9034 (bukan 367.9009034)."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"367.901 - 367.905 Periode Klub-klub Umum"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 367.90 dengan mengikuti angka 090 notasi 0901 - 0905 dari Tabel 1 .
Contoh: sejarah klub umum di Abad 19 367.9034 (bukan 367.9009034).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '367.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '367.9598',
            'Klub Umum di Indonesia',
            NULL,
            '367.9598 Klub Umum di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '367' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 367.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: klub di kota Madiun 367.95982832."},{"type":"note","text":"Asuransi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":24,"raw_title":"367.9598 Klub Umum di Indonesia"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 367.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: klub di kota Madiun 367.95982832.
Asuransi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.001',
            'Filsafat dan Teori Asuransi',
            NULL,
            '368.001 Filsafat dan Teori Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.001 Filsafat dan Teori Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.01',
            'Prinsip-prinsip Umum Asuransi',
            NULL,
            '368.01 Prinsip-prinsip Umum Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.01 Prinsip-prinsip Umum Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.1',
            'Asuransi Kerusakan dan Kerugian Hak Milik',
            NULL,
            '368.1 Asuransi Kerusakan dan Kerugian Hak Milik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi rumah, asuransi harta benda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.1 Asuransi Kerusakan dan Kerugian Hak Milik"}]'::jsonb,
            26,
            'Asuransi rumah, asuransi harta benda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.001 - 368.008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.001 - 368.008',
            'Subdivisi Standar dari Asuransi',
            NULL,
            '368.001 - 368.008 Subdivisi Standar dari Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.001 - 368.008 Subdivisi Standar dari Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.2',
            'Asuransi Transportasi',
            NULL,
            '368.2 Asuransi Transportasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.2 Asuransi Transportasi"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.003',
            'Kamus Asuransi, Ensiklopedia Asuransi, Konkordans Asuransi',
            NULL,
            '368.003 Kamus Asuransi, Ensiklopedia Asuransi, Konkordans Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.003 Kamus Asuransi, Ensiklopedia Asuransi, Konkordans Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.4',
            'Asuransi Jaminan Sosial Pemerintah',
            NULL,
            '368.4 Asuransi Jaminan Sosial Pemerintah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Jaminan sosial kesehatan pemerintah, dana kompensasi dari pemerintah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.4 Asuransi Jaminan Sosial Pemerintah"}]'::jsonb,
            26,
            'Jaminan sosial kesehatan pemerintah, dana kompensasi dari pemerintah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.005',
            'Terbitan Berseri Asuransi, Terbitan Berkala Asuransi',
            NULL,
            '368.005 Terbitan Berseri Asuransi, Terbitan Berkala Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Majalah asuransi, jurnal asuransi, buletin asuransi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.005 Terbitan Berseri Asuransi, Terbitan Berkala Asuransi"}]'::jsonb,
            25,
            'Majalah asuransi, jurnal asuransi, buletin asuransi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.5',
            'Jaminan Asuransi',
            NULL,
            '368.5 Jaminan Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang asuransi untuk korban kecelakaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.5 Jaminan Asuransi"}]'::jsonb,
            27,
            'Karya komprehensif tentang asuransi untuk korban kecelakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.007',
            'Pendidikan Asuransi, Pelatihan Asuransi',
            NULL,
            '368.007 Pendidikan Asuransi, Pelatihan Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.007 Pendidikan Asuransi, Pelatihan Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.7',
            'Asuransi Kecelakaan Kerja',
            NULL,
            '368.7 Asuransi Kecelakaan Kerja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi kecelakaan industri masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.7 Asuransi Kecelakaan Kerja"}]'::jsonb,
            27,
            'Asuransi kecelakaan industri masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.8',
            'Asuransi Barang Pecah-belah',
            NULL,
            '368.8 Asuransi Barang Pecah-belah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.8 Asuransi Barang Pecah-belah"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.9',
            'Asuransi di Lokasi Tertentu',
            NULL,
            '368.9 Asuransi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 368.9 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: asuransi di Australia 368.994, asuransi di wilayah benua Amerika Selatan 368.98."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.9 Asuransi di Lokasi Tertentu"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 368.9 notasi 4 - 9 dari Tabel 2 .
Contoh: asuransi di Australia 368.994, asuransi di wilayah benua Amerika Selatan 368.98.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.0025',
            'Direktori Asuransi',
            NULL,
            '368.0025 Direktori Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.0025 Direktori Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.32',
            'Asuransi Jiwa',
            NULL,
            '368.32 Asuransi Jiwa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi berjangka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.32 Asuransi Jiwa"}]'::jsonb,
            26,
            'Asuransi berjangka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.37',
            'Asuransi Pensiun, Asuransi Hari Tua',
            NULL,
            '368.37 Asuransi Pensiun, Asuransi Hari Tua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tunjangan hari tua masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.37 Asuransi Pensiun, Asuransi Hari Tua"}]'::jsonb,
            26,
            'Tunjangan hari tua masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.0065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.0065',
            'Perusahaan Asuransi',
            NULL,
            '368.0065 Perusahaan Asuransi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya interdisipliner tentang perusahaan asuransi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.0065 Perusahaan Asuransi"}]'::jsonb,
            25,
            'Karya interdisipliner tentang perusahaan asuransi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.382',
            'Asuransi Kesehatan',
            NULL,
            '368.382 Asuransi Kesehatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi kesehatan/askes masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.382 Asuransi Kesehatan"}]'::jsonb,
            26,
            'Asuransi kesehatan/askes masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.384',
            'Asuransi Kecelakaan',
            NULL,
            '368.384 Asuransi Kecelakaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.384 Asuransi Kecelakaan"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.01',
            'Filsafat dan Teori Aneka Ragam Asosiasi dan Perkumpulan',
            NULL,
            '369.01 Filsafat dan Teori Aneka Ragam Asosiasi dan Perkumpulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.01 Filsafat dan Teori Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.01 - 369.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.01 - 369.08',
            'Subdivisi Standar dari Aneka Ragam Asosiasi dan Perkumpulan',
            NULL,
            '369.01 - 369.08 Subdivisi Standar dari Aneka Ragam Asosiasi dan Perkumpulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.01 - 369.08 Subdivisi Standar dari Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.03',
            'Kamus Aneka Ragam Asosiasi dan Perkumpulan, Ensiklopedia Aneka Ragam Asosiasi dan Perkumpulan, Konkordans',
            NULL,
            '369.03 Kamus Aneka Ragam Asosiasi dan Perkumpulan, Ensiklopedia Aneka Ragam Asosiasi dan Perkumpulan, Konkordans',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.03 Kamus Aneka Ragam Asosiasi dan Perkumpulan, Ensiklopedia Aneka Ragam Asosiasi dan Perkumpulan, Konkordans"}]'::jsonb,
            28,
            'Aneka Ragam Asosiasi dan Perkumpulan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.3',
            'Organisasi Berdasarkan Etnis, Perkumpulan Berdasarkan Etnis, Paguyuban Berdasarkan Etnis',
            NULL,
            '369.3 Organisasi Berdasarkan Etnis, Perkumpulan Berdasarkan Etnis, Paguyuban Berdasarkan Etnis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.3 Organisasi Berdasarkan Etnis, Perkumpulan Berdasarkan Etnis, Paguyuban Berdasarkan Etnis"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.4',
            'Organisasi Pemuda, Perkumpulan Pemuda, Perkumpulan Kepemudaan',
            NULL,
            '369.4 Organisasi Pemuda, Perkumpulan Pemuda, Perkumpulan Kepemudaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Paguyuban pemuda masuk ke kelas ini."},{"type":"note","text":"Begitu juga karang taruna."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.4 Organisasi Pemuda, Perkumpulan Pemuda, Perkumpulan Kepemudaan"}]'::jsonb,
            29,
            'Paguyuban pemuda masuk ke kelas ini.
Begitu juga karang taruna.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.05',
            'Terbitan Berseri Aneka Ragam Asosiasi dan Perkumpulan, Terbitan BerkalaAneka Ragam Asosiasi dan Perkumpulan',
            NULL,
            '369.05 Terbitan Berseri Aneka Ragam Asosiasi dan Perkumpulan, Terbitan BerkalaAneka Ragam Asosiasi dan Perkumpulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Majalah asosiasi dan perkumpulan, jurnal asosiasi dan perkumpulan, buletin asosiasi dan perkumpulan masuk ke kelas ini."},{"type":"note","text":"Perkumpulan Umum"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.05 Terbitan Berseri Aneka Ragam Asosiasi dan Perkumpulan, Terbitan BerkalaAneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            28,
            'Majalah asosiasi dan perkumpulan, jurnal asosiasi dan perkumpulan, buletin asosiasi dan perkumpulan masuk ke kelas ini.
Perkumpulan Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.5',
            'Perkumpulan Layanan',
            NULL,
            '369.5 Perkumpulan Layanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Lions International, Rotary International masuk ke kelas ini."},{"type":"note","text":"Begitu juga dharma wanita, paguyuban wanita."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":30,"raw_title":"369.5 Perkumpulan Layanan"}]'::jsonb,
            30,
            'Lions International, Rotary International masuk ke kelas ini.
Begitu juga dharma wanita, paguyuban wanita.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.11',
            'Perkumpulan Umum',
            NULL,
            '369.11 Perkumpulan Umum',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.11 Perkumpulan Umum"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.21',
            'Perkumpulan Internasional',
            NULL,
            '369.21 Perkumpulan Internasional',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Greenpeace masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.21 Perkumpulan Internasional"}]'::jsonb,
            28,
            'Greenpeace masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.23 - 369.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.23 - 369.29',
            'Perkumpulan di Lokasi Tertentu',
            NULL,
            '369.23 - 369.29 Perkumpulan di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 369.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: perkumpulan di Manila 369.259916."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.23 - 369.29 Perkumpulan di Lokasi Tertentu"}]'::jsonb,
            28,
            'Tambahkan pada nomor dasar 369.2 notasi 3 - 9 dari Tabel 2 .
Contoh: perkumpulan di Manila 369.259916.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.025',
            'Direktori Aneka Ragam Asosiasi dan Perkumpulan',
            NULL,
            '369.025 Direktori Aneka Ragam Asosiasi dan Perkumpulan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"369.025 Direktori Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.31 - 369.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.31 - 369.39',
            'Perkumpulan Etnis Tertentu, Paguyuban Etnis Tertentu',
            NULL,
            '369.31 - 369.39 Perkumpulan Etnis Tertentu, Paguyuban Etnis Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 369.3 notasi 1 - 9 dari Tabel 5 ."},{"type":"example","text":"Contoh: organisasi orang Batak 369.3992246, perkumpulan orang Tionghoa 369.3951."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.31 - 369.39 Perkumpulan Etnis Tertentu, Paguyuban Etnis Tertentu"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 369.3 notasi 1 - 9 dari Tabel 5 .
Contoh: organisasi orang Batak 369.3992246, perkumpulan orang Tionghoa 369.3951.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.23598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.23598',
            'Perkumpulan di Indonesia, Paguyuban di Indonesia',
            NULL,
            '369.23598 Perkumpulan di Indonesia, Paguyuban di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Organisasi sosial kemasyarakatan di Indonesia, lembaga swadaya masyarakat/LSM di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 369.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: perkumpulan dan paguyuban di Banyuwangi 369.25982882, lembaga swadaya masyarakat di Surakarta 369.25982691."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.23598 Perkumpulan di Indonesia, Paguyuban di Indonesia"}]'::jsonb,
            29,
            'Organisasi sosial kemasyarakatan di Indonesia, lembaga swadaya masyarakat/LSM di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 369.2 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: perkumpulan dan paguyuban di Banyuwangi 369.25982882, lembaga swadaya masyarakat di Surakarta 369.25982691.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.13',
            'Pelanggaran Politik dan Topik yang Berkaitan',
            NULL,
            '364.13 Pelanggaran Politik dan Topik yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.13 Pelanggaran Politik dan Topik yang Berkaitan"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.15',
            'Kejahatan terhadap Kemanusiaan, Kejahatan pada Manusia',
            NULL,
            '364.15 Kejahatan terhadap Kemanusiaan, Kejahatan pada Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kebencian masuk ke kelas ini."},{"type":"note","text":"Begitu juga ujaran kebencian."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.15 Kejahatan terhadap Kemanusiaan, Kejahatan pada Manusia"}]'::jsonb,
            18,
            'Kebencian masuk ke kelas ini.
Begitu juga ujaran kebencian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.16',
            'Kejahatan terhadap Properti, Kejahatan terhadap Hak Milik',
            NULL,
            '364.16 Kejahatan terhadap Properti, Kejahatan terhadap Hak Milik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pencurian, pembakaran, perusakan, pembobolan rumah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.16 Kejahatan terhadap Properti, Kejahatan terhadap Hak Milik"}]'::jsonb,
            19,
            'Pencurian, pembakaran, perusakan, pembobolan rumah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.17',
            'Kejahatan terhadap Moral Masyarakat, Kejahatan terhadap Moralitas',
            NULL,
            '364.17 Kejahatan terhadap Moral Masyarakat, Kejahatan terhadap Moralitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.17 Kejahatan terhadap Moral Masyarakat, Kejahatan terhadap Moralitas"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.18',
            'Kejahatan Lainnya',
            NULL,
            '364.18 Kejahatan Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kejahatan adopsi, ilegal adopsi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.18 Kejahatan Lainnya"}]'::jsonb,
            20,
            'Kejahatan adopsi, ilegal adopsi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.36',
            'Kenakalan Remaja',
            NULL,
            '364.36 Kenakalan Remaja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang kenakalan remaja masuk ke kelas ini."},{"type":"note","text":"Begitu juga kenakalan anak."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.36 Kenakalan Remaja"}]'::jsonb,
            21,
            'Karya komprehensif tentang kenakalan remaja masuk ke kelas ini.
Begitu juga kenakalan anak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.62',
            'Pembebasan Bersyarat, Bebas Bersyarat',
            NULL,
            '364.62 Pembebasan Bersyarat, Bebas Bersyarat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.62 Pembebasan Bersyarat, Bebas Bersyarat"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.63',
            'Masa Percobaan Hukuman, Penangguhan Hukuman',
            NULL,
            '364.63 Masa Percobaan Hukuman, Penangguhan Hukuman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang masa percobaan dan pembebasan bersyarat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.63 Masa Percobaan Hukuman, Penangguhan Hukuman"}]'::jsonb,
            21,
            'Karya komprehensif tentang masa percobaan dan pembebasan bersyarat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.66',
            'Hukuman Mati, Vonis Mati',
            NULL,
            '364.66 Hukuman Mati, Vonis Mati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.66 Hukuman Mati, Vonis Mati"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.68',
            'Hukuman Non Institusi',
            NULL,
            '364.68 Hukuman Non Institusi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pengusiran, denda, kehilangan kewarganegaraan, kehilangan hak suara, kehilangan hak pilih, deportasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":22,"raw_title":"364.68 Hukuman Non Institusi"}]'::jsonb,
            22,
            'Pengusiran, denda, kehilangan kewarganegaraan, kehilangan hak suara, kehilangan hak pilih, deportasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.072',
            'Riset Penelitian Kriminologi, Eksperimen Kriminologi',
            NULL,
            '364.072 Riset Penelitian Kriminologi, Eksperimen Kriminologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pelanggaran Kriminal"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.072 Riset Penelitian Kriminologi, Eksperimen Kriminologi"}]'::jsonb,
            16,
            'Pelanggaran Kriminal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.106',
            'Kejahatan yang Terorganisir',
            NULL,
            '364.106 Kejahatan yang Terorganisir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Mafia, gang bandit, gangster, sindikat kriminal, perkumpulan penjahat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":16,"raw_title":"364.106 Kejahatan yang Terorganisir"}]'::jsonb,
            16,
            'Mafia, gang bandit, gangster, sindikat kriminal, perkumpulan penjahat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.131',
            'Pelanggaran Politik',
            NULL,
            '364.131 Pelanggaran Politik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pemberontakan, makar, pengkhianatan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.131 Pelanggaran Politik"}]'::jsonb,
            17,
            'Pemberontakan, makar, pengkhianatan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.133',
            'Pelanggaran terhadap Pajak dan Pendapatan',
            NULL,
            '364.133 Pelanggaran terhadap Pajak dan Pendapatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk pelanggaran terhadap pajak saja; kelaskan di 364.1338."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.133 Pelanggaran terhadap Pajak dan Pendapatan"}]'::jsonb,
            17,
            'Jangan digunakan untuk pelanggaran terhadap pajak saja; kelaskan di 364.1338.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.134',
            'Pelanggaran terhadap Lembaga Pengadilan',
            NULL,
            '364.134 Pelanggaran terhadap Lembaga Pengadilan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kolusi, menghukum tanpa pemeriksaan, purbasangka masuk ke kelas ini."},{"type":"note","text":"Begitu juga persekusi pengadilan."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.134 Pelanggaran terhadap Lembaga Pengadilan"}]'::jsonb,
            17,
            'Kolusi, menghukum tanpa pemeriksaan, purbasangka masuk ke kelas ini.
Begitu juga persekusi pengadilan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.135',
            'Kejahatan Internasional',
            NULL,
            '364.135 Kejahatan Internasional',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.135 Kejahatan Internasional"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.137',
            'Imigrasi Ilegal, Penyelundupan Manusia',
            NULL,
            '364.137 Imigrasi Ilegal, Penyelundupan Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Imigran gelap masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.137 Imigrasi Ilegal, Penyelundupan Manusia"}]'::jsonb,
            18,
            'Imigran gelap masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.151',
            'Genosida',
            NULL,
            '364.151 Genosida',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pembunuhan massal, pembantaian, pemusnahan ras, pembersihan etnis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.151 Genosida"}]'::jsonb,
            18,
            'Pembunuhan massal, pembantaian, pemusnahan ras, pembersihan etnis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.153',
            'Kejahatan Seks, Kejahatan Seksual',
            NULL,
            '364.153 Kejahatan Seks, Kejahatan Seksual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kekerasan seksual, pelecehan seksual masuk ke kelas ini."},{"type":"note","text":"Begitu juga perilaku seks menyimpang."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.153 Kejahatan Seks, Kejahatan Seksual"}]'::jsonb,
            18,
            'Kekerasan seksual, pelecehan seksual masuk ke kelas ini.
Begitu juga perilaku seks menyimpang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.156'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.156',
            'Kejahatan terhadap Reputasi dan Kehormatan',
            NULL,
            '364.156 Kejahatan terhadap Reputasi dan Kehormatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penistaan, pembunuhan karakter, pencemaran nama baik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.156 Kejahatan terhadap Reputasi dan Kehormatan"}]'::jsonb,
            19,
            'Penistaan, pembunuhan karakter, pencemaran nama baik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.163',
            'Penipuan',
            NULL,
            '364.163 Penipuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang kejahatan penipuan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pencurian identitas, pemalsuan identitas, phishing."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.163 Penipuan"}]'::jsonb,
            19,
            'Karya komprehensif tentang kejahatan penipuan masuk ke kelas ini.
Begitu juga pencurian identitas, pemalsuan identitas, phishing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.166'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.166',
            'Pelanggaran terhadap Kekayaan Intelektual',
            NULL,
            '364.166 Pelanggaran terhadap Kekayaan Intelektual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.166 Pelanggaran terhadap Kekayaan Intelektual"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.168'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.168',
            'Kejahatan Professional, Kejahatan Kerah Putih',
            NULL,
            '364.168 Kejahatan Professional, Kejahatan Kerah Putih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kejahatan finansial, kejahatan perbankan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pencucian uang, tindak pidana pencucian uang/TPPU."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.168 Kejahatan Professional, Kejahatan Kerah Putih"}]'::jsonb,
            20,
            'Kejahatan finansial, kejahatan perbankan masuk ke kelas ini.
Begitu juga pencucian uang, tindak pidana pencucian uang/TPPU.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.172',
            'Permasalahan Judi dan Perjudian',
            NULL,
            '364.172 Permasalahan Judi dan Perjudian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Judi togel masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.172 Permasalahan Judi dan Perjudian"}]'::jsonb,
            20,
            'Judi togel masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.173',
            'Permasalahan Kepemilikan dan Penggunaan Alkohol',
            NULL,
            '364.173 Permasalahan Kepemilikan dan Penggunaan Alkohol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kejahatan akibat minuman keras, penyalahgunaan minuman keras, mabuk-mabukan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.173 Permasalahan Kepemilikan dan Penggunaan Alkohol"}]'::jsonb,
            20,
            'Kejahatan akibat minuman keras, penyalahgunaan minuman keras, mabuk-mabukan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.174',
            'Kejahatan Pornografi',
            NULL,
            '364.174 Kejahatan Pornografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.174 Kejahatan Pornografi"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.177'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.177',
            'Kejahatan Narkotika dan Obat-obatan Terlarang',
            NULL,
            '364.177 Kejahatan Narkotika dan Obat-obatan Terlarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penyalahgunaan obat terlarang, peredaran obat terlarang, perdagangan obat terlarang masuk ke kelas ini."},{"type":"note","text":"Begitu juga penyalahgunaan narkoba, peredaran narkoba, perdagangan narkoba."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.177 Kejahatan Narkotika dan Obat-obatan Terlarang"}]'::jsonb,
            20,
            'Penyalahgunaan obat terlarang, peredaran obat terlarang, perdagangan obat terlarang masuk ke kelas ini.
Begitu juga penyalahgunaan narkoba, peredaran narkoba, perdagangan narkoba.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.183',
            'Beristri Banyak',
            NULL,
            '364.183 Beristri Banyak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.18' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.183 Beristri Banyak"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.185'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.185',
            'Kejahatan Aborsi',
            NULL,
            '364.185 Kejahatan Aborsi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.18' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.185 Kejahatan Aborsi"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.187'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.187',
            'Kejahatan terhadap Hewan, Kejahatan terhadap Binatang',
            NULL,
            '364.187 Kejahatan terhadap Hewan, Kejahatan terhadap Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.18' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kekerasan terhadap hewan, kekerasan terhadap binatang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":20,"raw_title":"364.187 Kejahatan terhadap Hewan, Kejahatan terhadap Binatang"}]'::jsonb,
            20,
            'Kekerasan terhadap hewan, kekerasan terhadap binatang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.188'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.188',
            'Kejahatan terhadap Agama',
            NULL,
            '364.188 Kejahatan terhadap Agama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.18' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Penistaan agama, pelecehan agama, sentimen agama, penodaan agama masuk ke kelas ini."},{"type":"note","text":"Begitu juga penghinaan terhadap agama."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"364.188 Kejahatan terhadap Agama"}]'::jsonb,
            21,
            'Penistaan agama, pelecehan agama, sentimen agama, penodaan agama masuk ke kelas ini.
Begitu juga penghinaan terhadap agama.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1317'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1317',
            'Kejahatan Terorisme',
            NULL,
            '364.1317 Kejahatan Terorisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.131' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang terorisme; kelaskan di 363.325."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.1317 Kejahatan Terorisme"}]'::jsonb,
            17,
            'Jangan digunakan untuk karya interdisipliner tentang terorisme; kelaskan di 363.325.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1323',
            'Korupsi, Rasuah',
            NULL,
            '364.1323 Korupsi, Rasuah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang tindak pidana korupsi, kolusi, nepotisme masuk ke kelas ini."},{"type":"note","text":"Begitu juga suap-menyuap, penyuapan, gratifikasi."},{"type":"exclusion_note","text":"Jangan digunakan untuk kolusi saja; kelaskan di 364.134."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.1323 Korupsi, Rasuah"}]'::jsonb,
            17,
            'Karya komprehensif tentang tindak pidana korupsi, kolusi, nepotisme masuk ke kelas ini.
Begitu juga suap-menyuap, penyuapan, gratifikasi.
Jangan digunakan untuk kolusi saja; kelaskan di 364.134.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1324',
            'Pelanggaran Pemilihan Umum, Pelanggaran Pemilu',
            NULL,
            '364.1324 Pelanggaran Pemilihan Umum, Pelanggaran Pemilu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.13' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.1324 Pelanggaran Pemilihan Umum, Pelanggaran Pemilu"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1336'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1336',
            'Penyelundupan',
            NULL,
            '364.1336 Penyelundupan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Barang selundupan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.1336 Penyelundupan"}]'::jsonb,
            17,
            'Barang selundupan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1338'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1338',
            'Penggelapan Pajak, Penghindaran Pajak, Pengemplangan Pajak',
            NULL,
            '364.1338 Penggelapan Pajak, Penghindaran Pajak, Pengemplangan Pajak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":17,"raw_title":"364.1338 Penggelapan Pajak, Penghindaran Pajak, Pengemplangan Pajak"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1523',
            'Pembunuhan',
            NULL,
            '364.1523 Pembunuhan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pembunuhan berantai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.1523 Pembunuhan"}]'::jsonb,
            18,
            'Pembunuhan berantai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1532',
            'Pemerkosaan, Perkosaan',
            NULL,
            '364.1532 Pemerkosaan, Perkosaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.1532 Pemerkosaan, Perkosaan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1534',
            'Prostitusi, Pelacuran',
            NULL,
            '364.1534 Prostitusi, Pelacuran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Lokalisasi, tempat pelacuran masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pelacur, wanita tuna susila, pekerja seks komersial; kelaskan di 306.74."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.1534 Prostitusi, Pelacuran"}]'::jsonb,
            18,
            'Lokalisasi, tempat pelacuran masuk ke kelas ini.
Jangan digunakan untuk pelacur, wanita tuna susila, pekerja seks komersial; kelaskan di 306.74.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1536'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1536',
            'Inses, Sodomi',
            NULL,
            '364.1536 Inses, Sodomi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Hubungan sedarah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":18,"raw_title":"364.1536 Inses, Sodomi"}]'::jsonb,
            18,
            'Hubungan sedarah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1552',
            'Perampokan',
            NULL,
            '364.1552 Perampokan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pembajakan, pencurian dengan kekerasan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk pencurian; kelaskan di 364.16."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.1552 Perampokan"}]'::jsonb,
            19,
            'Pembajakan, pencurian dengan kekerasan masuk ke kelas ini.
Jangan digunakan untuk pencurian; kelaskan di 364.16.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1635',
            'Pemalsuan',
            NULL,
            '364.1635 Pemalsuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Komprehensif tentang kejahatan pemalsuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.1635 Pemalsuan"}]'::jsonb,
            19,
            'Komprehensif tentang kejahatan pemalsuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1644',
            'Vandalisme',
            NULL,
            '364.1644 Vandalisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.16' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.1644 Vandalisme"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.1662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.1662',
            'Pembajakan Hak Cipta',
            NULL,
            '364.1662 Pembajakan Hak Cipta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.166' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pelanggaran terhadap undang-undang hak cipta, pembajakan karya masuk ke kelas ini."},{"type":"note","text":"Begitu juga pemalsuan merk, pemalsuan produk."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.1662 Pembajakan Hak Cipta"}]'::jsonb,
            19,
            'Pelanggaran terhadap undang-undang hak cipta, pembajakan karya masuk ke kelas ini.
Begitu juga pemalsuan merk, pemalsuan produk.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '364.15554'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '364.15554',
            'Kejahatan terhadap Anak',
            NULL,
            '364.15554 Kejahatan terhadap Anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '364.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kekerasan terhadap anak, kejahatan seksual pada anak, perdagangan anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":19,"raw_title":"364.15554 Kejahatan terhadap Anak"}]'::jsonb,
            19,
            'Kekerasan terhadap anak, kejahatan seksual pada anak, perdagangan anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.64',
            'Perlakuan terhadap Tahanan, Perlakuan terhadap Narapidana',
            NULL,
            '365.64 Perlakuan terhadap Tahanan, Perlakuan terhadap Narapidana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Hak-hak narapidana, pengamanan narapidana masuk ke kelas ini."},{"type":"note","text":"Begitu juga pelarian penjara."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.64 Perlakuan terhadap Tahanan, Perlakuan terhadap Narapidana"}]'::jsonb,
            23,
            'Hak-hak narapidana, pengamanan narapidana masuk ke kelas ini.
Begitu juga pelarian penjara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.65',
            'Ketetapan Hukuman',
            NULL,
            '365.65 Ketetapan Hukuman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pemberian grasi, amnesti, pengampunan, pemberian maaf, abolisi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":21,"raw_title":"365.65 Ketetapan Hukuman"}]'::jsonb,
            21,
            'Pemberian grasi, amnesti, pengampunan, pemberian maaf, abolisi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '365.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '365.66',
            'Layanan terhadap Tahanan, Layanan terhadap Narapidana',
            NULL,
            '365.66 Layanan terhadap Tahanan, Layanan terhadap Narapidana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '365.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Layanan kesehatan, layanan bimbingan, layanan keagamaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":23,"raw_title":"365.66 Layanan terhadap Tahanan, Layanan terhadap Narapidana"}]'::jsonb,
            23,
            'Layanan kesehatan, layanan bimbingan, layanan keagamaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.011',
            'Tarif Asuransi, Suku Bunga Asuransi',
            NULL,
            '368.011 Tarif Asuransi, Suku Bunga Asuransi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.011 Tarif Asuransi, Suku Bunga Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.11',
            'Asuransi Kebakaran',
            NULL,
            '368.11 Asuransi Kebakaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.11 Asuransi Kebakaran"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.014',
            'Klaim Asuransi',
            NULL,
            '368.014 Klaim Asuransi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.014 Klaim Asuransi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.14',
            'Asuransi Perang',
            NULL,
            '368.14 Asuransi Perang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.14 Asuransi Perang"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.41',
            'Asuransi Jaminan Sosial Pemerintah untuk Pekerja',
            NULL,
            '368.41 Asuransi Jaminan Sosial Pemerintah untuk Pekerja',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.41 Asuransi Jaminan Sosial Pemerintah untuk Pekerja"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.42',
            'Asuransi Jaminan Sosial Pemerintah untuk Kesehatan dan Kecelakaan',
            NULL,
            '368.42 Asuransi Jaminan Sosial Pemerintah untuk Kesehatan dan Kecelakaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi untuk ibu melahirkan, asuransi kematian masuk ke kelas ini."},{"type":"note","text":"Begitu juga BPJS Kesehatan/Badan Penyelenggara Jaminan Sosial Kesehatan, Asuransi Jasa Raharja."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.42 Asuransi Jaminan Sosial Pemerintah untuk Kesehatan dan Kecelakaan"}]'::jsonb,
            27,
            'Asuransi untuk ibu melahirkan, asuransi kematian masuk ke kelas ini.
Begitu juga BPJS Kesehatan/Badan Penyelenggara Jaminan Sosial Kesehatan, Asuransi Jasa Raharja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.43',
            'Asuransi Jaminan Sosial Pemerintah untuk Ahli Waris',
            NULL,
            '368.43 Asuransi Jaminan Sosial Pemerintah untuk Ahli Waris',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.43 Asuransi Jaminan Sosial Pemerintah untuk Ahli Waris"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.44',
            'Asuransi Jaminan Sosial Pemerintah untuk Pengangguran',
            NULL,
            '368.44 Asuransi Jaminan Sosial Pemerintah untuk Pengangguran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.44 Asuransi Jaminan Sosial Pemerintah untuk Pengangguran"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.0072',
            'Riset Penelitian Asuransi, Eksperimen Asuransi',
            NULL,
            '368.0072 Riset Penelitian Asuransi, Eksperimen Asuransi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Prinsip-prinsip Umum Asuransi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":25,"raw_title":"368.0072 Riset Penelitian Asuransi, Eksperimen Asuransi"}]'::jsonb,
            25,
            'Prinsip-prinsip Umum Asuransi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.82',
            'Asuransi Korban Kejahatan',
            NULL,
            '368.82 Asuransi Korban Kejahatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Karya komprehensif tentang asuransi kriminal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.82 Asuransi Korban Kejahatan"}]'::jsonb,
            27,
            'Karya komprehensif tentang asuransi kriminal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.85',
            'Garansi',
            NULL,
            '368.85 Garansi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":27,"raw_title":"368.85 Garansi"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.122',
            'Asuransi Bencana Alam',
            NULL,
            '368.122 Asuransi Bencana Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Asuransi banjir, asuransi gempa bumi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.122 Asuransi Bencana Alam"}]'::jsonb,
            26,
            'Asuransi banjir, asuransi gempa bumi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.9598',
            'Asuransi di Indonesia',
            NULL,
            '368.9598 Asuransi di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Tambahkan pada nomor dasar 368.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: asuransi di Surabaya 368.95982861."},{"type":"note","text":"Aneka Ragam Asosiasi dan Perkumpulan"}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":28,"raw_title":"368.9598 Asuransi di Indonesia"}]'::jsonb,
            28,
            'Tambahkan pada nomor dasar 368.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: asuransi di Surabaya 368.95982861.
Aneka Ragam Asosiasi dan Perkumpulan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '368.409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '368.409598',
            'Asuransi Jaminan Sosial Pemerintah di Indonesia',
            NULL,
            '368.409598 Asuransi Jaminan Sosial Pemerintah di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '368.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Badan Penyelenggara Jaminan Sosial Kesehatan/BPJS masuk ke kelas ini."},{"type":"note","text":"Begitu juga Program Simpanan Keluarga Sejahtera/PSKS."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":26,"raw_title":"368.409598 Asuransi Jaminan Sosial Pemerintah di Indonesia"}]'::jsonb,
            26,
            'Badan Penyelenggara Jaminan Sosial Kesehatan/BPJS masuk ke kelas ini.
Begitu juga Program Simpanan Keluarga Sejahtera/PSKS.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.43',
            'Kepanduan, Kepencintaalaman',
            NULL,
            '369.43 Kepanduan, Kepencintaalaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Pramuka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.43 Kepanduan, Kepencintaalaman"}]'::jsonb,
            29,
            'Pramuka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.39922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.39922',
            'Perkumpulan Orang Indonesia, Paguyuban Orang Indonesia',
            NULL,
            '369.39922 Perkumpulan Orang Indonesia, Paguyuban Orang Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Nomor Opsional: 369.31 perkumpulan orang Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis tertentu termasuk etnis"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk etnis Indonesia maka gunakan notasi -2 untuk etnis Amerika Utara."},{"type":"note","text":"Lebih direkomendasikan menggunakan 369.39922 untuk perkumpulan orang Indonesia."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.39922 Perkumpulan Orang Indonesia, Paguyuban Orang Indonesia"}]'::jsonb,
            29,
            'Nomor Opsional: 369.31 perkumpulan orang Indonesia.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis tertentu termasuk etnis
Indonesia dan apabila notasi -1 digunakan untuk etnis Indonesia maka gunakan notasi -2 untuk etnis Amerika Utara.
Lebih direkomendasikan menggunakan 369.39922 untuk perkumpulan orang Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '369.4309598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '369.4309598',
            'Kepanduan Indonesia, Kepencintaalaman Indonesia',
            NULL,
            '369.4309598 Kepanduan Indonesia, Kepencintaalaman Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '369.43' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Permasalahan Sosial, Layanan Sosial; Asosiasi"},{"type":"note","text":"Kepramukaan, gugus depan, gerakan pramuka Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga hisbul wathan."}]'::jsonb,
            '[{"file":"Kelas 360-369.pdf","page":29,"raw_title":"369.4309598 Kepanduan Indonesia, Kepencintaalaman Indonesia"}]'::jsonb,
            29,
            'Kepramukaan, gugus depan, gerakan pramuka Indonesia masuk ke kelas ini.
Begitu juga hisbul wathan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 364–369 (Kriminologi, Pemasyarakatan, Asuransi & Asosiasi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
