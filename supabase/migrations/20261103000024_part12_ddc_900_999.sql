-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.98473 … 915.981617] (Bagian 12 dari 30)
-- Total Entri: 160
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98473'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98473',
            'Geografi Tana Toraja dan Toraja Utara',
            NULL,
            '915.98473 Geografi Tana Toraja dan Toraja Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.98473 Geografi Tana Toraja dan Toraja Utara"}]'::jsonb,
            139,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98474'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98474',
            'Geografi Enrekang dan sekitarnya',
            NULL,
            '915.98474 Geografi Enrekang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pinrang dan Sidenreng Rappang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.98474 Geografi Enrekang dan sekitarnya"}]'::jsonb,
            139,
            'Begitu juga geografi Pinrang dan Sidenreng Rappang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98475',
            'Geografi Barru dan sekitarnya',
            NULL,
            '915.98475 Geografi Barru dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pare Pare, Soppeng dan Pangkajene Kepulauan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":140,"raw_title":"915.98475 Geografi Barru dan sekitarnya"}]'::jsonb,
            140,
            'Begitu juga geografi Pare Pare, Soppeng dan Pangkajene Kepulauan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98476'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98476',
            'Geografi Wajo dan Bone',
            NULL,
            '915.98476 Geografi Wajo dan Bone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.98476 Geografi Wajo dan Bone"}]'::jsonb,
            141,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98477'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98477',
            'Geografi Makassar dan sekitarnya',
            NULL,
            '915.98477 Geografi Makassar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Maros dan Gowa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.98477 Geografi Makassar dan sekitarnya"}]'::jsonb,
            141,
            'Begitu juga geografi Maros dan Gowa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98478'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98478',
            'Geografi Takalar dan sekitarnya',
            NULL,
            '915.98478 Geografi Takalar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jeneponto dan Bantaeng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":141,"raw_title":"915.98478 Geografi Takalar dan sekitarnya"}]'::jsonb,
            141,
            'Begitu juga geografi Jeneponto dan Bantaeng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98479'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98479',
            'Geografi Sinjai dan sekitarnya',
            NULL,
            '915.98479 Geografi Sinjai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bulukumba dan Kepulauan Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":142,"raw_title":"915.98479 Geografi Sinjai dan sekitarnya"}]'::jsonb,
            142,
            'Begitu juga geografi Bulukumba dan Kepulauan Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98481'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98481',
            'Geografi Kolaka Utara dan Konawe Utara',
            NULL,
            '915.98481 Geografi Kolaka Utara dan Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.98481 Geografi Kolaka Utara dan Konawe Utara"}]'::jsonb,
            147,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98482',
            'Geografi Kolaka dan sekitarnya',
            NULL,
            '915.98482 Geografi Kolaka dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kolaka Timur dan Konawe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.98482 Geografi Kolaka dan sekitarnya"}]'::jsonb,
            147,
            'Begitu juga geografi Kolaka Timur dan Konawe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98483',
            'Geografi Kendari dan sekitarnya',
            NULL,
            '915.98483 Geografi Kendari dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Konawe Selatan, Bombana, dan Konawe Kepulauan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":148,"raw_title":"915.98483 Geografi Kendari dan sekitarnya"}]'::jsonb,
            148,
            'Begitu juga geografi Konawe Selatan, Bombana, dan Konawe Kepulauan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98484',
            'Geografi Muna dan Buton Utara',
            NULL,
            '915.98484 Geografi Muna dan Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.98484 Geografi Muna dan Buton Utara"}]'::jsonb,
            149,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98485',
            'Geografi Buton dan sekitarnya',
            NULL,
            '915.98485 Geografi Buton dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9848' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bau Bau dan Wakatobi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":149,"raw_title":"915.98485 Geografi Buton dan sekitarnya"}]'::jsonb,
            149,
            'Begitu juga geografi Bau Bau dan Wakatobi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98504',
            'Perjalanan Wisata di Kepulauan Maluku',
            NULL,
            '915.98504 Perjalanan Wisata di Kepulauan Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kepulauan Maluku masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk pariwisata di Maluku saja; kelaskan di 915.985204"},{"type":"note","text":"Geografi Maluku"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.98504 Perjalanan Wisata di Kepulauan Maluku"}]'::jsonb,
            152,
            'tempat wisata/pariwisata Kepulauan Maluku masuk ke kelas ini
Jangan digunakan untuk pariwisata di Maluku saja; kelaskan di 915.985204
Geografi Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98521',
            'Geografi Buru dan Buru Selatan',
            NULL,
            '915.98521 Geografi Buru dan Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.98521 Geografi Buru dan Buru Selatan"}]'::jsonb,
            153,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98522',
            'Geografi Seram Bagian Barat dan sekitarnya',
            NULL,
            '915.98522 Geografi Seram Bagian Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ambon, Maluku Tengah, dan Seram Bagian Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.98522 Geografi Seram Bagian Barat dan sekitarnya"}]'::jsonb,
            153,
            'Begitu juga geografi Ambon, Maluku Tengah, dan Seram Bagian Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98523'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98523',
            'Geografi Maluku Barat Daya dan Maluku Tenggara Barat',
            NULL,
            '915.98523 Geografi Maluku Barat Daya dan Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.98523 Geografi Maluku Barat Daya dan Maluku Tenggara Barat"}]'::jsonb,
            154,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98524'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98524',
            'Geografi Maluku Tenggara dan sekitarnya',
            NULL,
            '915.98524 Geografi Maluku Tenggara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9852' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tual dan Kepulauan Aru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":154,"raw_title":"915.98524 Geografi Maluku Tenggara dan sekitarnya"}]'::jsonb,
            154,
            'Begitu juga geografi Tual dan Kepulauan Aru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98541',
            'Geografi Kepulauan Sula dan Pulau Taliabu',
            NULL,
            '915.98541 Geografi Kepulauan Sula dan Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.98541 Geografi Kepulauan Sula dan Pulau Taliabu"}]'::jsonb,
            157,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98542',
            'Geografi Halmahera Selatan dan sekitarnya',
            NULL,
            '915.98542 Geografi Halmahera Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tidore, Ternate"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.98542 Geografi Halmahera Selatan dan sekitarnya"}]'::jsonb,
            157,
            'Begitu juga geografi Tidore, Ternate'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98543',
            'Geografi Halmahera Timur dan Halmahera Tengah',
            NULL,
            '915.98543 Geografi Halmahera Timur dan Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.98543 Geografi Halmahera Timur dan Halmahera Tengah"}]'::jsonb,
            158,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98544'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98544',
            'Geografi Halmahera Barat dan sekitarnya',
            NULL,
            '915.98544 Geografi Halmahera Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9854' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Halmahera Utara dan Pulau Morotai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":158,"raw_title":"915.98544 Geografi Halmahera Barat dan sekitarnya"}]'::jsonb,
            158,
            'Begitu juga geografi Halmahera Utara dan Pulau Morotai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98604',
            'Perjalanan Wisata di Kepulauan Nusa Tenggara',
            NULL,
            '915.98604 Perjalanan Wisata di Kepulauan Nusa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kepulauan Nusa Tenggara masuk ke kelas ini"},{"type":"note","text":"Geografi Bali"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.98604 Perjalanan Wisata di Kepulauan Nusa Tenggara"}]'::jsonb,
            160,
            'tempat wisata/pariwisata Kepulauan Nusa Tenggara masuk ke kelas ini
Geografi Bali'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98621',
            'Geografi Jembrana dan Buleleng',
            NULL,
            '915.98621 Geografi Jembrana dan Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.98621 Geografi Jembrana dan Buleleng"}]'::jsonb,
            161,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98622',
            'Geografi Denpasar dan Tabanan',
            NULL,
            '915.98622 Geografi Denpasar dan Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.98622 Geografi Denpasar dan Tabanan"}]'::jsonb,
            161,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98623',
            'Geografi Badung dan Gianyar',
            NULL,
            '915.98623 Geografi Badung dan Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.98623 Geografi Badung dan Gianyar"}]'::jsonb,
            161,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98624'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98624',
            'Geografi Klungkung dan sekitarnya',
            NULL,
            '915.98624 Geografi Klungkung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9862' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karangasem dan Bangli"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":162,"raw_title":"915.98624 Geografi Klungkung dan sekitarnya"}]'::jsonb,
            162,
            'Begitu juga geografi Karangasem dan Bangli'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98651',
            'Geografi Mataram dan sekitarnya',
            NULL,
            '915.98651 Geografi Mataram dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.98651 Geografi Mataram dan sekitarnya"}]'::jsonb,
            164,
            'Begitu juga geografi Lombok Barat, Lombok Tengah, Lombok Utara dan Lombok Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98652',
            'Geografi Sumbawa dan Sumbawa Barat',
            NULL,
            '915.98652 Geografi Sumbawa dan Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.98652 Geografi Sumbawa dan Sumbawa Barat"}]'::jsonb,
            164,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98653',
            'Geografi Dompu dan sekitarnya',
            NULL,
            '915.98653 Geografi Dompu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9865' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Bima dan Kabupaten Bima"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":165,"raw_title":"915.98653 Geografi Dompu dan sekitarnya"}]'::jsonb,
            165,
            'Begitu juga geografi Kota Bima dan Kabupaten Bima'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98681',
            'Geografi Sumba Barat dan sekitarnya',
            NULL,
            '915.98681 Geografi Sumba Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sumba Tengah, Sumba Barat Daya, Sumba Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.98681 Geografi Sumba Barat dan sekitarnya"}]'::jsonb,
            167,
            'Begitu juga geografi Sumba Tengah, Sumba Barat Daya, Sumba Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98682',
            'Geografi Manggarai dan sekitarnya',
            NULL,
            '915.98682 Geografi Manggarai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Manggarai Barat dan Manggarai Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.98682 Geografi Manggarai dan sekitarnya"}]'::jsonb,
            168,
            'Begitu juga geografi Manggarai Barat dan Manggarai Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98683',
            'Geografi Ngada dan sekitarnya',
            NULL,
            '915.98683 Geografi Ngada dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nagekeo dan Ende"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":168,"raw_title":"915.98683 Geografi Ngada dan sekitarnya"}]'::jsonb,
            168,
            'Begitu juga geografi Nagekeo dan Ende'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98684',
            'Geografi Sikka dan Flores Timur',
            NULL,
            '915.98684 Geografi Sikka dan Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.98684 Geografi Sikka dan Flores Timur"}]'::jsonb,
            169,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98685'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98685',
            'Geografi Lembata dan Alor',
            NULL,
            '915.98685 Geografi Lembata dan Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.98685 Geografi Lembata dan Alor"}]'::jsonb,
            169,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98686'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98686',
            'Geografi Rote Ndao dan sekitarnya',
            NULL,
            '915.98686 Geografi Rote Ndao dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kabupaten Kupang, Kota Kupang, dan Sabu Raijua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":169,"raw_title":"915.98686 Geografi Rote Ndao dan sekitarnya"}]'::jsonb,
            169,
            'Begitu juga geografi Kabupaten Kupang, Kota Kupang, dan Sabu Raijua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98687'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98687',
            'Geografi Timor Tengah Selatan dan sekitarnya',
            NULL,
            '915.98687 Geografi Timor Tengah Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9868' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Timor Tengah Utara, Belu, Malaka"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":170,"raw_title":"915.98687 Geografi Timor Tengah Selatan dan sekitarnya"}]'::jsonb,
            170,
            'Begitu juga geografi Timor Tengah Utara, Belu, Malaka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98704',
            'Perjalanan Wisata di Timor Timur, Perjalanan Wisata di Timor Leste',
            NULL,
            '915.98704 Perjalanan Wisata di Timor Timur, Perjalanan Wisata di Timor Leste',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.987' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata Timor Timur, tempat wisata/pariwisata Timor Leste masuk ke kelas ini."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Afrika"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":8,"raw_title":"915.98704 Perjalanan Wisata di Timor Timur, Perjalanan Wisata di Timor Leste"}]'::jsonb,
            8,
            'Tempat wisata/pariwisata Timor Timur, tempat wisata/pariwisata Timor Leste masuk ke kelas ini.
Geografi dan Perjalanan Wisata di Afrika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98804',
            'Perjalanan Wisata di Irian Barat',
            NULL,
            '915.98804 Perjalanan Wisata di Irian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951 tempat wisata/pariwisata Irian Barat masuk ke kelas ini"},{"type":"note","text":"Geografi Provinsi Papua"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.98804 Perjalanan Wisata di Irian Barat"}]'::jsonb,
            175,
            'Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951 tempat wisata/pariwisata Irian Barat masuk ke kelas ini
Geografi Provinsi Papua'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98811',
            'Geografi Mimika dan sekitarnya',
            NULL,
            '915.98811 Geografi Mimika dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nabire dan Dogiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.98811 Geografi Mimika dan sekitarnya"}]'::jsonb,
            175,
            'Begitu juga geografi Nabire dan Dogiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98812',
            'Geografi Paniai dan sekitarnya',
            NULL,
            '915.98812 Geografi Paniai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Intan Jaya dan Deiyai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.98812 Geografi Paniai dan sekitarnya"}]'::jsonb,
            176,
            'Begitu juga geografi Intan Jaya dan Deiyai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98813',
            'Geografi Biak Numfor dan Supiori',
            NULL,
            '915.98813 Geografi Biak Numfor dan Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":176,"raw_title":"915.98813 Geografi Biak Numfor dan Supiori"}]'::jsonb,
            176,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98814',
            'Geografi Waropen dan Kepulauan Yapen',
            NULL,
            '915.98814 Geografi Waropen dan Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.98814 Geografi Waropen dan Kepulauan Yapen"}]'::jsonb,
            177,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98815',
            'Geografi Puncak Jaya dan sekitarnya',
            NULL,
            '915.98815 Geografi Puncak Jaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Puncak, Tolikara dan Lanny Jaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":177,"raw_title":"915.98815 Geografi Puncak Jaya dan sekitarnya"}]'::jsonb,
            177,
            'Begitu juga geografi Puncak, Tolikara dan Lanny Jaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98816',
            'Geografi Jayawijaya dan sekitarnya',
            NULL,
            '915.98816 Geografi Jayawijaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mamberano Tengah, Yalimo, dan Nduga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.98816 Geografi Jayawijaya dan sekitarnya"}]'::jsonb,
            178,
            'Begitu juga geografi Mamberano Tengah, Yalimo, dan Nduga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98817',
            'Geografi Sarmi dan sekitarnya',
            NULL,
            '915.98817 Geografi Sarmi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":178,"raw_title":"915.98817 Geografi Sarmi dan sekitarnya"}]'::jsonb,
            178,
            'Begitu juga geografi Mamberano Raya, Jayapura (Kabupaten), Jayapura (Kota), dan Keerom'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98818',
            'Geografi Asmat dan sekitarnya',
            NULL,
            '915.98818 Geografi Asmat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Yahukimo dan Pegunungan Bintang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":179,"raw_title":"915.98818 Geografi Asmat dan sekitarnya"}]'::jsonb,
            179,
            'Begitu juga geografi Yahukimo dan Pegunungan Bintang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98819',
            'Geografi Boven Digoel dan sekitarnya',
            NULL,
            '915.98819 Geografi Boven Digoel dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9881' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mappi dan Merauke"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":180,"raw_title":"915.98819 Geografi Boven Digoel dan sekitarnya"}]'::jsonb,
            180,
            'Begitu juga geografi Mappi dan Merauke'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98831',
            'Geografi Raja Ampat dan sekitarnya',
            NULL,
            '915.98831 Geografi Raja Ampat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.98831 Geografi Raja Ampat dan sekitarnya"}]'::jsonb,
            186,
            'Begitu juga geografi Kabupaten Sorong, Kota Sorong, Tambraw, Maybrat, dan Sorong Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98832',
            'Geografi Fakfak dan sekitarnya',
            NULL,
            '915.98832 Geografi Fakfak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":187,"raw_title":"915.98832 Geografi Fakfak dan sekitarnya"}]'::jsonb,
            187,
            'Begitu juga geografi Teluk Bintuni, Manokwari, Manokwari Selatan dan Pegunungan Arfak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98833',
            'Geografi Kaimana dan Teluk Wondama',
            NULL,
            '915.98833 Geografi Kaimana dan Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9883' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":188,"raw_title":"915.98833 Geografi Kaimana dan Teluk Wondama"}]'::jsonb,
            188,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981104',
            'Perjalanan Wisata di Aceh',
            NULL,
            '915.981104 Perjalanan Wisata di Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Nanggroe Aceh Darussalam, tempat wisata/pariwisata Daerah Istimewa Aceh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981104 Perjalanan Wisata di Aceh"}]'::jsonb,
            5,
            'Tempat wisata/pariwisata Nanggroe Aceh Darussalam, tempat wisata/pariwisata Daerah Istimewa Aceh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981111',
            'Geografi Aceh Besar',
            NULL,
            '915.981111 Geografi Aceh Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin"},{"type":"note","text":"Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,"},{"type":"note","text":"Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981111 Geografi Aceh Besar"}]'::jsonb,
            2,
            'Begitu juga geografi Lhoong, Lhoknga, Indrapuri, Seulimeum, Montasik, Sukamakmur, Darul Imarah, Peukan Bada, Mesjid Raya, Ingin
Jaya, Kuta Baro, Darussalam, Pulo Aceh, Lembah Seulawah, Kota Jantho, Kota Cot Glie, Kuta Malaka, Simpang Tiga, Darul Kamal,
Baitussalam, Krueng Barona Jaya, Leupung Blang Bintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981112',
            'Geografi Banda Aceh',
            NULL,
            '915.981112 Geografi Banda Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981112 Geografi Banda Aceh"}]'::jsonb,
            2,
            'Begitu juga geografi Baiturrahman, Kuta Alam, Meuraxa, Syiah Kuala, Lueng Bata, Kuta Raja, Banda Raya, Jaya Baru, Ulee Kareng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981113',
            'Geografi Sabang',
            NULL,
            '915.981113 Geografi Sabang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukakarya, Sukajaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981113 Geografi Sabang"}]'::jsonb,
            2,
            'Begitu juga geografi Sukakarya, Sukajaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981114',
            'Geografi Pidie',
            NULL,
            '915.981114 Geografi Pidie',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga, Mutiara,"},{"type":"note","text":"Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong, Mane,Glumpang"},{"type":"note","text":"Baro,Titeue."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981114 Geografi Pidie"}]'::jsonb,
            2,
            'Begitu juga geografi Batee, Delima, Geumpang, Geulumpang Tiga, Indra Jaya, Kembang Tanjong, Kota Sigli,Mila, Muara Tiga, Mutiara,
Padang Tiji, Peukan Baro, Pidie, Sakti, Simpang Tiga, Tangse, Tiro/Truseb, Keumala, Mutiara Timur, Grong-grong, Mane,Glumpang
Baro,Titeue.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981115',
            'Geografi Pidie Jaya',
            NULL,
            '915.981115 Geografi Pidie Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98111' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981115 Geografi Pidie Jaya"}]'::jsonb,
            2,
            'Begitu juga geografi Meureudu, Ulim, Jangka Buaya, Bandar Dua, Meurah Dua, Bandar Baru, Panteraja, Trienggadeng.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981121',
            'Geografi Aceh Barat',
            NULL,
            '915.981121 Geografi Aceh Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,"},{"type":"note","text":"Meureubo, Woyla Barat, Woyla Timur, Panton Reu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.981121 Geografi Aceh Barat"}]'::jsonb,
            2,
            'Begitu juga geografi Johan Pahwalan, Kaway XVI, Sungai Mas, Woyla, Samatiga, Bubon, Arongan Lambalek, Pante Ceureumen,
Meureubo, Woyla Barat, Woyla Timur, Panton Reu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981122',
            'Geografi Aceh Jaya',
            NULL,
            '915.981122 Geografi Aceh Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981122 Geografi Aceh Jaya"}]'::jsonb,
            3,
            'Begitu juga geografi Teunom, Krueng Sabee, Setia Bhakti, Sampoiniet, Jaya, Keude Panga, Indra Jaya, Darul Hikmah, Pasie Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981123',
            'Geografi Simeuleu',
            NULL,
            '915.981123 Geografi Simeuleu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,"},{"type":"note","text":"Teupah Tengah, Simeulue Cut."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981123 Geografi Simeuleu"}]'::jsonb,
            3,
            'Begitu juga geografi Simeulue Tengah, Salang, Teupah Barat, Simeulue Timur, Teluk Dalam, Simeulue Barat, Teupah Selatan, Alapan,
Teupah Tengah, Simeulue Cut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981124',
            'Geografi Nagan Raya',
            NULL,
            '915.981124 Geografi Nagan Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98112' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa"},{"type":"note","text":"Makmur, Beutong Ateuh Banggalang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981124 Geografi Nagan Raya"}]'::jsonb,
            3,
            'Begitu juga geografi Kuala, Seunagan, Seunagan Timur, Beutong, Darul Makmur, Suka Makmue, Kuala Pesisir, Tadu Raya, Tripa
Makmur, Beutong Ateuh Banggalang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981131',
            'Geografi Aceh Tengah',
            NULL,
            '915.981131 Geografi Aceh Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,"},{"type":"note","text":"Jagong Jeget, Bies, Rusip Antara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981131 Geografi Aceh Tengah"}]'::jsonb,
            3,
            'Begitu juga geografi Linge, Silih Nara, Bebesen, Pegasing, Bintang, Ketol, Kebayakan, Kute Panang, Celala, Laut Tawar, Atu Lintang,
Jagong Jeget, Bies, Rusip Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981132',
            'Geografi Bener Meriah',
            NULL,
            '915.981132 Geografi Bener Meriah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah,"},{"type":"note","text":"Gajah Putih."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981132 Geografi Bener Meriah"}]'::jsonb,
            3,
            'Begitu juga geografi Pintu Rime Gayo, Permata, Syiah Utama, Bandar, Bukit, Wih Pesam, Timang gajah, Bener Kelipah, Mesidah,
Gajah Putih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981133',
            'Geografi Gayo Lues',
            NULL,
            '915.981133 Geografi Gayo Lues',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98113' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,"},{"type":"note","text":"Blangjerango, Teripe Jaya, Pantan Cuaca."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.981133 Geografi Gayo Lues"}]'::jsonb,
            3,
            'Begitu juga geografi Blangkejeren, Kutapanjang, Rikit Gaib, Terangun, Pining, Blangpegayon, Puteri Betung, Dabun Gelang,
Blangjerango, Teripe Jaya, Pantan Cuaca.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981141',
            'Geografi Aceh Utara',
            NULL,
            '915.981141 Geografi Aceh Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,"},{"type":"note","text":"Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya"},{"type":"note","text":"Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.981141 Geografi Aceh Utara"}]'::jsonb,
            4,
            'Begitu juga geografi Baktiya, Dewantara, Kuta Makmur, Lhoksukon, Matangkuli, Muara Batu, Meurah Mulia, Samudera, Seunuddon,
Syamtalira Aron, Syamtalira Bayu, Tanah Luas, Tanah Pasir, T. Jambo Aye, Sawang, Nisam, Cot Girek, Langkahan, Baktiya Barat, Paya
Bakong, Nibong, Simpang Kramat, Lapang, Pirak Timur, Geuredong Pase, Banda Baro, Nisam Antara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981142',
            'Geografi Lhokseumawe',
            NULL,
            '915.981142 Geografi Lhokseumawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Dua, Banda Sakti, Blang Mangat, Muara Satu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.981142 Geografi Lhokseumawe"}]'::jsonb,
            4,
            'Begitu juga geografi Muara Dua, Banda Sakti, Blang Mangat, Muara Satu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981143',
            'Geografi Bireuen',
            NULL,
            '915.981143 Geografi Bireuen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98114' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang"},{"type":"note","text":"Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.981143 Geografi Bireuen"}]'::jsonb,
            4,
            'Begitu juga geografi Samalanga, Jeunieb, Peudada, Jeumpa, Peusangan, Makmur, Gandapura, Pandrah, Juli, Jangka, Simpang
Mamplam, Peulimbang, Kota Juang, Kuala, Peusangan Siblah Krueng, Peusangan Selatan, Kuta Blang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981161',
            'Geografi Aceh Selatan',
            NULL,
            '915.981161 Geografi Aceh Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie Raja,"},{"type":"note","text":"Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon Tengah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.981161 Geografi Aceh Selatan"}]'::jsonb,
            4,
            'Begitu juga geografi Bakongan, Kluet Utara, Kluet Selatan, Labuhan Haji, Meukek, Samadua, Sawang, Tapaktuan, Trumon, Pasie Raja,
Labuhan Haji Timur, Labuhan Haji Barat, Kluet Tengah, Kluet Timur, Bakongan Timur, Trumon Timur, Kota Bahagia, Trumon Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981162',
            'Geografi Aceh Barat Daya',
            NULL,
            '915.981162 Geografi Aceh Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.981162 Geografi Aceh Barat Daya"}]'::jsonb,
            4,
            'Begitu juga geografi Blang Pidie,Tangan-Tangan, Manggeng, Susoh, Kuala Batee, Babah Rot, Setia, Jeumpa, Lembah Sabil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981163',
            'Geografi Aceh Singkil',
            NULL,
            '915.981163 Geografi Aceh Singkil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,"},{"type":"note","text":"Singkohor, Kuala Baru, Pulau Banyak Barat."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981163 Geografi Aceh Singkil"}]'::jsonb,
            5,
            'Begitu juga geografi Pulau Banyak, Simpang Kanan, Singkil, Gunung Meriah, Kota Baharu, Singkil Utara, Danau Paris, Suro Makmur,
Singkohor, Kuala Baru, Pulau Banyak Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981164',
            'Geografi Subulussalam',
            NULL,
            '915.981164 Geografi Subulussalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98116' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981164 Geografi Subulussalam"}]'::jsonb,
            5,
            'Begitu juga geografi Simpang Kiri, Penanggalan, Rundeng, Sultan Daulat, Longkib.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981171',
            'Geografi Aceh Timur',
            NULL,
            '915.981171 Geografi Aceh Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang Ulim,"},{"type":"note","text":"Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat, Sungai"},{"type":"note","text":"Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981171 Geografi Aceh Timur"}]'::jsonb,
            5,
            'Begitu juga geografi Darul Aman, Julok, Idi Rayeuk, Birem Bayeun, Serbajadi, Nurussalam, Peureulak, Rantau Selamat, Simpang Ulim,
Rantau Peureulak, Pante Bidari, Madat, Indra Makmu, Idi Tunong, Banda Alam, Peudawa, Peureulak Timur, Peureulak Barat, Sungai
Raya, Simpang Jernih, Darul Ihsan, Darul Falah, Idi Timur, Peunaron.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981172',
            'Geografi Langsa',
            NULL,
            '915.981172 Geografi Langsa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981172 Geografi Langsa"}]'::jsonb,
            5,
            'Begitu juga geografi Langsa Timur, Langsa Barat, Langsa Kota, Langsa Lama, Langsa Baro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981173',
            'Geografi Aceh Tamiang',
            NULL,
            '915.981173 Geografi Aceh Tamiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98117' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,"},{"type":"note","text":"Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak."},{"type":"note","text":"Perjalanan Wisata di Aceh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.981173 Geografi Aceh Tamiang"}]'::jsonb,
            5,
            'Begitu juga geografi Manyak Payed, Bendahara, Karang Baru, Seruway, Kota Kualasinpang, Kejuruan Muda, Tamiang Hulu, Rantau,
Banda Mulia, Bandar Pusaka, Tenggulun, Sekerak.
Perjalanan Wisata di Aceh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981204',
            'Perjalanan Wisata di Sumatera Utara',
            NULL,
            '915.981204 Perjalanan Wisata di Sumatera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Sumatera Utara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.981204 Perjalanan Wisata di Sumatera Utara"}]'::jsonb,
            15,
            'Tempat wisata/pariwisata Sumatera Utara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981211',
            'Geografi Medan',
            NULL,
            '915.981211 Geografi Medan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan, Medan"},{"type":"note","text":"Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun, Medan"},{"type":"note","text":"Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.981211 Geografi Medan"}]'::jsonb,
            10,
            'Begitu juga geografi Medan Kota, Medan Sunggal, Medan Helvetia, Medan Denai, Medan Barat, Medan Deli, Medan Tuntungan, Medan
Belawan, Medan Amplas, Medan Area, Medan Johor, Medan Marelan, Medan Labuhan, Medan Tembung, Medan Maimun, Medan
Polonia, Medan Baru, Medan Perjuangan, Medan Petisah, Medan Timur, Medan Selayang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981212',
            'Geografi Deli Serdang',
            NULL,
            '915.981212 Geografi Deli Serdang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir,"},{"type":"note","text":"Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk"},{"type":"note","text":"Pakam, Pagar Merbau, Pantai Labu, Beringin."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.981212 Geografi Deli Serdang"}]'::jsonb,
            10,
            'Begitu juga geografi Gunung Meriah, Tanjung Morawa, Sibolangit, Kutalimbaru, Pancur Batu, Namorambe, Sibiru-biru, STM Hilir,
Bangun Purba, Galang, STM Hulu, Patumbak, Deli Tua, Sunggal, Hamparan Perak, Labuhan Deli, Percut Sei Tuan, Batang Kuis, Lubuk
Pakam, Pagar Merbau, Pantai Labu, Beringin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981213'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981213',
            'Geografi Serdang Bedagai',
            NULL,
            '915.981213 Geografi Serdang Bedagai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98121' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,"},{"type":"note","text":"Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.981213 Geografi Serdang Bedagai"}]'::jsonb,
            10,
            'Begitu juga geografi Pantai Cermin, Perbaungan, Teluk Mengkudu, Sei. Rampah, Tanjung Beringin, Bandar Khalifah, Dolok Merawan,
Sipispis, Dolok Masihul, Kotarih, Silinda, Serba Jadi, Tebing Tinggi, Pegajahan, Sei. Bamban, Tebing Syahbandar, Bintang Bayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981221',
            'Geografi Binjai',
            NULL,
            '915.981221 Geografi Binjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.981221 Geografi Binjai"}]'::jsonb,
            10,
            'Begitu juga geografi Binjai Utara, Binjai Kota, Binjai Barat, Binjai Timur, Binjai Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981222',
            'Geografi Langkat',
            NULL,
            '915.981222 Geografi Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98122' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang"},{"type":"note","text":"Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,"},{"type":"note","text":"Kutambaru, Pematang Jaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.981222 Geografi Langkat"}]'::jsonb,
            10,
            'Begitu juga geografi Bahorok, Salapian, Kuala, Sei Bingei, Binjai, Selesai, Stabat, Wampu, Secanggang, Hinai, Tanjung Pura, Padang
Tualang, Gebang, Babalan, Pangkalan Susu, Besitang, Sei Lepan, Brandan Barat, Batang Serangan, Sawit Seberang, Sirapit,
Kutambaru, Pematang Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981231',
            'Geografi Pematangsiantar',
            NULL,
            '915.981231 Geografi Pematangsiantar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,"},{"type":"note","text":"Siantar Marimbun."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981231 Geografi Pematangsiantar"}]'::jsonb,
            11,
            'Begitu juga geografi Siantar Timur, Siantar Barat, Siantar Utara, Siantar Selatan, Siantar Marihat, Siantar Martoba, Siantar Sitalasari,
Siantar Marimbun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981232',
            'Geografi Asahan',
            NULL,
            '915.981232 Geografi Asahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu"},{"type":"note","text":"Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei."},{"type":"note","text":"Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek"},{"type":"note","text":"Ledong."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981232 Geografi Asahan"}]'::jsonb,
            11,
            'Begitu juga geografi Meranti, Air Joman, Tanjung Balai, Sei Kepayang, Simpang Empat, Air Batu, Pulau Rakyat, Bandar Pulau, Buntu
Pane, Bandar Pasir Mandoge, Aek Kuasan, Kota Kisaran Barat, Kota Kisaran Timur, Aek Songsongan, Rahunig, Sei Dadap, Sei.
Kepayang Barat, Sei. Kepayang Timur, Tinggi Raja, Setia Janji, Silau Laut, Rawang Panca Arga, Pulo Bandring, Teluk Dalam, Aek
Ledong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981233',
            'Geografi Simalungun',
            NULL,
            '915.981233 Geografi Simalungun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar"},{"type":"note","text":"Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan"},{"type":"note","text":"Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,"},{"type":"note","text":"Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981233 Geografi Simalungun"}]'::jsonb,
            11,
            'Begitu juga geografi Siantar, Gunung Malela, Gunung Maligas, Panei, Panombeian Pane, Jorlang Hataran, Raya Kahean, Bosar
Maligas, Sidamanik, Pematang Sidamanik, Tanah Jawa, Hatonduhan, Dolok Panribuan, Purba, Haranggaol Horison, Girsang Sipangan
Bolon, Dolok Batu Nanggar, Huta Bayu Raja, Jawa Maraja Bah Jambi, Dolok Pardamean, Pematang Bandar, Bandar Huluan, Bandar,
Bandar Masilam, Silimakuta, Dolok Silau, Silou Kahean, Tapian Dolok, Raya, Ujung Padang, Pamatang Silima Huta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981234',
            'Geografi Tebing Tinggi',
            NULL,
            '915.981234 Geografi Tebing Tinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981234 Geografi Tebing Tinggi"}]'::jsonb,
            11,
            'Begitu juga geografi Padang Hulu, Rambutan, Padang Hilir, Bajenis, Tebing Tinggi Kota.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981235',
            'Geografi Tanjung Balai',
            NULL,
            '915.981235 Geografi Tanjung Balai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981235 Geografi Tanjung Balai"}]'::jsonb,
            11,
            'Begitu juga geografi Tanjung Balai Selatan, Tanjung Balai Utara, Sei Tualang Raso, Teluk Nibung, Datuk Bandar, Datuk Bandar Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981236'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981236',
            'Geografi Batu Bara',
            NULL,
            '915.981236 Geografi Batu Bara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98123' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.981236 Geografi Batu Bara"}]'::jsonb,
            11,
            'Begitu juga geografi Medang Deras, Sei Suka, Air Putih, Lima Puluh, Talawi, Tanjung Tiram, Sei Balai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981241',
            'Geografi Tapanuli Tengah',
            NULL,
            '915.981241 Geografi Tapanuli Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam"},{"type":"note","text":"Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981241 Geografi Tapanuli Tengah"}]'::jsonb,
            12,
            'Begitu juga geografi Barus, Sorkam, Pandan, Pinangsori, Manduamas, Kolang, Tapian Nauli, Sibabangun, Sosor Gadong, Sorkam
Barat, Sirandorung, Andam Dewi, Sitahuis, Tukka, Badiri, Pasaribu Tobing, Barus Utara, Suka Bangun, Lumut, Sarudik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981242',
            'Geografi Tapanuli Utara',
            NULL,
            '915.981242 Geografi Tapanuli Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-"},{"type":"note","text":"Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981242 Geografi Tapanuli Utara"}]'::jsonb,
            12,
            'Begitu juga geografi Tarutung, Siatas Barita, Adian Koting, Sipoholon, Pahae Julu, Pahae Jae, Simangumban, Purba Tua, Siborong-
Borong, Pagaran, Parmonangan, Sipahutar, Pangaribuan, Garoga, Muara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981243',
            'Geografi Tapanuli Selatan',
            NULL,
            '915.981243 Geografi Tapanuli Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,"},{"type":"note","text":"Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981243 Geografi Tapanuli Selatan"}]'::jsonb,
            12,
            'Begitu juga geografi Angkola Barat, Batang Toru, Angkola Timur, Sipirok, Saipar Dolok Hole, Angkola Selatan, Batang Angkola,
Arse,Marancar, Sayur Matinggi, Aek Bilah, Muara Batang Toru, Tano Tombangan Angkola, Angkola Sangkunur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981244',
            'Geografi Mandailing Natal',
            NULL,
            '915.981244 Geografi Mandailing Natal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,"},{"type":"note","text":"Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,"},{"type":"note","text":"Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981244 Geografi Mandailing Natal"}]'::jsonb,
            12,
            'Begitu juga geografi Panyabungan Kota, Panyabungan Utara, Panyabungan Timur, Panyabungan Selatan, Panyabungan Barat, Siabu,
Bukit Malintang, Kotanopan, Lembah Sorik Marapi, Tambangan, Ulu Pungkut, Muara Sipongi, Batang Natal, Lingga Bayu, Batahan,
Natal, Muara Batang Gadis, Ranto Baek, Huta Bargot, Puncak Sorik Marapi, Pakantan, Sinunukan, Naga Juang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981245',
            'Geografi Sibolga',
            NULL,
            '915.981245 Geografi Sibolga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981245 Geografi Sibolga"}]'::jsonb,
            12,
            'Begitu juga geografi Sibolga Utara, Sibolga Kota, Sibolga Selatan, Sibolga Sambas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981246',
            'Geografi Humbang Hasundutan',
            NULL,
            '915.981246 Geografi Humbang Hasundutan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98124' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,"},{"type":"note","text":"Tarabintang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.981246 Geografi Humbang Hasundutan"}]'::jsonb,
            12,
            'Begitu juga geografi Parlilitan, Pollung, Baktiraja, Paranginan, Lintong Nihuta, Dolok Sanggul, Sijamapolang, Onan Ganjang, Pakkat,
Tarabintang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981251',
            'Geografi Samosir',
            NULL,
            '915.981251 Geografi Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981251 Geografi Samosir"}]'::jsonb,
            13,
            'Begitu juga geografi Simanindo, Onan Runggu, Nainggolan, Palipi, Harian, Sianjar Mula Mula, Ronggur Nihuta, Pangururan, Sitio-tio.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981252',
            'Geografi Toba Samosir',
            NULL,
            '915.981252 Geografi Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98125' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan, Sigumpar,"},{"type":"note","text":"Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981252 Geografi Toba Samosir"}]'::jsonb,
            13,
            'Begitu juga geografi Balige, Laguboti, Silaen, Habinsaran, Pintu Pohan Meranti, Borbor, Porsea, Ajibata, Lumban Julu, Uluan, Sigumpar,
Siantar Narumonda, Nassau, Tampahan, Bonatua Lunasi, Parmaksian.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981261',
            'Geografi Labuhanbatu',
            NULL,
            '915.981261 Geografi Labuhanbatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai"},{"type":"note","text":"Hulu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981261 Geografi Labuhanbatu"}]'::jsonb,
            13,
            'Begitu juga geografi Rantau Utara, Rantau Selatan, Bilah Barat, Bilah Hilir, Bilah Hulu, Pangkatan, Panai Tengah, Panai Hilir, Panai
Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981262',
            'Geografi Labuhanbatu Selatan',
            NULL,
            '915.981262 Geografi Labuhanbatu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981262 Geografi Labuhanbatu Selatan"}]'::jsonb,
            13,
            'Begitu juga geografi Kotapinang, Kampung Rakyat, Torgamba, Sungai Kanan, Silangkitang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981263',
            'Geografi Labuhanbatu Utara',
            NULL,
            '915.981263 Geografi Labuhanbatu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98126' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981263 Geografi Labuhanbatu Utara"}]'::jsonb,
            13,
            'Begitu juga geografi Kualuh Hulu, Kualuh Leidong, Kualuh Hilir, Aek Kuo, Marbau, Na IX - X, Aek Natas, Kualuh Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981271',
            'Geografi Padangsidempuan',
            NULL,
            '915.981271 Geografi Padangsidempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan"},{"type":"note","text":"Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981271 Geografi Padangsidempuan"}]'::jsonb,
            13,
            'Begitu juga geografi Padangsidempuan Utara, Padangsidempuan Selatan, Padangsidempuan Batunadua, Padangsidempuan
Hutaimbaru, Padangsidempuan Tenggara, Padangsidempuan Angkola Julu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981272',
            'Geografi Padang Lawas',
            NULL,
            '915.981272 Geografi Padang Lawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang"},{"type":"note","text":"Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.981272 Geografi Padang Lawas"}]'::jsonb,
            13,
            'Begitu juga geografi Sosopan, Barumun Tengah, Huristak, Lubuk Barumun, Huta Raja Tinggi, Ulu Barumun, Barumun, Sosa, Batang
Lubu Sutam, Barumun Selatan, Aek Nabara Barumun, Sihapas Barumun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981273',
            'Geografi Padang Lawas Utara',
            NULL,
            '915.981273 Geografi Padang Lawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98127' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,"},{"type":"note","text":"Hulu Sihapas."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.981273 Geografi Padang Lawas Utara"}]'::jsonb,
            14,
            'Begitu juga geografi Dolok Sigompulon, Dolok, Halongonan, Padang Bolak, Padang Bolak Julu, Portibi, Batang Onang, Simangambat,
Hulu Sihapas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981281',
            'Geografi Dairi',
            NULL,
            '915.981281 Geografi Dairi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,"},{"type":"note","text":"Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.981281 Geografi Dairi"}]'::jsonb,
            14,
            'Begitu juga geografi Sidikalang, Sumbul, Tigalingga, Siempat Nempu, Silima Pungga Punga, Tanah Pinem, Siempat Nempu Hulu,
Siempat Nempu Hilir, Pegagan Hilir, Parbuluan, Lae Parira, Gunung Sitember, Brampu, Silahisabungan, Sitinjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981282',
            'Geografi Pakpak Barat',
            NULL,
            '915.981282 Geografi Pakpak Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,"},{"type":"note","text":"Siempat Rube."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.981282 Geografi Pakpak Barat"}]'::jsonb,
            14,
            'Begitu juga geografi Sitelu Tali Urang Jehe, Kerajaan, Salak, Sitelu Tali Urang Julu, Pergetteng Getteng Sengkut, Pagindar, Tinada,
Siempat Rube.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981283',
            'Geografi Karo',
            NULL,
            '915.981283 Geografi Karo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98128' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding, Payung,"},{"type":"note","text":"Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.981283 Geografi Karo"}]'::jsonb,
            14,
            'Begitu juga geografi Kabanjahe, Berastagi, Barusjahe, Tigapanah, Merek, Munte, Juhar, Tigabinanga, Laubaleng, Mardingding, Payung,
Simpang Empat, Kutabuluh, Dolat Rayat, Merdeka, Naman Teran, Tiganderket.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981291'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981291',
            'Geografi Nias',
            NULL,
            '915.981291 Geografi Nias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.981291 Geografi Nias"}]'::jsonb,
            14,
            'Begitu juga geografi Hiliduho, Gido, Idano Gawo, Bawolato, Hiliserangkai, Botomuzoi, Ulugawo, Ma''u, Somolo-Molo, Sogae''adu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981292',
            'Geografi Nias Utara',
            NULL,
            '915.981292 Geografi Nias Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa,"},{"type":"note","text":"Lahewa Timur."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.981292 Geografi Nias Utara"}]'::jsonb,
            15,
            'Begitu juga geografi Lotu, Sawo, Tuhemberua, Sitolu Ori, Namohalu Esiwa, Alasa Talumuzoi, Alasa, Tugala Oyo, Afulu, Lahewa,
Lahewa Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981293'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981293',
            'Geografi Nias Selatan',
            NULL,
            '915.981293 Geografi Nias Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,"},{"type":"note","text":"Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,"},{"type":"note","text":"Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.981293 Geografi Nias Selatan"}]'::jsonb,
            15,
            'Begitu juga geografi Lolomatua, Gomo, Lahusa, Hibala, Pulau-Pulau Batu, Teluk Dalam, Amandraya, Lalowa''u, Susua, Maniamolo,
Hilimegai, Toma, Mazino, Umbunasi, Aramo, Pulau-Pulau Batu Timur, Mazo, Fanayama, Ulunoyo, Huruna, O''o''u, Onohazumba,
Hilisalawa''ahe, Ulususua, Sidua''ori, Somambawa, Boronadu, Simuk, Pulau-Pulau Batu Barat, Pulau-Pulau Batu Utara, Tanah Masa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981294'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981294',
            'Geografi Nias Barat',
            NULL,
            '915.981294 Geografi Nias Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.981294 Geografi Nias Barat"}]'::jsonb,
            15,
            'Begitu juga geografi Lahomi, Sirombu, Mandrehe Barat, Moro''o, Mandrehe, Mandrehe Utara, Lolofitu Moi, Ulu Moro''o.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981295'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981295',
            'Geografi Gunung Sitoli',
            NULL,
            '915.981295 Geografi Gunung Sitoli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98129' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli"},{"type":"note","text":"Barat."},{"type":"note","text":"Perjalanan Wisata di Sumatera Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":15,"raw_title":"915.981295 Geografi Gunung Sitoli"}]'::jsonb,
            15,
            'Begitu juga geografi Gunungsitoli, Gunungsitoli Selatan, Gunungsitoli Utara, Gunungsitoli Idanoi, Gunungsitoli Alo''oa, Gunungsitoli
Barat.
Perjalanan Wisata di Sumatera Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981304',
            'Perjalanan Wisata di Sumatera Barat',
            NULL,
            '915.981304 Perjalanan Wisata di Sumatera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sumatera Barat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981304 Perjalanan Wisata di Sumatera Barat"}]'::jsonb,
            24,
            'tempat wisata/pariwisata Sumatera Barat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981321',
            'Geografi Kabupaten Solok',
            NULL,
            '915.981321 Geografi Kabupaten Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,"},{"type":"note","text":"Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.981321 Geografi Kabupaten Solok"}]'::jsonb,
            21,
            'Begitu juga geografi Pantai Cermin, Lembah Gumanti, Payung Sekaki, Sembang Jaya, Gunung Talang, Bukit Sundi, IX Koto Sei Lasi,
Kubung, X Koto Singkarak, X Koto Diatas, Junjung Siri, Hiliran Gumanti, Tigo Lurah, Danau Kembar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981322',
            'Geografi Kota Solok',
            NULL,
            '915.981322 Geografi Kota Solok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lubuk Sikarah, Tanjung Harapan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981322 Geografi Kota Solok"}]'::jsonb,
            22,
            'Begitu juga geografi Lubuk Sikarah, Tanjung Harapan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981323',
            'Geografi Solok Selatan',
            NULL,
            '915.981323 Geografi Solok Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98132' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai"},{"type":"note","text":"Janggo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981323 Geografi Solok Selatan"}]'::jsonb,
            22,
            'Begitu juga geografi Sangir, Sungai Pagu, Koto Parik Gadang Diateh, Sangir Jujuan, Sangir Batang Hari, Pauh Duo, Sangir Balai
Janggo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981331',
            'Geografi Sijunjung',
            NULL,
            '915.981331 Geografi Sijunjung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur"},{"type":"note","text":"Kudus, Kupitan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981331 Geografi Sijunjung"}]'::jsonb,
            22,
            'Begitu juga geografi Koto Baru, Pulau Punjung,Tanjung Gadang, Sijunjung, IV Nagari, Kamang Baru, Lubuak Tarok, Koto VII, Sumpur
Kudus, Kupitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981332',
            'Geografi Dharmasraya',
            NULL,
            '915.981332 Geografi Dharmasraya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang Laweh,"},{"type":"note","text":"Asam Jujuhan, Koto Besar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981332 Geografi Dharmasraya"}]'::jsonb,
            22,
            'Begitu juga geografi Koto Baru, Pulau Punjung, Sungai Rumbai, Sitiung, Sembilan Koto, Timpeh, Koto Salak, Tiumang, Padang Laweh,
Asam Jujuhan, Koto Besar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981333',
            'Geografi Sawah Lunto',
            NULL,
            '915.981333 Geografi Sawah Lunto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98133' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lembah Segar, Barangin, Silungkang, Talawi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981333 Geografi Sawah Lunto"}]'::jsonb,
            22,
            'Begitu juga geografi Lembah Segar, Barangin, Silungkang, Talawi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981341',
            'Geografi Tanah Datar',
            NULL,
            '915.981341 Geografi Tanah Datar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,"},{"type":"note","text":"Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.981341 Geografi Tanah Datar"}]'::jsonb,
            22,
            'Begitu juga geografi X Koto, Batipuh, Rambatan, Lima Kaum, Tanjung Emas, Lintau Buo, Sungayang, Sungai Tarab, Pariangan,
Salimpauang, Padang Ganting, Tanjuang Baru, Lintau Buo Utara, Batipuah Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981342',
            'Geografi Padang Panjang',
            NULL,
            '915.981342 Geografi Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98134' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Padang Panjang Timur, Padang Panjang Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.981342 Geografi Padang Panjang"}]'::jsonb,
            23,
            'Begitu juga geografi Padang Panjang Timur, Padang Panjang Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981351'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981351',
            'Geografi Padang Pariaman',
            NULL,
            '915.981351 Geografi Padang Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,"},{"type":"note","text":"Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V"},{"type":"note","text":"Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.981351 Geografi Padang Pariaman"}]'::jsonb,
            23,
            'Begitu juga geografi Lubuk Alung, Batang Anai, Nan Sabaris, 2 x 11 Enam Lingkuang, VII Koto Sungai Sarik, V Koto Kampung Dalam,
Sungai Garingging, Sungai Limau, IV Koto Aur Malintang, Ulakan Tapakih, Sintuak Toboh Gadang, Padang Sago, Batang Gasan, V
Koto Timur, 2 x 11 Kayu Tanam, Patamuan, Enam Lingkung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981352'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981352',
            'Geografi Kepulauan Mentawai',
            NULL,
            '915.981352 Geografi Kepulauan Mentawai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,"},{"type":"note","text":"Sipora Utara, Sikakap, Pagai Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.981352 Geografi Kepulauan Mentawai"}]'::jsonb,
            23,
            'Begitu juga geografi Pagai Utara, Sipora Selatan, Siberut Selatan, Siberut Utara, Siberut Barat, Siberut Barat Daya, Siberut Tengah,
Sipora Utara, Sikakap, Pagai Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981353',
            'Geografi Pariaman',
            NULL,
            '915.981353 Geografi Pariaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98135' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.981353 Geografi Pariaman"}]'::jsonb,
            23,
            'Begitu juga geografi Pariaman Tengah, Pariaman Utara, Pariaman Selatan, Pariaman Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981361',
            'Geografi Pasaman',
            NULL,
            '915.981361 Geografi Pasaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,"},{"type":"note","text":"Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao"},{"type":"note","text":"Utara, Rao Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.981361 Geografi Pasaman"}]'::jsonb,
            23,
            'Begitu juga geografi Sungai Beremas, Lembah Melintang, Pasaman, Bonjol, Lubuk Sikaping, Talamau, Panti, Mapat Tunggul, Kinali,
Gunung Tuleh, Ranah Batahan, Duo Koto, Tigo Nagari, Rao, Mapat Tunggul Selatan, Simpang Alahan Mati, PadangGelugur, Rao
Utara, Rao Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981362',
            'Geografi Pasaman Barat',
            NULL,
            '915.981362 Geografi Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98136' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,"},{"type":"note","text":"Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981362 Geografi Pasaman Barat"}]'::jsonb,
            24,
            'Begitu juga geografi Sungaiberemas, Lembah Melintang, Pasaman, Talamau, Kinali, Gunungtuleh, Ranah Batahan, Koto Balingka,
Sungaiaur, Luhak Nan Duo, Sasak Ranah Pesisir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981381',
            'Geografi Bukittinggi',
            NULL,
            '915.981381 Geografi Bukittinggi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981381 Geografi Bukittinggi"}]'::jsonb,
            24,
            'Begitu juga geografi Guguak Panjang, Mandiangin K. Selayan, Aur Birugo Tigo Baleh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981382',
            'Geografi Agam',
            NULL,
            '915.981382 Geografi Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98138' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang"},{"type":"note","text":"Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981382 Geografi Agam"}]'::jsonb,
            24,
            'Begitu juga geografi Tanjung Mutiara, Lubuk Basung, Tanjung Raya, Matur, IV Koto, Banuhampu, IV Angkat Candung, Baso, Tilatang
Kamang, Palupuh, Pelembayan, Sungai Pua, Ampek Nagari, Candung, Kamang Magek. Malalak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981391',
            'Geografi Payakumbuh',
            NULL,
            '915.981391 Geografi Payakumbuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981391 Geografi Payakumbuh"}]'::jsonb,
            24,
            'Begitu juga geografi Payakumbuh Barat, Payakumbuh Utara, Payakumbuh Timur, Lamposi Tigo Nagori, Payakumbuh Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981392',
            'Geografi Lima Puluh Kota',
            NULL,
            '915.981392 Geografi Lima Puluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98139' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago Halaban,"},{"type":"note","text":"Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru"},{"type":"note","text":"Perjalanan Wisata di Sumatera Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.981392 Geografi Lima Puluh Kota"}]'::jsonb,
            24,
            'Begitu juga geografi Suliki, Guguak, Payakumbuh, Luak, Harau, Pangkalan Koto Baru, Kapur IX, Gunuang Omeh, Lareh Sago Halaban,
Situjuah Limo Nagari, Mungka, Bukik Barisan, Akabiluru
Perjalanan Wisata di Sumatera Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981404',
            'Perjalanan Wisata di Riau dan Kepulauan Riau',
            NULL,
            '915.981404 Perjalanan Wisata di Riau dan Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814"},{"type":"note","text":"tempat wisata/pariwisata Riau dan Kepulauan Riau masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Kepulauan Riau saja; kelaskan di 915.9814304"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.981404 Perjalanan Wisata di Riau dan Kepulauan Riau"}]'::jsonb,
            30,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814
tempat wisata/pariwisata Riau dan Kepulauan Riau masuk ke kelas ini
Jangan digunakan untuk tempat wisata/pariwisata Kepulauan Riau saja; kelaskan di 915.9814304'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981411',
            'Geografi Pekanbaru dan Kampar',
            NULL,
            '915.981411 Geografi Pekanbaru dan Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.981411 Geografi Pekanbaru dan Kampar"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981412',
            'Geografi Pelalawan dan Siak',
            NULL,
            '915.981412 Geografi Pelalawan dan Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.981412 Geografi Pelalawan dan Siak"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981413',
            'Geografi Bengkalis dan Kepulauan Meranti',
            NULL,
            '915.981413 Geografi Bengkalis dan Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.981413 Geografi Bengkalis dan Kepulauan Meranti"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981414',
            'Geografi Dumai',
            NULL,
            '915.981414 Geografi Dumai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.981414 Geografi Dumai"}]'::jsonb,
            29,
            'Begitu juga geografi Dumai Barat, Dumai Timur, Bukit Kapur, Sungai Sembilan, Medang Kampai, Dumai Kota, Dumai Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981415',
            'Geografi Indragiri Hulu dan Indragiri Hilir',
            NULL,
            '915.981415 Geografi Indragiri Hulu dan Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":29,"raw_title":"915.981415 Geografi Indragiri Hulu dan Indragiri Hilir"}]'::jsonb,
            29,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981416',
            'Geografi Rokan Hilir dan Rokan Hulu',
            NULL,
            '915.981416 Geografi Rokan Hilir dan Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.981416 Geografi Rokan Hilir dan Rokan Hulu"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981417'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981417',
            'Geografi Kuantan Singingi',
            NULL,
            '915.981417 Geografi Kuantan Singingi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98141' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean,"},{"type":"note","text":"Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau"},{"type":"note","text":"Perjalanan Wisata di Riau dan Kepulauan Riau"},{"type":"note","text":"Perjalanan Wisata di Riau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":30,"raw_title":"915.981417 Geografi Kuantan Singingi"}]'::jsonb,
            30,
            'Begitu juga geografi Kuantan Mudik, Kuantan Tengah, Singingi, Kuantan Hilir, Cerenti, Benai, Gunungtoar, Singingi Hilir, Pangean,
Logas Tanah Darat, Inuman, Hulu Kuantan, Kuantan Hilir Seberang, Sentajo Raya, Pucuk Rantau
Perjalanan Wisata di Riau dan Kepulauan Riau
Perjalanan Wisata di Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981431',
            'Geografi Bintan',
            NULL,
            '915.981431 Geografi Bintan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,"},{"type":"note","text":"Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.981431 Geografi Bintan"}]'::jsonb,
            33,
            'Begitu juga geografi Singkep, Lingga, Senayang, Gunung Kijang, Singkep Barat, Bintan Timur, Bintan Utara, Teluk Bintan, Tambelan,
Telok Sebong, Lingga Utara, Toapaya, Mantang, Bintan Pesisir, Seri Kuala Lobam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981432',
            'Geografi Karimun',
            NULL,
            '915.981432 Geografi Karimun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.981432 Geografi Karimun"}]'::jsonb,
            33,
            'Begitu juga geografi Moro, Kundur, Karimun, Meral, Tebing, Buru, Kundur Utara, Kundur Barat, Durai, Meral Barat, Ungar, Belat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981433',
            'Geografi Natuna',
            NULL,
            '915.981433 Geografi Natuna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,"},{"type":"note","text":"Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,"},{"type":"note","text":"Serasan Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.981433 Geografi Natuna"}]'::jsonb,
            33,
            'Begitu juga geografi Jemaja, Palmatak, Siantan, Midai, Bunguran Barat, Serasan, Bunguran Timur, Bunguran Utara, Subi, Pulau Laut,
Pulau Tiga, Jemaja Timur, Siantan Selatan, Siantan Timur, Bunguran Timur Laut, Bunguran Tengah, Siantan Tengah, Bunguran Selatan,
Serasan Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981434',
            'Geografi Lingga',
            NULL,
            '915.981434 Geografi Lingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.981434 Geografi Lingga"}]'::jsonb,
            34,
            'Begitu juga geografi Singkep, Lingga, Senayang, Singkep Barat, Lingga Utara, Singkep Pesisir, Lingga Timur, Selayar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981435'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981435',
            'Geografi Kepulauan Anambas',
            NULL,
            '915.981435 Geografi Kepulauan Anambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.981435 Geografi Kepulauan Anambas"}]'::jsonb,
            34,
            'Begitu juga geografi Siantan, Palmatak, Siantan Timur, Siantan Selatan, Jemaja Timur, Jemaja, Siantan Tengah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981436'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981436',
            'Geografi Batam',
            NULL,
            '915.981436 Geografi Batam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam"},{"type":"note","text":"Kota, Sagulung, Batu Aji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.981436 Geografi Batam"}]'::jsonb,
            34,
            'Begitu juga geografi Belakang Padang, Batu Ampar, Sekupang, Nongsa, Bulang, Lubuk Baja, Sei Beduk, Galang, Bengkong, Batam
Kota, Sagulung, Batu Aji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981437'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981437',
            'Geografi Tanjungpinang',
            NULL,
            '915.981437 Geografi Tanjungpinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98143' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari"},{"type":"note","text":"Perjalanan Wisata di Kepulauan Riau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":34,"raw_title":"915.981437 Geografi Tanjungpinang"}]'::jsonb,
            34,
            'Begitu juga geografi Tanjungpinang Barat, Tanjungpinang Timur, Tanjungpinang Kota, Bukit Bestari
Perjalanan Wisata di Kepulauan Riau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981504',
            'Perjalanan Wisata di Jambi',
            NULL,
            '915.981504 Perjalanan Wisata di Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Jambi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.981504 Perjalanan Wisata di Jambi"}]'::jsonb,
            37,
            'tempat wisata/pariwisata Jambi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981511',
            'Geografi Kerinci',
            NULL,
            '915.981511 Geografi Kerinci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu"},{"type":"note","text":"Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.981511 Geografi Kerinci"}]'::jsonb,
            35,
            'Begitu juga geografi Gunung Raya, Danau Kerinci, Sitinjau Laut, Air Hangat, Gunung Kerinci, Batang Merangin, Keliling Danau, Kayu
Aro, Air Hangat Timur, Gunung Tujuh, Siulak, Depati Tujuh, Siulak Mukai, Kayu Aro Barat, Bukitkerman, Air Hangat Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981512',
            'Geografi Sungai Penuh',
            NULL,
            '915.981512 Geografi Sungai Penuh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,"},{"type":"note","text":"Sungaibungkal"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981512 Geografi Sungai Penuh"}]'::jsonb,
            36,
            'Begitu juga geografi Sungaipenuh, Pesisir Bukit, Hamparan Rawang, Tanah Kampung, Kumun Debai, Pondok Tinggi, Koto Baru,
Sungaibungkal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981513',
            'Geografi Merangin',
            NULL,
            '915.981513 Geografi Merangin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai, Bangko"},{"type":"note","text":"Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai Tenang,"},{"type":"note","text":"Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981513 Geografi Merangin"}]'::jsonb,
            36,
            'Begitu juga geografi Jangkat, Bangko, Muara Siau, Sungai Manau, Tabir, Pamenang, Tabir Ulu, Tabir Selatan, Lembah Masurai, Bangko
Barat, Nalo Tatan, Batang Masumai, Pamenang Barat, Tabir Ilir, Tabir Timur, Renah Pembarap, Pangkalan Jambu, Sungai Tenang,
Renah Pamenang, Pamenang Selatan, Margo Tabir, Tabir Lintas, Tabir Barat, Tiang Pumpung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981521',
            'Geografi Sarolangun',
            NULL,
            '915.981521 Geografi Sarolangun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan Gedang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981521 Geografi Sarolangun"}]'::jsonb,
            36,
            'Begitu juga geografi Batang Asai, Limun, Sarolangun, Pauh, Pelawan, Mandiangin, Air Hitam, Bathin VIII, Singkut, Cermin Nan Gedang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981522',
            'Geografi Batanghari',
            NULL,
            '915.981522 Geografi Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98152' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981522 Geografi Batanghari"}]'::jsonb,
            36,
            'Begitu juga geografi Mersam, Muara Tembesi, Muara Bulian, Batin XXIV, Pemayung, Maro Sebo Ulu, Bajubang, Maro Sebo Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981531',
            'Geografi Bungo',
            NULL,
            '915.981531 Geografi Bungo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk"},{"type":"note","text":"Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II"},{"type":"note","text":"Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981531 Geografi Bungo"}]'::jsonb,
            36,
            'Begitu juga geografi Tanah Tumbuh, Rantau Pandan, Pasar Muaro Bungo, Jujuhan, Tanah Sepenggal, Pelepat, Limbur Lubuk
Mengkuang, Muko-muko Bathin VII, Pelepat Ilir, Batin II Babeko, Bathin III, Bungo Dani, Rimbo Tengah, Bathin III Ulu, Bathin II
Pelayang, Jujuhan Ilir, Tanah Sepenggal Lintas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981532',
            'Geografi Tebo',
            NULL,
            '915.981532 Geografi Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98153' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai"},{"type":"note","text":"Serumpun. VII Koto Ilir, Muara Tabir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.981532 Geografi Tebo"}]'::jsonb,
            36,
            'Begitu juga geografi Tebo Tengah, Tebo Ilir, Tebo Ulu, Rimbo Bujang, Sumay, VII Koto, Rimbo Ulu, Rimbo Ilir, Tengah Ilir, Serai
Serumpun. VII Koto Ilir, Muara Tabir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981541'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981541',
            'Geografi Kota Jambi',
            NULL,
            '915.981541 Geografi Kota Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.981541 Geografi Kota Jambi"}]'::jsonb,
            37,
            'Begitu juga geografi Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981542'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981542',
            'Geografi Muaro Jambi',
            NULL,
            '915.981542 Geografi Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98154' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar"},{"type":"note","text":"Utara, Bahar Selatan, Taman Rajo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.981542 Geografi Muaro Jambi"}]'::jsonb,
            37,
            'Begitu juga geografi Jambi Luar Kota, Sekernan, Kumpeh, Maro Sebo, Mestong, Kumpeh Ulu, Sungai Bahar, Sungai Gelam, Bahar
Utara, Bahar Selatan, Taman Rajo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981551'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981551',
            'Geografi Tanjung Jabung Barat',
            NULL,
            '915.981551 Geografi Tanjung Jabung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara"},{"type":"note","text":"Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.981551 Geografi Tanjung Jabung Barat"}]'::jsonb,
            37,
            'Begitu juga geografi Tungkal Ulu, Tungkal Ilir, Pengabuan, Betara, Merlung, Tebing Tinggi, Batang Asam, Renah Mendaluh, Muara
Papalik, Seberang Kota, Bram Itam, Kuala Betara, Senyerang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981552'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981552',
            'Geografi Tanjung Jabung Timur',
            NULL,
            '915.981552 Geografi Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98155' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala"},{"type":"note","text":"Jambi, Mendahara Ulu, Geragai, Berbak"},{"type":"note","text":"Perjalanan Wisata di Jambi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.981552 Geografi Tanjung Jabung Timur"}]'::jsonb,
            37,
            'Begitu juga geografi Muara Sabak Timur, Nipah Panjang, Mendahara, Rantau Rasau, Sadu, Dendang, Muara Sabak Barat, Kuala
Jambi, Mendahara Ulu, Geragai, Berbak
Perjalanan Wisata di Jambi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981604',
            'Perjalanan Wisata di Sumatera Selatan dan Bangka Belitung',
            NULL,
            '915.981604 Perjalanan Wisata di Sumatera Selatan dan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja"},{"type":"note","text":"mendapatkan notasi -598196"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.981604 Perjalanan Wisata di Sumatera Selatan dan Bangka Belitung"}]'::jsonb,
            43,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja
mendapatkan notasi -598196'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981611',
            'Geografi Ogan Komering Ulu dan sekitarnya',
            NULL,
            '915.981611 Geografi Ogan Komering Ulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.981611 Geografi Ogan Komering Ulu dan sekitarnya"}]'::jsonb,
            40,
            'Begitu juga geografi Ogan Komering Ulu Timur dan Ogan Komering Ulu Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981612',
            'Geografi Pagar Alam dan sekitarnya',
            NULL,
            '915.981612 Geografi Pagar Alam dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lahat dan Empat Lawang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.981612 Geografi Pagar Alam dan sekitarnya"}]'::jsonb,
            40,
            'Begitu juga geografi Lahat dan Empat Lawang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981613',
            'Geografi Lubuk Linggau dan sekitarnya.',
            NULL,
            '915.981613 Geografi Lubuk Linggau dan sekitarnya.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Musi Rawas dan Musi Rawas Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.981613 Geografi Lubuk Linggau dan sekitarnya."}]'::jsonb,
            41,
            'Begitu juga geografi Musi Rawas dan Musi Rawas Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981614',
            'Geografi Prabumulih dan sekitarnya',
            NULL,
            '915.981614 Geografi Prabumulih dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Muara Enim, Penukal Abab Lematang Ilir"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":41,"raw_title":"915.981614 Geografi Prabumulih dan sekitarnya"}]'::jsonb,
            41,
            'Begitu juga geografi Muara Enim, Penukal Abab Lematang Ilir'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981615'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981615',
            'Geografi Musi Banyuasin',
            NULL,
            '915.981615 Geografi Musi Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,"},{"type":"note","text":"Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.981615 Geografi Musi Banyuasin"}]'::jsonb,
            42,
            'Begitu juga geografi Sekayu, Lais, Sungai Keruh, Batang Hari Leko, Sanga Desa, Babat Toman, Sungai Lilin, Keluang, Bayung Lencir,
Plakat Tinggi, Lalan, Tungkal Jaya, Lawang Wetan, Babat Supat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981616'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981616',
            'Geografi Ogan Ilir dan Palembang',
            NULL,
            '915.981616 Geografi Ogan Ilir dan Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.981616 Geografi Ogan Ilir dan Palembang"}]'::jsonb,
            42,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981617'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981617',
            'Geografi Banyuasin',
            NULL,
            '915.981617 Geografi Banyuasin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti"},{"type":"note","text":"Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga"},{"type":"note","text":"Telang, Air Kumbang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":42,"raw_title":"915.981617 Geografi Banyuasin"}]'::jsonb,
            42,
            'Begitu juga geografi Banyuasin I, Banyuasin II, Banyuasin III, Pulau Rimau, Betung, Rambutan, Muara Padang, Muara Telang, Makarti
Jaya, Talang Kelapa, Rantau Bayur, Tanjung Lago, Muara Sugihan, Air Salek, Tungkal Ilir, Suak Tapeh, Sembawa, Sumber Marga
Telang, Air Kumbang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.98473 … 915.981617] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
