-- ====================================================================
-- Maktabah Elektronik — DDC 635–639 (Sayuran, Bunga, Peternakan & Perikanan) (Bagian 16 dari 24)
-- Total Entri: 120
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.1',
            'Berburu untuk Tujuan Komersial',
            NULL,
            '639.1 Berburu untuk Tujuan Komersial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Memasang perangkap dan jebakan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.1 Berburu untuk Tujuan Komersial"}]'::jsonb,
            24,
            'Memasang perangkap dan jebakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.2',
            'Penangkapan Ikan untuk Tujuan Komersial',
            NULL,
            '639.2 Penangkapan Ikan untuk Tujuan Komersial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk peternakan dan pemeliharaan ikan; kelaskan di 639.31."},{"type":"note","text":"Begitu juga memancing ikan, pemancingan ikan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.2 Penangkapan Ikan untuk Tujuan Komersial"}]'::jsonb,
            24,
            'Jangan digunakan untuk peternakan dan pemeliharaan ikan; kelaskan di 639.31.
Begitu juga memancing ikan, pemancingan ikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.4',
            'Peternakan Moluska',
            NULL,
            '639.4 Peternakan Moluska',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan siput, kerang, tiram, remis, keong, bekicot, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.4 Peternakan Moluska"}]'::jsonb,
            25,
            'Peternakan dan pemeliharaan siput, kerang, tiram, remis, keong, bekicot, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.5',
            'Penangkapan Kepiting, Udang, Lobster',
            NULL,
            '639.5 Penangkapan Kepiting, Udang, Lobster',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.5 Penangkapan Kepiting, Udang, Lobster"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.6',
            'Peternakan Kepiting, Udang, Lobster',
            NULL,
            '639.6 Peternakan Kepiting, Udang, Lobster',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan kepiting, udang,lobster masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.6 Peternakan Kepiting, Udang, Lobster"}]'::jsonb,
            25,
            'Peternakan dan pemeliharaan kepiting, udang,lobster masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.7',
            'Peternakan Hewan Invertebrata',
            NULL,
            '639.7 Peternakan Hewan Invertebrata',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.7 Peternakan Hewan Invertebrata"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.9',
            'Konservasi Sumber-sumber Biologis',
            NULL,
            '639.9 Konservasi Sumber-sumber Biologis',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Konservasi hewan, konservasi hewan liar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.9 Konservasi Sumber-sumber Biologis"}]'::jsonb,
            26,
            'Konservasi hewan, konservasi hewan liar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.31',
            'Peternakan Ikan Air Tawar, Budidaya Ikan Air Tawar',
            NULL,
            '639.31 Peternakan Ikan Air Tawar, Budidaya Ikan Air Tawar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharan ikan di sungai dan danau (ikan nila, ikan mujair, ikan lele, dan lain-lain) masuk ke kelas ini."},{"type":"note","text":"Begitu juga kolam ikan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.31 Peternakan Ikan Air Tawar, Budidaya Ikan Air Tawar"}]'::jsonb,
            25,
            'Peternakan dan pemeliharan ikan di sungai dan danau (ikan nila, ikan mujair, ikan lele, dan lain-lain) masuk ke kelas ini.
Begitu juga kolam ikan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.32',
            'Peternakan Ikan di Air Asin dan Air Payau',
            NULL,
            '639.32 Peternakan Ikan di Air Asin dan Air Payau',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharan ikan di air asin dan air payau (ikan bandeng) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.32 Peternakan Ikan di Air Asin dan Air Payau"}]'::jsonb,
            25,
            'Peternakan dan pemeliharan ikan di air asin dan air payau (ikan bandeng) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.34',
            'Peternakan Ikan di Akuarium, Budidaya Ikan Hias',
            NULL,
            '639.34 Peternakan Ikan di Akuarium, Budidaya Ikan Hias',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharan ikan hias (ikan koi, ikan mas, ikan arwana, dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.34 Peternakan Ikan di Akuarium, Budidaya Ikan Hias"}]'::jsonb,
            25,
            'Peternakan dan pemeliharan ikan hias (ikan koi, ikan mas, ikan arwana, dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.39',
            'Peternakan Reptil',
            NULL,
            '639.39 Peternakan Reptil',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharan ular, buaya, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.39 Peternakan Reptil"}]'::jsonb,
            25,
            'Peternakan dan pemeliharan ular, buaya, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.89',
            'Pemeliharaan Tanaman Laut, Budidaya Tanaman Laut',
            NULL,
            '639.89 Pemeliharaan Tanaman Laut, Budidaya Tanaman Laut',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pemeliharaan ganggang, rumput laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.89 Pemeliharaan Tanaman Laut, Budidaya Tanaman Laut"}]'::jsonb,
            26,
            'Pemeliharaan ganggang, rumput laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.378'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.378',
            'Peternakan Amfibi',
            NULL,
            '639.378 Peternakan Amfibi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '600' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharan katak, kodok masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.378 Peternakan Amfibi"}]'::jsonb,
            25,
            'Peternakan dan pemeliharan katak, kodok masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635',
            'Tanaman Kebun, Hortikultura, Sayur-Mayur, Sayuran, Perkebunan, Teknologi Perkebunan',
            NULL,
            '635 Tanaman Kebun, Hortikultura, Sayur-Mayur, Sayuran, Perkebunan, Teknologi Perkebunan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Hortikultura: ilmu perkebunan, ilmu tentang berkebun."},{"type":"note","text":"Karya komprehensif tentang sayur-mayur dan sayuran, karya interdisipliner tentang tumbuhan perkebunan, karya interdisipliner tentang"},{"type":"note","text":"tanaman perkebunan masuk ke kelas ini."},{"type":"note","text":"Begitu juga berkebun di rumah, kebun rumah, berkebun di truk."},{"type":"exclusion_note","text":"Jangan digunakan untuk berkebun di dalam ruangan; kelaskan di 635.965."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":13,"raw_title":"635 Tanaman Kebun, Hortikultura, Sayur-Mayur, Sayuran, Perkebunan, Teknologi Perkebunan"}]'::jsonb,
            13,
            'Hortikultura: ilmu perkebunan, ilmu tentang berkebun.
Karya komprehensif tentang sayur-mayur dan sayuran, karya interdisipliner tentang tumbuhan perkebunan, karya interdisipliner tentang
tanaman perkebunan masuk ke kelas ini.
Begitu juga berkebun di rumah, kebun rumah, berkebun di truk.
Jangan digunakan untuk berkebun di dalam ruangan; kelaskan di 635.965.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636',
            'Peternakan, Pemeliharaan Hewan, Beternak Hewan',
            NULL,
            '636 Peternakan, Pemeliharaan Hewan, Beternak Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"636 Peternakan, Pemeliharaan Hewan, Beternak Hewan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637',
            'Perusahaan Susu dan Produk yang Berkaitan',
            NULL,
            '637 Perusahaan Susu dan Produk yang Berkaitan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"637 Perusahaan Susu dan Produk yang Berkaitan"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '638'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '638',
            'Pemeliharaan Serangga',
            NULL,
            '638 Pemeliharaan Serangga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '630' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan serangga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"638 Pemeliharaan Serangga"}]'::jsonb,
            23,
            'Peternakan dan pemeliharaan serangga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.11',
            'Berburu Hewan Mamalia',
            NULL,
            '639.11 Berburu Hewan Mamalia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.11 Berburu Hewan Mamalia"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.13',
            'Berburu Hewan Amfibi',
            NULL,
            '639.13 Berburu Hewan Amfibi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Berburu katak, berburu kodok masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk peternakan katak; kelaskan di 639.378."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.13 Berburu Hewan Amfibi"}]'::jsonb,
            24,
            'Berburu katak, berburu kodok masuk ke kelas ini.
Jangan digunakan untuk peternakan katak; kelaskan di 639.378.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.14',
            'Berburu Reptil',
            NULL,
            '639.14 Berburu Reptil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Berburu ular, berburu buaya masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk peternakan reptil; kelaskan di 639.39."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.14 Berburu Reptil"}]'::jsonb,
            24,
            'Berburu ular, berburu buaya masuk ke kelas ini.
Jangan digunakan untuk peternakan reptil; kelaskan di 639.39.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.21',
            'Penangkapan Ikan di Sungai dan Danau',
            NULL,
            '639.21 Penangkapan Ikan di Sungai dan Danau',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Memancing di sungai dan danau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.21 Penangkapan Ikan di Sungai dan Danau"}]'::jsonb,
            24,
            'Memancing di sungai dan danau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.23',
            'Penangkapan Ikan di Laut',
            NULL,
            '639.23 Penangkapan Ikan di Laut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Memancing di laut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.23 Penangkapan Ikan di Laut"}]'::jsonb,
            24,
            'Memancing di laut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.28',
            'Penangkapan Ikan Paus',
            NULL,
            '639.28 Penangkapan Ikan Paus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.28 Penangkapan Ikan Paus"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.29',
            'Penangkapan Anjing Laut',
            NULL,
            '639.29 Penangkapan Anjing Laut',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan Hewan Tertentu"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":25,"raw_title":"639.29 Penangkapan Anjing Laut"}]'::jsonb,
            25,
            'Peternakan Hewan Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.75',
            'Peternakan Cacing, Budidaya Cacing',
            NULL,
            '639.75 Peternakan Cacing, Budidaya Cacing',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.75 Peternakan Cacing, Budidaya Cacing"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.92',
            'Peningkatan Habitat Hewan, Peningkatan Habitat Binatang',
            NULL,
            '639.92 Peningkatan Habitat Hewan, Peningkatan Habitat Binatang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.92 Peningkatan Habitat Hewan, Peningkatan Habitat Binatang"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.93',
            'Pengendalian Populasi Hewan, Pengendalian Populasi Binatang',
            NULL,
            '639.93 Pengendalian Populasi Hewan, Pengendalian Populasi Binatang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.93 Pengendalian Populasi Hewan, Pengendalian Populasi Binatang"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.99',
            'Konservasi Tumbuhan, Konservasi Tanaman',
            NULL,
            '639.99 Konservasi Tumbuhan, Konservasi Tanaman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":26,"raw_title":"639.99 Konservasi Tumbuhan, Konservasi Tanaman"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.1092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.1092',
            'Pemburu',
            NULL,
            '639.1092 Pemburu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.1092 Pemburu"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '639.2092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '639.2092',
            'Nelayan',
            NULL,
            '639.2092 Nelayan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '639.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":24,"raw_title":"639.2092 Nelayan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.01',
            'Filsafat dan Teori Ilmu Perkebunan',
            NULL,
            '635.01 Filsafat dan Teori Ilmu Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.01 Filsafat dan Teori Ilmu Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.1',
            'Tanaman yang Akarnya Dapat Dimakan, Tumbuhan yang Akarnya Dapat Dimakan',
            NULL,
            '635.1 Tanaman yang Akarnya Dapat Dimakan, Tumbuhan yang Akarnya Dapat Dimakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Bit, wortel, lobak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.1 Tanaman yang Akarnya Dapat Dimakan, Tumbuhan yang Akarnya Dapat Dimakan"}]'::jsonb,
            15,
            'Bit, wortel, lobak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.01 - 635.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.01 - 635.09',
            'Subdivisi Standar dari Perkebunan',
            NULL,
            '635.01 - 635.09 Subdivisi Standar dari Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.01 - 635.09 Subdivisi Standar dari Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.02',
            'Aneka Ragam dan Prinsip Ilmiah tentang perkebunan',
            NULL,
            '635.02 Aneka Ragam dan Prinsip Ilmiah tentang perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tabulasi dan ilustrasi perkebunan, pengolahan dan analisa data perkebunan masuk ke kelas ini."},{"type":"note","text":"Begitu juga proses proses komputerisasi perkebunan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.02 Aneka Ragam dan Prinsip Ilmiah tentang perkebunan"}]'::jsonb,
            14,
            'Tabulasi dan ilustrasi perkebunan, pengolahan dan analisa data perkebunan masuk ke kelas ini.
Begitu juga proses proses komputerisasi perkebunan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.2',
            'Umbi-umbian yang Dapat Dimakan',
            NULL,
            '635.2 Umbi-umbian yang Dapat Dimakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kentang, bawang, ketela, singkong, ubi kayu, ubi jalar, bengkuang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.2 Umbi-umbian yang Dapat Dimakan"}]'::jsonb,
            15,
            'Kentang, bawang, ketela, singkong, ubi kayu, ubi jalar, bengkuang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.03',
            'Kamus Perkebunan, Ensiklopedia Perkebunan, Konkordans Perkebunan',
            NULL,
            '635.03 Kamus Perkebunan, Ensiklopedia Perkebunan, Konkordans Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.03 Kamus Perkebunan, Ensiklopedia Perkebunan, Konkordans Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.3',
            'Daun-daunan, Tangkai yang Dapat Dimakan',
            NULL,
            '635.3 Daun-daunan, Tangkai yang Dapat Dimakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Asparagus, kubis, blumkol, bunga kol, brokoli, taoge, kecambah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.3 Daun-daunan, Tangkai yang Dapat Dimakan"}]'::jsonb,
            15,
            'Asparagus, kubis, blumkol, bunga kol, brokoli, taoge, kecambah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.4',
            'Sayuran Hijau',
            NULL,
            '635.4 Sayuran Hijau',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Bayam, sawi, kangkung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.4 Sayuran Hijau"}]'::jsonb,
            15,
            'Bayam, sawi, kangkung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.05',
            'Terbitan Berseri Perkebunan, Terbitan Berkala Perkebunan',
            NULL,
            '635.05 Terbitan Berseri Perkebunan, Terbitan Berkala Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Majalah perkebunan, jurnal perkebunan, buletin perkebunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.05 Terbitan Berseri Perkebunan, Terbitan Berkala Perkebunan"}]'::jsonb,
            14,
            'Majalah perkebunan, jurnal perkebunan, buletin perkebunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.5',
            'Sayuran Selada, Seledri',
            NULL,
            '635.5 Sayuran Selada, Seledri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tanaman salad, kebun sayuran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.5 Sayuran Selada, Seledri"}]'::jsonb,
            15,
            'Tanaman salad, kebun sayuran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.06',
            'Organisasi dan Manajemen Perkebunan',
            NULL,
            '635.06 Organisasi dan Manajemen Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.06 Organisasi dan Manajemen Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.6',
            'Tanaman Kebun yang Dapat Dimakan, Tumbuhan Kebun yang Dapat Dimakan',
            NULL,
            '635.6 Tanaman Kebun yang Dapat Dimakan, Tumbuhan Kebun yang Dapat Dimakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Melon, semangka, mentimun, tomat, labu, blewah, cabai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.6 Tanaman Kebun yang Dapat Dimakan, Tumbuhan Kebun yang Dapat Dimakan"}]'::jsonb,
            15,
            'Melon, semangka, mentimun, tomat, labu, blewah, cabai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.07',
            'Pendidikan Perkebunan, Pelatihan Perkebunan',
            NULL,
            '635.07 Pendidikan Perkebunan, Pelatihan Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penyuluhan perkebunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.07 Pendidikan Perkebunan, Pelatihan Perkebunan"}]'::jsonb,
            14,
            'Penyuluhan perkebunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.7',
            'Tanaman untuk Bumbu dan Tanaman Jamu',
            NULL,
            '635.7 Tanaman untuk Bumbu dan Tanaman Jamu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tumbuhan untuk bumbu dan tumbuhan jamu masuk ke kelas ini."},{"type":"note","text":"Begitu juga tanaman herbal, tumbuhan herbal, tanaman obat, tumbuhan obat."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.7 Tanaman untuk Bumbu dan Tanaman Jamu"}]'::jsonb,
            15,
            'Tumbuhan untuk bumbu dan tumbuhan jamu masuk ke kelas ini.
Begitu juga tanaman herbal, tumbuhan herbal, tanaman obat, tumbuhan obat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.8',
            'Cendawan yang Dapat Dimakan',
            NULL,
            '635.8 Cendawan yang Dapat Dimakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Jamur kuping, jamur merang, jamur tiram masuk ke kelas ini."},{"type":"note","text":"Begitu juga penanaman dan budidaya jamur."},{"type":"note","text":"Bunga dan Tanaman Hias, Florikultura"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.8 Cendawan yang Dapat Dimakan"}]'::jsonb,
            16,
            'Jamur kuping, jamur merang, jamur tiram masuk ke kelas ini.
Begitu juga penanaman dan budidaya jamur.
Bunga dan Tanaman Hias, Florikultura'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.09',
            'Sejarah Perkebunan, Lokasi Geografis Tertentu Perkebunan',
            NULL,
            '635.09 Sejarah Perkebunan, Lokasi Geografis Tertentu Perkebunan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: perkebunan di Indonesia 635.09598, sejarah perkebunan di Indonesia 635.09598."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.09 Sejarah Perkebunan, Lokasi Geografis Tertentu Perkebunan"}]'::jsonb,
            14,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: perkebunan di Indonesia 635.09598, sejarah perkebunan di Indonesia 635.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.9',
            'Bunga dan Tanaman Hias, Florikultura',
            NULL,
            '635.9 Bunga dan Tanaman Hias, Florikultura',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Florikultura: ilmu tentang penataan bunga dan tanaman hias, tumbuhan hias."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang bunga; kelaskan di 582.13."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.9 Bunga dan Tanaman Hias, Florikultura"}]'::jsonb,
            16,
            'Florikultura: ilmu tentang penataan bunga dan tanaman hias, tumbuhan hias.
Jangan digunakan untuk karya interdisipliner tentang bunga; kelaskan di 582.13.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.01',
            'Tempat Peternakan dan Pertanian',
            NULL,
            '636.01 Tempat Peternakan dan Pertanian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.01 Tempat Peternakan dan Pertanian"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.1',
            'Kuda, Keledai, Zebra, Kuda Poni',
            NULL,
            '636.1 Kuda, Keledai, Zebra, Kuda Poni',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan kuda, keledei, zebra, kuda poni masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.1 Kuda, Keledai, Zebra, Kuda Poni"}]'::jsonb,
            21,
            'Peternakan dan pemeliharaan kuda, keledei, zebra, kuda poni masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.001 - 636.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.001 - 636.009',
            'Subdivisi Standar dari Peternakan',
            NULL,
            '636.001 - 636.009 Subdivisi Standar dari Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.001 - 636.009 Subdivisi Standar dari Peternakan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.2',
            'Peternakan Sapi dan Lembu',
            NULL,
            '636.2 Peternakan Sapi dan Lembu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan sapi, lembu, sapi perah, kerbau, banteng, bison, unta, llama, rusa, kijang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.2 Peternakan Sapi dan Lembu"}]'::jsonb,
            21,
            'Peternakan dan pemeliharaan sapi, lembu, sapi perah, kerbau, banteng, bison, unta, llama, rusa, kijang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.003',
            'Kamus Peternakan, Ensiklopedia Peternakan, Konkordans Peternakan',
            NULL,
            '636.003 Kamus Peternakan, Ensiklopedia Peternakan, Konkordans Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.003 Kamus Peternakan, Ensiklopedia Peternakan, Konkordans Peternakan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.3',
            'Peternakan Domba, Biri-biri, dan Kambing',
            NULL,
            '636.3 Peternakan Domba, Biri-biri, dan Kambing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan domba, biri-biri, kambing masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.3 Peternakan Domba, Biri-biri, dan Kambing"}]'::jsonb,
            21,
            'Peternakan dan pemeliharaan domba, biri-biri, kambing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.4',
            'Peternakan Babi',
            NULL,
            '636.4 Peternakan Babi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan babi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.4 Peternakan Babi"}]'::jsonb,
            21,
            'Peternakan dan pemeliharaan babi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.005',
            'Terbitan Berseri Peternakan, Terbitan Berkala Peternakan',
            NULL,
            '636.005 Terbitan Berseri Peternakan, Terbitan Berkala Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Majalah peternakan, jurnal peternakan, buletin peternakan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.005 Terbitan Berseri Peternakan, Terbitan Berkala Peternakan"}]'::jsonb,
            19,
            'Majalah peternakan, jurnal peternakan, buletin peternakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.5',
            'Burung Peliharaan, Unggas',
            NULL,
            '636.5 Burung Peliharaan, Unggas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan ayam, kalkun, itik, bebek, angsa, burung merpati, burung dara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.5 Burung Peliharaan, Unggas"}]'::jsonb,
            21,
            'Peternakan dan pemeliharaan ayam, kalkun, itik, bebek, angsa, burung merpati, burung dara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.006',
            'Organisasi dan Manajemen Peternakan',
            NULL,
            '636.006 Organisasi dan Manajemen Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.006 Organisasi dan Manajemen Peternakan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.6',
            'Peternakan Burung Selain Unggas',
            NULL,
            '636.6 Peternakan Burung Selain Unggas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan burung penyayi dan burung hias (burung kutilang, burung kenari, burung kakatua, burung nuri, dan lain-"},{"type":"note","text":"lain) masuk ke kelas ini."},{"type":"note","text":"Peternakan dan pemeliharaan burung elang dan burung rajawali masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.6 Peternakan Burung Selain Unggas"}]'::jsonb,
            22,
            'Peternakan dan pemeliharaan burung penyayi dan burung hias (burung kutilang, burung kenari, burung kakatua, burung nuri, dan lain-
lain) masuk ke kelas ini.
Peternakan dan pemeliharaan burung elang dan burung rajawali masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.007',
            'Pendidikan Peternakan, Pelatihan Peternakan',
            NULL,
            '636.007 Pendidikan Peternakan, Pelatihan Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penyuluhan peternakan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.007 Pendidikan Peternakan, Pelatihan Peternakan"}]'::jsonb,
            19,
            'Penyuluhan peternakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.07',
            'Hewan Ternak, Binatang Ternak',
            NULL,
            '636.07 Hewan Ternak, Binatang Ternak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Hewan ternak yang masih muda, bibit ternak, benih ternak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.07 Hewan Ternak, Binatang Ternak"}]'::jsonb,
            20,
            'Hewan ternak yang masih muda, bibit ternak, benih ternak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.7',
            'Peternakan Anjing, Pemeliharaan Anjing',
            NULL,
            '636.7 Peternakan Anjing, Pemeliharaan Anjing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan anjing hias (pudel, doberman, collie, spaniel, retriever, bulldog, dalmantian, dan lain-lain) masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.7 Peternakan Anjing, Pemeliharaan Anjing"}]'::jsonb,
            22,
            'Peternakan dan pemeliharaan anjing hias (pudel, doberman, collie, spaniel, retriever, bulldog, dalmantian, dan lain-lain) masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08',
            'Topik Tertentu tentang Peternakan',
            NULL,
            '636.08 Topik Tertentu tentang Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Produksi ternak dan hasil peternakan, perawatan hewan ternak, pengelolaan kotoran ternak, pemberian pakan hewan ternak, rumah"},{"type":"note","text":"sakit khusus hewan, kandang, kurungan, pelatihan hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08 Topik Tertentu tentang Peternakan"}]'::jsonb,
            20,
            'Produksi ternak dan hasil peternakan, perawatan hewan ternak, pengelolaan kotoran ternak, pemberian pakan hewan ternak, rumah
sakit khusus hewan, kandang, kurungan, pelatihan hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.8',
            'Peternakan Kucing, Pemeliharaan Kucing',
            NULL,
            '636.8 Peternakan Kucing, Pemeliharaan Kucing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan kucing hias (kucing siam, kucing persia, kucing manx, kucing anggora, dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.8 Peternakan Kucing, Pemeliharaan Kucing"}]'::jsonb,
            22,
            'Peternakan dan pemeliharaan kucing hias (kucing siam, kucing persia, kucing manx, kucing anggora, dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.009',
            'Sejarah Peternakan, Lokasi Geografis Tertentu Peternakan',
            NULL,
            '636.009 Sejarah Peternakan, Lokasi Geografis Tertentu Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: peternakan di Indonesia 636.009598, sejarah peternakan di Indonesia 636.009598."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.009 Sejarah Peternakan, Lokasi Geografis Tertentu Peternakan"}]'::jsonb,
            19,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: peternakan di Indonesia 636.009598, sejarah peternakan di Indonesia 636.009598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.9',
            'Peternakan Hewan Mamalia Lainnya',
            NULL,
            '636.9 Peternakan Hewan Mamalia Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan koala, kanguru, hamster, kelinci, marmut, trewelu masuk ke kelas ini."},{"type":"note","text":"Perusahaan Susu dan Produk yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.9 Peternakan Hewan Mamalia Lainnya"}]'::jsonb,
            22,
            'Peternakan dan pemeliharaan koala, kanguru, hamster, kelinci, marmut, trewelu masuk ke kelas ini.
Perusahaan Susu dan Produk yang Berkaitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.0025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.0025',
            'Direktori Peternakan',
            NULL,
            '636.0025 Direktori Peternakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.0025 Direktori Peternakan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637.1',
            'Produksi Susu',
            NULL,
            '637.1 Produksi Susu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '637' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Susu sapi, susu skim, susu krim, yogurt, selain susu dari sapi (susu kambing, susu unta) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"637.1 Produksi Susu"}]'::jsonb,
            22,
            'Susu sapi, susu skim, susu krim, yogurt, selain susu dari sapi (susu kambing, susu unta) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637.2',
            'Produksi Mentega',
            NULL,
            '637.2 Produksi Mentega',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '637' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"637.2 Produksi Mentega"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637.3',
            'Produksi Keju',
            NULL,
            '637.3 Produksi Keju',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '637' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"637.3 Produksi Keju"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637.4',
            'Produksi Makanan Pencuci Mulut',
            NULL,
            '637.4 Produksi Makanan Pencuci Mulut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '637' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Produksi es krim masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"637.4 Produksi Makanan Pencuci Mulut"}]'::jsonb,
            23,
            'Produksi es krim masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '637.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '637.5',
            'Produksi Telur',
            NULL,
            '637.5 Produksi Telur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '637' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Telur ayam, telur selain ayam (telur bebek, telur burung dara, telur burung puyuh, dan lain-lain) masuk ke kelas ini."},{"type":"note","text":"Pemeliharaan Serangga"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"637.5 Produksi Telur"}]'::jsonb,
            23,
            'Telur ayam, telur selain ayam (telur bebek, telur burung dara, telur burung puyuh, dan lain-lain) masuk ke kelas ini.
Pemeliharaan Serangga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '638.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '638.1',
            'Peternakan Lebah, Apikultur',
            NULL,
            '638.1 Peternakan Lebah, Apikultur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '638' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan lebah madu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"638.1 Peternakan Lebah, Apikultur"}]'::jsonb,
            23,
            'Peternakan dan pemeliharaan lebah madu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '638.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '638.2',
            'Peternakan Ulat Sutera',
            NULL,
            '638.2 Peternakan Ulat Sutera',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '638' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan ulat sutera masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"638.2 Peternakan Ulat Sutera"}]'::jsonb,
            23,
            'Peternakan dan pemeliharaan ulat sutera masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '638.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '638.5',
            'Produksi Serangga Lainnya',
            NULL,
            '638.5 Produksi Serangga Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '638' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan dan pemeliharaan serangga lainnya (jangkrik, semut, kupu-kupu, dan lain-lain) masuk ke kelas ini."},{"type":"note","text":"Berburu, Menangkap Ikan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"638.5 Produksi Serangga Lainnya"}]'::jsonb,
            23,
            'Peternakan dan pemeliharaan serangga lainnya (jangkrik, semut, kupu-kupu, dan lain-lain) masuk ke kelas ini.
Berburu, Menangkap Ikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.021',
            'Statistik Perkebunan',
            NULL,
            '635.021 Statistik Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.021 Statistik Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.025',
            'Direktori Perkebunan',
            NULL,
            '635.025 Direktori Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.02' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.025 Direktori Perkebunan"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.51',
            'Dandelion',
            NULL,
            '635.51 Dandelion',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.51 Dandelion"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.072',
            'Riset Penelitian Perkebunan',
            NULL,
            '635.072 Riset Penelitian Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Eksperimen perkebunan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":14,"raw_title":"635.072 Riset Penelitian Perkebunan"}]'::jsonb,
            14,
            'Eksperimen perkebunan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.91'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.91',
            'Teknik, Alat-alat, Perlengkapan, Bahan-bahan Florikultura',
            NULL,
            '635.91 Teknik, Alat-alat, Perlengkapan, Bahan-bahan Florikultura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.91 Teknik, Alat-alat, Perlengkapan, Bahan-bahan Florikultura"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.092',
            'Ahli Perkebunan',
            NULL,
            '635.092 Ahli Perkebunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Nomor opsional: 926.3 biografi ahli pertanian dan perkebunan."},{"type":"note","text":"Pekebun, florist, ahli taman masuk ke kelas ini."},{"type":"note","text":"Tanaman Kebun yang Dapat Dimakan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":15,"raw_title":"635.092 Ahli Perkebunan"}]'::jsonb,
            15,
            'Nomor opsional: 926.3 biografi ahli pertanian dan perkebunan.
Pekebun, florist, ahli taman masuk ke kelas ini.
Tanaman Kebun yang Dapat Dimakan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.92',
            'Kerusakan, Penyakit, Hama pada Bunga dan Tanaman Hias',
            NULL,
            '635.92 Kerusakan, Penyakit, Hama pada Bunga dan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kerusakan, penyakit, hama pada bunga dan tanaman hias masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.92 Kerusakan, Penyakit, Hama pada Bunga dan Tanaman Hias"}]'::jsonb,
            16,
            'Kerusakan, penyakit, hama pada bunga dan tanaman hias masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93',
            'Pengelompokan Bunga dan Tanaman Hias',
            NULL,
            '635.93 Pengelompokan Bunga dan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pengelompokan bunga dan tumbuhan hias berdasarkan durasi tumbuh, pengelompokan taxonomic/taksonomik, pengelompokan"},{"type":"note","text":"berdasarkan musim berbunga, pengelompokan berdasarkan tempat tumbuh."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.93 Pengelompokan Bunga dan Tanaman Hias"}]'::jsonb,
            16,
            'Pengelompokan bunga dan tumbuhan hias berdasarkan durasi tumbuh, pengelompokan taxonomic/taksonomik, pengelompokan
berdasarkan musim berbunga, pengelompokan berdasarkan tempat tumbuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.94',
            'Pengembangbiakan Bunga dan Tanaman Hias',
            NULL,
            '635.94 Pengembangbiakan Bunga dan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Pengembangbiakan bunga dan tumbuhan hias dari umbi dan akar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.94 Pengembangbiakan Bunga dan Tanaman Hias"}]'::jsonb,
            17,
            'Pengembangbiakan bunga dan tumbuhan hias dari umbi dan akar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.98',
            'Kebun Bunga',
            NULL,
            '635.98 Kebun Bunga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Terrarium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.98 Kebun Bunga"}]'::jsonb,
            18,
            'Terrarium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.951'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.951',
            'Habitat Alami Bunga dan Tanaman Hias',
            NULL,
            '635.951 Habitat Alami Bunga dan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Habitat alami bunga dan tumbuhan hias masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 635.951 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: habitat tanaman hias di Skotlandia 635.951411."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.951 Habitat Alami Bunga dan Tanaman Hias"}]'::jsonb,
            17,
            'Habitat alami bunga dan tumbuhan hias masuk ke kelas ini.
Tambahkan pada nomor dasar 635.951 notasi 4 - 9 dari Tabel 2 .
Contoh: habitat tanaman hias di Skotlandia 635.951411.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.965'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.965',
            'Berkebun di dalam Ruangan',
            NULL,
            '635.965 Berkebun di dalam Ruangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.965 Berkebun di dalam Ruangan"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.967'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.967',
            'Jenis Berkebun Lainnya',
            NULL,
            '635.967 Jenis Berkebun Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Berkebun di balkon, berkebun di atap, berkebun di bebatuan, berkebun di jendela masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.967 Jenis Berkebun Lainnya"}]'::jsonb,
            18,
            'Berkebun di balkon, berkebun di atap, berkebun di bebatuan, berkebun di jendela masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.973'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.973',
            'Bunga Abadi',
            NULL,
            '635.973 Bunga Abadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang everlasting masuk ke kelas ini."},{"type":"note","text":"Begitu juga edelweiss."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.973 Bunga Abadi"}]'::jsonb,
            18,
            'Karya komprehensif tentang everlasting masuk ke kelas ini.
Begitu juga edelweiss.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.977'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.977',
            'Penanaman Pohon',
            NULL,
            '635.977 Penanaman Pohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Hutan kota, jalur hijau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.977 Penanaman Pohon"}]'::jsonb,
            18,
            'Hutan kota, jalur hijau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.986',
            'Berkebun dalam Pot, Bertanam dalam Pot',
            NULL,
            '635.986 Berkebun dalam Pot, Bertanam dalam Pot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Berkebun di dalam kontainer, berkebun di dalam wadah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.986 Berkebun dalam Pot, Bertanam dalam Pot"}]'::jsonb,
            18,
            'Berkebun di dalam kontainer, berkebun di dalam wadah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.987'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.987',
            'Kebun Organik, Berkebun Organik',
            NULL,
            '635.987 Kebun Organik, Berkebun Organik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Peternakan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.987 Kebun Organik, Berkebun Organik"}]'::jsonb,
            18,
            'Peternakan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.9152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.9152',
            'Kebun Pembibitan Bunga dan Tanaman Hias',
            NULL,
            '635.9152 Kebun Pembibitan Bunga dan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.91' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kebun pembibitan bunga dan tumbuhan hias masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.9152 Kebun Pembibitan Bunga dan Tanaman Hias"}]'::jsonb,
            16,
            'Kebun pembibitan bunga dan tumbuhan hias masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.9344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.9344',
            'Anggrek',
            NULL,
            '635.9344 Anggrek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.9344 Anggrek"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.9772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.9772',
            'Tanaman Hias Kerdil, Pohon Mini',
            NULL,
            '635.9772 Tanaman Hias Kerdil, Pohon Mini',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.977' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":18,"raw_title":"635.9772 Tanaman Hias Kerdil, Pohon Mini"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93353'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93353',
            'Bugenvil, Anyelir',
            NULL,
            '635.93353 Bugenvil, Anyelir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.93353 Bugenvil, Anyelir"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93356'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93356',
            'Kaktus',
            NULL,
            '635.93356 Kaktus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":16,"raw_title":"635.93356 Kaktus"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93387'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93387',
            'Melati',
            NULL,
            '635.93387 Melati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.93387 Melati"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93399'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93399',
            'Aster, Dahlia, Bunga Matahari',
            NULL,
            '635.93399 Aster, Dahlia, Bunga Matahari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.93399 Aster, Dahlia, Bunga Matahari"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93434',
            'Daffodil',
            NULL,
            '635.93434 Daffodil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.93434 Daffodil"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.93464'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.93464',
            'Filodendron, Filo',
            NULL,
            '635.93464 Filodendron, Filo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang tanaman dalam ruangan masuk ke kelas ini."},{"type":"note","text":"Begitu juga alokasia, adenium, anthurium, aglaonema/gelombang cinta, caladium/keladi."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.93464 Filodendron, Filo"}]'::jsonb,
            17,
            'Karya komprehensif tentang tanaman dalam ruangan masuk ke kelas ini.
Begitu juga alokasia, adenium, anthurium, aglaonema/gelombang cinta, caladium/keladi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.933734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.933734',
            'Mawar',
            NULL,
            '635.933734 Mawar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.93' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.933734 Mawar"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '635.951598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '635.951598',
            'Habitat Alami Bunga dan Tanaman Hias di Indonesia',
            NULL,
            '635.951598 Habitat Alami Bunga dan Tanaman Hias di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '635.951' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Habitat alami bunga dan tumbuhan hias di Indonesia masuk ke kelas ini."},{"type":"inclusion_note","text":"Termasuk bunga khas Indonesia, tumbuhan hias khas Indonesia, tanaman hias khas Indonesia."},{"type":"note","text":"Tambahkan pada nomor dasar 635.951 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: bunga khas Kota Bandung 635.9515982432, tumbuhan hias khas Kota Malang 635.9515982822, tanaman hias hias Kota"},{"type":"note","text":"Banyuwangi 635.9515982882."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":17,"raw_title":"635.951598 Habitat Alami Bunga dan Tanaman Hias di Indonesia"}]'::jsonb,
            17,
            'Habitat alami bunga dan tumbuhan hias di Indonesia masuk ke kelas ini.
Termasuk bunga khas Indonesia, tumbuhan hias khas Indonesia, tanaman hias khas Indonesia.
Tambahkan pada nomor dasar 635.951 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: bunga khas Kota Bandung 635.9515982432, tumbuhan hias khas Kota Malang 635.9515982822, tanaman hias hias Kota
Banyuwangi 635.9515982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.0072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.0072',
            'Riset Penelitian Peternakan',
            NULL,
            '636.0072 Riset Penelitian Peternakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.007' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Eksperimen peternakan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.0072 Riset Penelitian Peternakan"}]'::jsonb,
            19,
            'Eksperimen peternakan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.089'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.089',
            'Ilmu Kedokteran Hewan',
            NULL,
            '636.089 Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang ilmu kedokteran hewan masuk ke kelas ini."},{"type":"note","text":"Begitu juga pencegahan, pengobatan, dan pembedahan hewan."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.089 Ilmu Kedokteran Hewan"}]'::jsonb,
            20,
            'Karya komprehensif tentang ilmu kedokteran hewan masuk ke kelas ini.
Begitu juga pencegahan, pengobatan, dan pembedahan hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.0092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.0092',
            'Ahli Peternakan, Peternak',
            NULL,
            '636.0092 Ahli Peternakan, Peternak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.009' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Topik Umum tentang Peternakan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":19,"raw_title":"636.0092 Ahli Peternakan, Peternak"}]'::jsonb,
            19,
            'Topik Umum tentang Peternakan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.0832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.0832',
            'Penyelamatan Hewan, Penyelamatan Binatang',
            NULL,
            '636.0832 Penyelamatan Hewan, Penyelamatan Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.0832 Penyelamatan Hewan, Penyelamatan Binatang"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.0887'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.0887',
            'Hewan Peliharaan, Binatang Peliharaan',
            NULL,
            '636.0887 Hewan Peliharaan, Binatang Peliharaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.0887 Hewan Peliharaan, Binatang Peliharaan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.01092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.01092',
            'Pengusaha Peternakan',
            NULL,
            '636.01092 Pengusaha Peternakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.01092 Pengusaha Peternakan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.5142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.5142',
            'Peternakan Hewan Petelur, Peternakan Binatang Petelur',
            NULL,
            '636.5142 Peternakan Hewan Petelur, Peternakan Binatang Petelur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk produksi telur; kelaskan di 637.5."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.5142 Peternakan Hewan Petelur, Peternakan Binatang Petelur"}]'::jsonb,
            22,
            'Jangan digunakan untuk produksi telur; kelaskan di 637.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08245',
            'Inseminasi Buatan',
            NULL,
            '636.08245 Inseminasi Buatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Kawin suntik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08245 Inseminasi Buatan"}]'::jsonb,
            20,
            'Kawin suntik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08901',
            'Filsafat dan Teori Ilmu Kedokteran Hewan',
            NULL,
            '636.08901 Filsafat dan Teori Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08901 Filsafat dan Teori Ilmu Kedokteran Hewan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08902',
            'Aneka Ragam tentang Ilmu Kedokteran Hewan',
            NULL,
            '636.08902 Aneka Ragam tentang Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08902 Aneka Ragam tentang Ilmu Kedokteran Hewan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08903',
            'Kamus Ilmu Kedokteran Hewan, Ensiklopedia Ilmu Kedokteran Hewan, Konkordans Ilmu Kedokteran Hewan',
            NULL,
            '636.08903 Kamus Ilmu Kedokteran Hewan, Ensiklopedia Ilmu Kedokteran Hewan, Konkordans Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08903 Kamus Ilmu Kedokteran Hewan, Ensiklopedia Ilmu Kedokteran Hewan, Konkordans Ilmu Kedokteran Hewan"}]'::jsonb,
            20,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08905',
            'Terbitan Berseri Ilmu Kedokteran Hewan, Terbitan Berkala Ilmu Kedokteran Hewan',
            NULL,
            '636.08905 Terbitan Berseri Ilmu Kedokteran Hewan, Terbitan Berkala Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Majalah ilmu kedokteran hewan, jurnal ilmu kedokteran hewan, buletin ilmu kedokteran hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":20,"raw_title":"636.08905 Terbitan Berseri Ilmu Kedokteran Hewan, Terbitan Berkala Ilmu Kedokteran Hewan"}]'::jsonb,
            20,
            'Majalah ilmu kedokteran hewan, jurnal ilmu kedokteran hewan, buletin ilmu kedokteran hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08907'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08907',
            'Pendidikan Ilmu Kedokteran Hewan, Pelatihan Ilmu Kedokteran Hewan',
            NULL,
            '636.08907 Pendidikan Ilmu Kedokteran Hewan, Pelatihan Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Penyuluhan ilmu kedokteran hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.08907 Pendidikan Ilmu Kedokteran Hewan, Pelatihan Ilmu Kedokteran Hewan"}]'::jsonb,
            21,
            'Penyuluhan ilmu kedokteran hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.08909'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.08909',
            'Sejarah Ilmu Kedokteran Hewan',
            NULL,
            '636.08909 Sejarah Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.089' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.08909 Sejarah Ilmu Kedokteran Hewan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.50831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.50831',
            'Rumah Burung, Kandang Burung',
            NULL,
            '636.50831 Rumah Burung, Kandang Burung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":22,"raw_title":"636.50831 Rumah Burung, Kandang Burung"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.089072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.089072',
            'Riset Penelitian Ilmu Kedokteran Hewan',
            NULL,
            '636.089072 Riset Penelitian Ilmu Kedokteran Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08907' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Eksperimen ilmu kedokteran hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.089072 Riset Penelitian Ilmu Kedokteran Hewan"}]'::jsonb,
            21,
            'Eksperimen ilmu kedokteran hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '636.089092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '636.089092',
            'Dokter Hewan',
            NULL,
            '636.089092 Dokter Hewan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '636.08909' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Jenis-jenis Hewan Peliharaan"}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":21,"raw_title":"636.089092 Dokter Hewan"}]'::jsonb,
            21,
            'Jenis-jenis Hewan Peliharaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '638.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '638.16',
            'Produksi Madu',
            NULL,
            '638.16 Produksi Madu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '638.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Pertanian dan Teknologi yang Berkaitan"},{"type":"note","text":"Karya komprehensif tentang madu, manfaat dan khasiat madu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 630-639.pdf","page":23,"raw_title":"638.16 Produksi Madu"}]'::jsonb,
            23,
            'Karya komprehensif tentang madu, manfaat dan khasiat madu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 635–639 (Sayuran, Bunga, Peternakan & Perikanan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
