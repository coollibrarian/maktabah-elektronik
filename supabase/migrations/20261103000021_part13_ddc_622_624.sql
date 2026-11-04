-- ====================================================================
-- Maktabah Elektronik — DDC 622–624 (Teknik Pertambangan, Militer & Rekayasa Sipil) (Bagian 13 dari 24)
-- Total Entri: 122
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622',
            'Penambangan dan Teknik Pertambangan',
            NULL,
            '622 Penambangan dan Teknik Pertambangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622 Penambangan dan Teknik Pertambangan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623',
            'Teknik Militer dan Teknik Nautika',
            NULL,
            '623 Teknik Militer dan Teknik Nautika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik militer dan teknik nautika, atau teknik militer saja masuk ke kelas ini"},{"type":"note","text":"Begitu juga teknologi militer secara umum"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik nautika; kelaskan di nomor 622.8"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623 Teknik Militer dan Teknik Nautika"}]'::jsonb,
            27,
            'teknik militer dan teknik nautika, atau teknik militer saja masuk ke kelas ini
Begitu juga teknologi militer secara umum
Jangan digunakan untuk teknik nautika; kelaskan di nomor 622.8'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624',
            'Teknik Sipil',
            NULL,
            '624 Teknik Sipil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '620' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik konstruksi, teknologi konstruksi masuk ke kelas ini Kelaskan cabang-cabang khusus dari teknik sipil dalam 625 - 629"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"624 Teknik Sipil"}]'::jsonb,
            34,
            'teknik konstruksi, teknologi konstruksi masuk ke kelas ini Kelaskan cabang-cabang khusus dari teknik sipil dalam 625 - 629'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.1',
            'Eksplorasi, Eksploitasi',
            NULL,
            '622.1 Eksplorasi, Eksploitasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"eksplorasi bahan tambang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.1 Eksplorasi, Eksploitasi"}]'::jsonb,
            24,
            'eksplorasi bahan tambang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.2',
            'Teknik Ekskavasi, Teknik Penggalian di Bawah Permukaan Tanah',
            NULL,
            '622.2 Teknik Ekskavasi, Teknik Penggalian di Bawah Permukaan Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik eksplorasi di bawah permukaan tanah masuk ke kelas ini"},{"type":"note","text":"Begitu juga pengeboran, pembuatan terowongan pertambangan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik konstruksi terowongan; kelaskan di nomor 624.193"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.2 Teknik Ekskavasi, Teknik Penggalian di Bawah Permukaan Tanah"}]'::jsonb,
            24,
            'teknik eksplorasi di bawah permukaan tanah masuk ke kelas ini
Begitu juga pengeboran, pembuatan terowongan pertambangan
Jangan digunakan untuk teknik konstruksi terowongan; kelaskan di nomor 624.193'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.3',
            'Jenis Pertambangan Tertentu',
            NULL,
            '622.3 Jenis Pertambangan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik ekstraksi masuk ke kelas ini"},{"type":"note","text":"Begitu juga material/bahan tambang"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.3 Jenis Pertambangan Tertentu"}]'::jsonb,
            25,
            'teknik ekstraksi masuk ke kelas ini
Begitu juga material/bahan tambang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.4',
            'Lingkungan Pertambangan',
            NULL,
            '622.4 Lingkungan Pertambangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pengaturan udara di pertambangan, sistem listrik di pertambangan, sanitasi di pertambangan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.4 Lingkungan Pertambangan"}]'::jsonb,
            26,
            'pengaturan udara di pertambangan, sistem listrik di pertambangan, sanitasi di pertambangan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.5',
            'Drainase Pertambangan',
            NULL,
            '622.5 Drainase Pertambangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pengeringan, pembuangan, pengurasan, penyaluran dan pengaliran air di pertambangan masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik drainase; kelaskan di nomor 627.54"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.5 Drainase Pertambangan"}]'::jsonb,
            26,
            'pengeringan, pembuangan, pengurasan, penyaluran dan pengaliran air di pertambangan masuk ke kelas ini
Jangan digunakan untuk teknik drainase; kelaskan di nomor 627.54'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.6',
            'Sistem Transportasi di Pertambangan',
            NULL,
            '622.6 Sistem Transportasi di Pertambangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sistem pengangkutan bahan tambang dengan kereta api, sistem pengangkutan bahan tambang dengan elevator, sistem pengangkutan"},{"type":"note","text":"bahan tambang dengan kapal, dan lain-lain masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.6 Sistem Transportasi di Pertambangan"}]'::jsonb,
            26,
            'sistem pengangkutan bahan tambang dengan kereta api, sistem pengangkutan bahan tambang dengan elevator, sistem pengangkutan
bahan tambang dengan kapal, dan lain-lain masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.7',
            'Pengolahan Bijih Tambang',
            NULL,
            '622.7 Pengolahan Bijih Tambang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penyaringan dan pemisahan bijih tambang dengan mesin atau listrik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.7 Pengolahan Bijih Tambang"}]'::jsonb,
            26,
            'penyaringan dan pemisahan bijih tambang dengan mesin atau listrik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.8',
            'Keselamatan dan Keamanan di Pertambangan',
            NULL,
            '622.8 Keselamatan dan Keamanan di Pertambangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penanganan semburan gas dan ledakan, operasi penyelamatan di pertambangan masuk ke kelas ini"},{"type":"note","text":"Begitu juga pertambangan liar"},{"type":"note","text":"Teknik Militer dan Teknik Nautika"},{"type":"note","text":"Teknik Militer"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"622.8 Keselamatan dan Keamanan di Pertambangan"}]'::jsonb,
            27,
            'penanganan semburan gas dan ledakan, operasi penyelamatan di pertambangan masuk ke kelas ini
Begitu juga pertambangan liar
Teknik Militer dan Teknik Nautika
Teknik Militer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.1',
            'Teknik Perbentengan',
            NULL,
            '623.1 Teknik Perbentengan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"benteng masuk ke kelas ini"},{"type":"note","text":"Begitu juga bunker"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623.1 Teknik Perbentengan"}]'::jsonb,
            27,
            'benteng masuk ke kelas ini
Begitu juga bunker'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.3',
            'Teknik Pertahanan',
            NULL,
            '623.3 Teknik Pertahanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik pertahanan terhadap invasi, teknik konstruksi perlindungan, teknik membuat jebakan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.3 Teknik Pertahanan"}]'::jsonb,
            28,
            'teknik pertahanan terhadap invasi, teknik konstruksi perlindungan, teknik membuat jebakan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.4',
            'Teknik Persenjataan, Teknologi Senjata',
            NULL,
            '623.4 Teknik Persenjataan, Teknologi Senjata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.4 Teknik Persenjataan, Teknologi Senjata"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.6',
            'Teknologi Transportasi Militer',
            NULL,
            '623.6 Teknologi Transportasi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"transportasi militer menggunakan jalan darat dan jalan kereta api, fasilitas pelabuhan angkatan laut militer, bandar udara militer,"},{"type":"note","text":"jembatan dan terowongan militer masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik terowongan; kelaskan di nomor 624.193"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik jembatan; kelaskan di nomor 624.2 - 624.3"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik jalan raya; kelaskan di nomor 625.7"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik pelabuhan; kelaskan di nomor 627.2"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.6 Teknologi Transportasi Militer"}]'::jsonb,
            29,
            'transportasi militer menggunakan jalan darat dan jalan kereta api, fasilitas pelabuhan angkatan laut militer, bandar udara militer,
jembatan dan terowongan militer masuk ke kelas ini
Jangan digunakan untuk teknik terowongan; kelaskan di nomor 624.193
Jangan digunakan untuk teknik jembatan; kelaskan di nomor 624.2 - 624.3
Jangan digunakan untuk teknik jalan raya; kelaskan di nomor 625.7
Jangan digunakan untuk teknik pelabuhan; kelaskan di nomor 627.2'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.7',
            'Teknik Komunikasi Militer',
            NULL,
            '623.7 Teknik Komunikasi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"intelejen militer, sinyal bendera, heliograf, semaphore, radar dan telepon militer, sistem peringatan serangan udara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.7 Teknik Komunikasi Militer"}]'::jsonb,
            30,
            'intelejen militer, sinyal bendera, heliograf, semaphore, radar dan telepon militer, sistem peringatan serangan udara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8',
            'Teknik Perkapalan, Teknik Nautika, Ilmu Angkatan laut',
            NULL,
            '623.8 Teknik Perkapalan, Teknik Nautika, Ilmu Angkatan laut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik angkatan laut, teknik perkapalan secara umum masuk ke kelas ini"},{"type":"note","text":"Begitu juga karya komprehensif tentang teknologi transportasi air militer"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik kelautan; kelaskan dinomor 623.87"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.8 Teknik Perkapalan, Teknik Nautika, Ilmu Angkatan laut"}]'::jsonb,
            31,
            'teknik angkatan laut, teknik perkapalan secara umum masuk ke kelas ini
Begitu juga karya komprehensif tentang teknologi transportasi air militer
Jangan digunakan untuk teknik kelautan; kelaskan dinomor 623.87'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.26',
            'Teknik Pemasangan Ranjau, Penyapu Ranjau',
            NULL,
            '623.26 Teknik Pemasangan Ranjau, Penyapu Ranjau',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pembersihan ranjau masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623.26 Teknik Pemasangan Ranjau, Penyapu Ranjau"}]'::jsonb,
            27,
            'pembersihan ranjau masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.27',
            'Teknik Peledakan, Teknik Penghancuran',
            NULL,
            '623.27 Teknik Peledakan, Teknik Penghancuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623.27 Teknik Peledakan, Teknik Penghancuran"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.51',
            'Teknik Balistik',
            NULL,
            '623.51 Teknik Balistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"proyektil masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.51 Teknik Balistik"}]'::jsonb,
            29,
            'proyektil masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.55',
            'Teknik Meriam',
            NULL,
            '623.55 Teknik Meriam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"meriam darat, meriam laut, meriam udara masuk ke kelas ini"},{"type":"note","text":"Begitu juga penembakan meriam, pengeboman"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.55 Teknik Meriam"}]'::jsonb,
            29,
            'meriam darat, meriam laut, meriam udara masuk ke kelas ini
Begitu juga penembakan meriam, pengeboman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.82001 - 623.82009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.82001 - 623.82009',
            'Subdivisi Standar dari Teknik Perkapalan ( Tabel 1 )',
            NULL,
            '623.82001 - 623.82009 Subdivisi Standar dari Teknik Perkapalan ( Tabel 1 )',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.82001 - 623.82009 Subdivisi Standar dari Teknik Perkapalan ( Tabel 1 )"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.1',
            'Teknik Struktural dan Teknik Konstruksi Bawah Tanah',
            NULL,
            '624.1 Teknik Struktural dan Teknik Konstruksi Bawah Tanah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik struktural dan teknik konstruksi bawah tanah atau teknik struktural saja masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik konstruksi bawah tanah saja; kelaskan di nomor 624.19"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.1 Teknik Struktural dan Teknik Konstruksi Bawah Tanah"}]'::jsonb,
            35,
            'teknik struktural dan teknik konstruksi bawah tanah atau teknik struktural saja masuk ke kelas ini
Jangan digunakan untuk teknik konstruksi bawah tanah saja; kelaskan di nomor 624.19'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.01 - 624.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.01 - 624.09',
            'Subdivisi Standar dari Teknik Sipil ( Tabel 1 )',
            NULL,
            '624.01 - 624.09 Subdivisi Standar dari Teknik Sipil ( Tabel 1 )',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"624.01 - 624.09 Subdivisi Standar dari Teknik Sipil ( Tabel 1 )"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.2',
            'Teknik Konstruksi Jembatan',
            NULL,
            '624.2 Teknik Konstruksi Jembatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik jembatan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.2 Teknik Konstruksi Jembatan"}]'::jsonb,
            36,
            'teknik jembatan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.03',
            'Kamus Teknik Sipil, Ensiklopedia Teknik Sipil, Konkordans Teknik Sipil',
            NULL,
            '624.03 Kamus Teknik Sipil, Ensiklopedia Teknik Sipil, Konkordans Teknik Sipil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"624.03 Kamus Teknik Sipil, Ensiklopedia Teknik Sipil, Konkordans Teknik Sipil"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.05',
            'Terbitan Berseri Teknik Sipil, Terbitan Berkala Teknik Sipil',
            NULL,
            '624.05 Terbitan Berseri Teknik Sipil, Terbitan Berkala Teknik Sipil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"majalah teknik sipil, jurnal teknik sipil, buletin teknik sipil masuk ke kelas ini"},{"type":"note","text":"Teknik Struktural"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"624.05 Terbitan Berseri Teknik Sipil, Terbitan Berkala Teknik Sipil"}]'::jsonb,
            34,
            'majalah teknik sipil, jurnal teknik sipil, buletin teknik sipil masuk ke kelas ini
Teknik Struktural'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.12',
            'Eksplorasi di Permukaan',
            NULL,
            '622.12 Eksplorasi di Permukaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"prospek biogeokimia, prospek geobotani, prospek geologi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.12 Eksplorasi di Permukaan"}]'::jsonb,
            24,
            'prospek biogeokimia, prospek geobotani, prospek geologi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.13',
            'Pencarian Geokimia',
            NULL,
            '622.13 Pencarian Geokimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.13 Pencarian Geokimia"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.14',
            'Survei Pertambangan',
            NULL,
            '622.14 Survei Pertambangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"survei bahan tambang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.14 Survei Pertambangan"}]'::jsonb,
            24,
            'survei bahan tambang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.15',
            'Prospek Geofisika',
            NULL,
            '622.15 Prospek Geofisika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.15 Prospek Geofisika"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.17',
            'Prospek di Bawah Air',
            NULL,
            '622.17 Prospek di Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.17 Prospek di Bawah Air"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.19',
            'Prospek Harta Karun',
            NULL,
            '622.19 Prospek Harta Karun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pencarian harta karun, pemburuan harta karun masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.19 Prospek Harta Karun"}]'::jsonb,
            24,
            'pencarian harta karun, pemburuan harta karun masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.34',
            'Pertambangan Logam',
            NULL,
            '622.34 Pertambangan Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"tambang bijih besi masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.34 Pertambangan Logam"}]'::jsonb,
            25,
            'tambang bijih besi masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.35',
            'Pertambangan Batu, Tambang Batu',
            NULL,
            '622.35 Pertambangan Batu, Tambang Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.35 Pertambangan Batu, Tambang Batu"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.38',
            'Pertambangan Permata, Tambang Permata',
            NULL,
            '622.38 Pertambangan Permata, Tambang Permata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"tambang intan, tambang berlian, dan permata lainnya masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.38 Pertambangan Permata, Tambang Permata"}]'::jsonb,
            26,
            'tambang intan, tambang berlian, dan permata lainnya masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.292'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.292',
            'Teknik Penggalian di Permukaan Tanah',
            NULL,
            '622.292 Teknik Penggalian di Permukaan Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik eksplorasi di permukaan tanah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":24,"raw_title":"622.292 Teknik Penggalian di Permukaan Tanah"}]'::jsonb,
            24,
            'teknik eksplorasi di permukaan tanah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.295'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.295',
            'Teknik Penggalian di Bawah Air',
            NULL,
            '622.295 Teknik Penggalian di Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik eksplorasi di permukaan tanah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.295 Teknik Penggalian di Bawah Air"}]'::jsonb,
            25,
            'teknik eksplorasi di permukaan tanah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.334'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.334',
            'Pertambangan Batubara, Tambang Batubara',
            NULL,
            '622.334 Pertambangan Batubara, Tambang Batubara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.334 Pertambangan Batubara, Tambang Batubara"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.336'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.336',
            'Pertambangan Grafit, Tambang Grafit',
            NULL,
            '622.336 Pertambangan Grafit, Tambang Grafit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.336 Pertambangan Grafit, Tambang Grafit"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.337'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.337',
            'Pertambangan Aspal, Tambang Aspal',
            NULL,
            '622.337 Pertambangan Aspal, Tambang Aspal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.337 Pertambangan Aspal, Tambang Aspal"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.341',
            'Pertambangan Besi, Tambang Besi',
            NULL,
            '622.341 Pertambangan Besi, Tambang Besi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.341 Pertambangan Besi, Tambang Besi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.342',
            'Pertambangan Logam Mulia, Tambang Logam Mulia',
            NULL,
            '622.342 Pertambangan Logam Mulia, Tambang Logam Mulia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"tambang emas, tambang perak, tambang platinum masuk ke kelas ini"},{"type":"note","text":"Begitu juga tambang tembaga, kuningan, perunggu"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.342 Pertambangan Logam Mulia, Tambang Logam Mulia"}]'::jsonb,
            25,
            'tambang emas, tambang perak, tambang platinum masuk ke kelas ini
Begitu juga tambang tembaga, kuningan, perunggu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.343',
            'Pertambangan Bukan Logam Lainnya',
            NULL,
            '622.343 Pertambangan Bukan Logam Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.343 Pertambangan Bukan Logam Lainnya"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.362',
            'Pertambangan Pasir dan Kerikil, Tambang Pasir dan Kerikil',
            NULL,
            '622.362 Pertambangan Pasir dan Kerikil, Tambang Pasir dan Kerikil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.362 Pertambangan Pasir dan Kerikil, Tambang Pasir dan Kerikil"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.3382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.3382',
            'Pertambangan Minyak Bumi, Tambang Minyak Bumi',
            NULL,
            '622.3382 Pertambangan Minyak Bumi, Tambang Minyak Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.3382 Pertambangan Minyak Bumi, Tambang Minyak Bumi"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.3385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.3385',
            'Ekstraksi Gas Alam',
            NULL,
            '622.3385 Ekstraksi Gas Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"penambangan gas alam, tambang gas alam masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":25,"raw_title":"622.3385 Ekstraksi Gas Alam"}]'::jsonb,
            25,
            'penambangan gas alam, tambang gas alam masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.3668'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.3668',
            'Pertambangan Belerang, Tambang Belerang',
            NULL,
            '622.3668 Pertambangan Belerang, Tambang Belerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.3668 Pertambangan Belerang, Tambang Belerang"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.34926'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.34926',
            'Pertambangan Bauksit, Tambang Bauksit',
            NULL,
            '622.34926 Pertambangan Bauksit, Tambang Bauksit',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.34926 Pertambangan Bauksit, Tambang Bauksit"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '622.34932'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '622.34932',
            'Pertambangan Bijih Uranium, Tambang Uranium',
            NULL,
            '622.34932 Pertambangan Bijih Uranium, Tambang Uranium',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '622.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":26,"raw_title":"622.34932 Pertambangan Bijih Uranium, Tambang Uranium"}]'::jsonb,
            26,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.19',
            'Perbentengan di Lokasi Tertentu',
            NULL,
            '623.19 Perbentengan di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 623.19 notasi 1 - 9 dari Tabel 2"},{"type":"example","text":"Contoh: benteng di Prancis 623.1944"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623.19 Perbentengan di Lokasi Tertentu"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 623.19 notasi 1 - 9 dari Tabel 2
Contoh: benteng di Prancis 623.1944'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.41',
            'Teknik Artileri',
            NULL,
            '623.41 Teknik Artileri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"artileri darat, artileri laut, artileri udara masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.41 Teknik Artileri"}]'::jsonb,
            28,
            'artileri darat, artileri laut, artileri udara masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.42',
            'Artileri Khusus',
            NULL,
            '623.42 Artileri Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kanon, howizer, peluncur roket, mortir masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.42 Artileri Khusus"}]'::jsonb,
            28,
            'kanon, howizer, peluncur roket, mortir masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.44',
            'Teknik Senjata Jenis Lainnya',
            NULL,
            '623.44 Teknik Senjata Jenis Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"senjata sandang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.44 Teknik Senjata Jenis Lainnya"}]'::jsonb,
            28,
            'senjata sandang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.45',
            'Teknik Amunisi dan Senjata Perusak Lainnya',
            NULL,
            '623.45 Teknik Amunisi dan Senjata Perusak Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"bom, misil/peluru kendali, granat, ranjau, senjata nuklir, hulu ledak nuklir, bom nuklir, bom atom, dinamit, bahan peledak, nitroglycerin,"},{"type":"note","text":"TNT, detonator, torpedo, peluru, rudal masuk ke kelas ini"},{"type":"note","text":"Begitu juga senjata anti personel"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.45 Teknik Amunisi dan Senjata Perusak Lainnya"}]'::jsonb,
            29,
            'bom, misil/peluru kendali, granat, ranjau, senjata nuklir, hulu ledak nuklir, bom nuklir, bom atom, dinamit, bahan peledak, nitroglycerin,
TNT, detonator, torpedo, peluru, rudal masuk ke kelas ini
Begitu juga senjata anti personel'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.46',
            'Aksesori Persenjataan',
            NULL,
            '623.46 Aksesori Persenjataan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"periskop masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.46 Aksesori Persenjataan"}]'::jsonb,
            29,
            'periskop masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.66',
            'Teknik Penerbangan Militer',
            NULL,
            '623.66 Teknik Penerbangan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik penerbangan; kelaskan di nomor 629.1"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.66 Teknik Penerbangan Militer"}]'::jsonb,
            29,
            'Jangan digunakan untuk teknik penerbangan; kelaskan di nomor 629.1'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.69',
            'Teknik Luar Angkasa Militer',
            NULL,
            '623.69 Teknik Luar Angkasa Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk teknik penerbangan luar angkasa; kelaskan di nomor 629.41"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":29,"raw_title":"623.69 Teknik Luar Angkasa Militer"}]'::jsonb,
            29,
            'Jangan digunakan untuk teknik penerbangan luar angkasa; kelaskan di nomor 629.41'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.71',
            'Teknik Kartografi Militer, Teknik Pembuatan Peta Militer',
            NULL,
            '623.71 Teknik Kartografi Militer, Teknik Pembuatan Peta Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.71 Teknik Kartografi Militer, Teknik Pembuatan Peta Militer"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.74',
            'Teknik Kendaraan Militer, Teknologi Kendaraan Militer',
            NULL,
            '623.74 Teknik Kendaraan Militer, Teknologi Kendaraan Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk kendaraan tempur militer; kelaskan di nomor 623.747"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.74 Teknik Kendaraan Militer, Teknologi Kendaraan Militer"}]'::jsonb,
            30,
            'Jangan digunakan untuk kendaraan tempur militer; kelaskan di nomor 623.747'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.81',
            'Desain Angkatan Laut',
            NULL,
            '623.81 Desain Angkatan Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.81 Desain Angkatan Laut"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.82',
            'Kapal Laut',
            NULL,
            '623.82 Kapal Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"karya komprehensif tentang kapal laut masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.82 Kapal Laut"}]'::jsonb,
            31,
            'karya komprehensif tentang kapal laut masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.83',
            'Galangan Kapal',
            NULL,
            '623.83 Galangan Kapal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.83 Galangan Kapal"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.84',
            'Analisis Kapal dan Desain Kapal',
            NULL,
            '623.84 Analisis Kapal dan Desain Kapal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"perancangan, perakitan, konstruksi, dan perawatan kapal masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.84 Analisis Kapal dan Desain Kapal"}]'::jsonb,
            33,
            'perancangan, perakitan, konstruksi, dan perawatan kapal masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.85',
            'Teknik Sistem Perkapalan',
            NULL,
            '623.85 Teknik Sistem Perkapalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"sistem kelistrikan perkapalan, sistem pendingin perkapalan, sistem sanitasi perkapalan, sistem komunikasi perkapalan masuk ke kelas"},{"type":"note","text":"ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.85 Teknik Sistem Perkapalan"}]'::jsonb,
            33,
            'sistem kelistrikan perkapalan, sistem pendingin perkapalan, sistem sanitasi perkapalan, sistem komunikasi perkapalan masuk ke kelas
ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.86',
            'Peralatan dan Perlengkapan Kapal',
            NULL,
            '623.86 Peralatan dan Perlengkapan Kapal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"jangkar, dayung, rantai kapal masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.86 Peralatan dan Perlengkapan Kapal"}]'::jsonb,
            33,
            'jangkar, dayung, rantai kapal masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.87',
            'Teknik Kelautan, Teknologi Kelautan',
            NULL,
            '623.87 Teknik Kelautan, Teknologi Kelautan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik pelayaran, ilmu pelayaran, ilmu bahari masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.87 Teknik Kelautan, Teknologi Kelautan"}]'::jsonb,
            33,
            'teknik pelayaran, ilmu pelayaran, ilmu bahari masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.88',
            'Keahlian Berlayar',
            NULL,
            '623.88 Keahlian Berlayar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"keahlian mengemudikan kapal masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"623.88 Keahlian Berlayar"}]'::jsonb,
            34,
            'keahlian mengemudikan kapal masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.89',
            'Navigasi Kelautan, Navigasi Laut',
            NULL,
            '623.89 Navigasi Kelautan, Navigasi Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"navigasi kapal, penentuan arah kapal masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang teknik navigasi; kelaskan di nomor 629.045"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"623.89 Navigasi Kelautan, Navigasi Laut"}]'::jsonb,
            34,
            'navigasi kapal, penentuan arah kapal masuk ke kelas ini
Jangan digunakan untuk karya komprehensif tentang teknik navigasi; kelaskan di nomor 629.045'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.441',
            'Senjata Sandang Bukan Senjata Api',
            NULL,
            '623.441 Senjata Sandang Bukan Senjata Api',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik senjata bukan senjata api masuk ke kelas ini"},{"type":"note","text":"Begitu juga baju besi, panah, bayonet, crossbow, ketapel, pisau perang, pedang, tomahawk"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.441 Senjata Sandang Bukan Senjata Api"}]'::jsonb,
            28,
            'teknik senjata bukan senjata api masuk ke kelas ini
Begitu juga baju besi, panah, bayonet, crossbow, ketapel, pisau perang, pedang, tomahawk'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.442',
            'Senjata Api Portable, Senjata Api Sandang',
            NULL,
            '623.442 Senjata Api Portable, Senjata Api Sandang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik senjata api, senjata api otomatis masuk ke kelas ini"},{"type":"note","text":"Begitu juga senapan, senapan mesin, basoka, karabin"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.442 Senjata Api Portable, Senjata Api Sandang"}]'::jsonb,
            28,
            'teknik senjata api, senjata api otomatis masuk ke kelas ini
Begitu juga senapan, senapan mesin, basoka, karabin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.443',
            'Senjata Genggam',
            NULL,
            '623.443 Senjata Genggam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pistol, revolver masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.443 Senjata Genggam"}]'::jsonb,
            28,
            'pistol, revolver masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.445',
            'Senjata Kimia',
            NULL,
            '623.445 Senjata Kimia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"senjata laser, senjata ultrasonik masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":28,"raw_title":"623.445 Senjata Kimia"}]'::jsonb,
            28,
            'senjata laser, senjata ultrasonik masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.743',
            'Teknik Balon Udara Berkemudi',
            NULL,
            '623.743 Teknik Balon Udara Berkemudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi balon udara berkemudi militer masuk ke kelas ini"},{"type":"note","text":"Begitu juga zeppelin"},{"type":"exclusion_note","text":"Jangan digunakan untuk balon udara non militer; kelaskan di kelas 629.13324"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.743 Teknik Balon Udara Berkemudi"}]'::jsonb,
            30,
            'teknologi balon udara berkemudi militer masuk ke kelas ini
Begitu juga zeppelin
Jangan digunakan untuk balon udara non militer; kelaskan di kelas 629.13324'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.746'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.746',
            'Teknik Pesawat Terbang MIliter, Karya Komprehensif tentang Pesawat Udara Militer',
            NULL,
            '623.746 Teknik Pesawat Terbang MIliter, Karya Komprehensif tentang Pesawat Udara Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi pesawat terbang militer masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk pesawat terbang non militer; kelaskan di kelas 629.13334"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.746 Teknik Pesawat Terbang MIliter, Karya Komprehensif tentang Pesawat Udara Militer"}]'::jsonb,
            30,
            'teknologi pesawat terbang militer masuk ke kelas ini
Jangan digunakan untuk pesawat terbang non militer; kelaskan di kelas 629.13334'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.747'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.747',
            'Kendaraan Tempur Militer',
            NULL,
            '623.747 Kendaraan Tempur Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.74' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk kapal tempur; kelaskan di nomor 623.8252"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.747 Kendaraan Tempur Militer"}]'::jsonb,
            31,
            'Jangan digunakan untuk kapal tempur; kelaskan di nomor 623.8252'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.821',
            'Kapal Kuno, Kapal Abad Pertengahan',
            NULL,
            '623.821 Kapal Kuno, Kapal Abad Pertengahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.821 Kapal Kuno, Kapal Abad Pertengahan"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.822',
            'Kapal Layar Modern',
            NULL,
            '623.822 Kapal Layar Modern',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"yacht masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.822 Kapal Layar Modern"}]'::jsonb,
            32,
            'yacht masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.823',
            'Kapal Bertenaga Kecil dan Sedang',
            NULL,
            '623.823 Kapal Bertenaga Kecil dan Sedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kapal boat, speedboats, motor yatchs, kapal tunda, kapal ferri, kapal layar bermotor, kapal bermesin tempel masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.823 Kapal Bertenaga Kecil dan Sedang"}]'::jsonb,
            32,
            'kapal boat, speedboats, motor yatchs, kapal tunda, kapal ferri, kapal layar bermotor, kapal bermesin tempel masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.824',
            'Kapal Bertenaga Besar',
            NULL,
            '623.824 Kapal Bertenaga Besar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kapal penumpang, kapal tanker masuk ke kelas ini"},{"type":"note","text":"Begitu juga kapal pesiar"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.824 Kapal Bertenaga Besar"}]'::jsonb,
            32,
            'kapal penumpang, kapal tanker masuk ke kelas ini
Begitu juga kapal pesiar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.828',
            'Kapal Bertenaga Lainnya',
            NULL,
            '623.828 Kapal Bertenaga Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kapal pemecah es, kapal nelayan, kapal penangkap ikan masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.828 Kapal Bertenaga Lainnya"}]'::jsonb,
            33,
            'kapal pemecah es, kapal nelayan, kapal penangkap ikan masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.829'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.829',
            'Kapal Bertenaga Tangan',
            NULL,
            '623.829 Kapal Bertenaga Tangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"kapal layar, sekoci, perahu, sampan, kano, rakit, gondola masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.829 Kapal Bertenaga Tangan"}]'::jsonb,
            33,
            'kapal layar, sekoci, perahu, sampan, kano, rakit, gondola masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.888'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.888',
            'Teknologi Keamanan Lautan',
            NULL,
            '623.888 Teknologi Keamanan Lautan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"pelampung penyelamat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"623.888 Teknologi Keamanan Lautan"}]'::jsonb,
            34,
            'pelampung penyelamat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.892',
            'Geonavigasi',
            NULL,
            '623.892 Geonavigasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"623.892 Geonavigasi"}]'::jsonb,
            34,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.893',
            'Peralatan Geonavigasi',
            NULL,
            '623.893 Peralatan Geonavigasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.89' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"mercusuar, menara laut masuk ke kelas ini"},{"type":"note","text":"Teknik Sipil"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":34,"raw_title":"623.893 Peralatan Geonavigasi"}]'::jsonb,
            34,
            'mercusuar, menara laut masuk ke kelas ini
Teknik Sipil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.7463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.7463',
            'Pesawat Pengebom',
            NULL,
            '623.7463 Pesawat Pengebom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.7463 Pesawat Pengebom"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.7464'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.7464',
            'Pesawat Tempur',
            NULL,
            '623.7464 Pesawat Tempur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"exclusion_note","text":"Jangan digunakan untuk pesawat terbang non militer; kelaskan di kelas 629.13334"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.7464 Pesawat Tempur"}]'::jsonb,
            30,
            'Jangan digunakan untuk pesawat terbang non militer; kelaskan di kelas 629.13334'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.7465'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.7465',
            'Pesawat Kargo Militer dan Pesawat Personel Militer',
            NULL,
            '623.7465 Pesawat Kargo Militer dan Pesawat Personel Militer',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.7465 Pesawat Kargo Militer dan Pesawat Personel Militer"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.7469'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.7469',
            'Drone',
            NULL,
            '623.7469 Drone',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":30,"raw_title":"623.7469 Drone"}]'::jsonb,
            30,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8201'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8201',
            'Model Kapal, Miniatur Kapal',
            NULL,
            '623.8201 Model Kapal, Miniatur Kapal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"prototype kapal, prototipe kapal masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8201 Model Kapal, Miniatur Kapal"}]'::jsonb,
            32,
            'prototype kapal, prototipe kapal masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8203'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8203',
            'Kapal Layar',
            NULL,
            '623.8203 Kapal Layar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8203 Kapal Layar"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8204',
            'Hydrofoil, Kapal Uap',
            NULL,
            '623.8204 Hydrofoil, Kapal Uap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8204 Hydrofoil, Kapal Uap"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8251',
            'Kendaraan Tempur Laut',
            NULL,
            '623.8251 Kendaraan Tempur Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8251 Kendaraan Tempur Laut"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8252',
            'Kapal Tempur',
            NULL,
            '623.8252 Kapal Tempur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8252 Kapal Tempur"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8253'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8253',
            'Kapal Penjelajah',
            NULL,
            '623.8253 Kapal Penjelajah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8253 Kapal Penjelajah"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8254'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8254',
            'Kapal Perusak',
            NULL,
            '623.8254 Kapal Perusak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":32,"raw_title":"623.8254 Kapal Perusak"}]'::jsonb,
            32,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8255'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8255',
            'Kapal Induk',
            NULL,
            '623.8255 Kapal Induk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.8255 Kapal Induk"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8257'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8257',
            'Kapal Selam',
            NULL,
            '623.8257 Kapal Selam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.8257 Kapal Selam"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.8258'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.8258',
            'Kapal Torpedo',
            NULL,
            '623.8258 Kapal Torpedo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":33,"raw_title":"623.8258 Kapal Torpedo"}]'::jsonb,
            33,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.19598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.19598',
            'Benteng di Indonesia',
            NULL,
            '623.19598 Benteng di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"Tambahkan pada nomor dasar 623.19 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci"},{"type":"example","text":"Contoh: benteng Fort Rotterdam di kota Makassar 623.195984771"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":27,"raw_title":"623.19598 Benteng di Indonesia"}]'::jsonb,
            27,
            'Tambahkan pada nomor dasar 623.19 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci
Contoh: benteng Fort Rotterdam di kota Makassar 623.195984771'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.74752'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.74752',
            'Teknik Tank',
            NULL,
            '623.74752 Teknik Tank',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknologi tank, tank tempur masuk ke kelas ini"},{"type":"note","text":"Begitu juga panser"},{"type":"note","text":"Teknik Nautika"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.74752 Teknik Tank"}]'::jsonb,
            31,
            'teknologi tank, tank tempur masuk ke kelas ini
Begitu juga panser
Teknik Nautika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.82001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.82001',
            'Filsafat dan Teori Teknik Perkapalan',
            NULL,
            '623.82001 Filsafat dan Teori Teknik Perkapalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.82001 Filsafat dan Teori Teknik Perkapalan"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.82003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.82003',
            'Kamus Teknik Perkapalan, Ensiklopedia Teknik Perkapalan, Konkordans Teknik Perkapalan',
            NULL,
            '623.82003 Kamus Teknik Perkapalan, Ensiklopedia Teknik Perkapalan, Konkordans Teknik Perkapalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.82003 Kamus Teknik Perkapalan, Ensiklopedia Teknik Perkapalan, Konkordans Teknik Perkapalan"}]'::jsonb,
            31,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '623.82005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '623.82005',
            'Terbitan Berseri Teknik Perkapalan, Terbitan Berkala Teknik Perkapalan',
            NULL,
            '623.82005 Terbitan Berseri Teknik Perkapalan, Terbitan Berkala Teknik Perkapalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '623.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"majalah teknik perkapalan, jurnal teknik perkapalan, buletin teknik perkapalan masuk ke kelas ini"},{"type":"note","text":"Tipe-tipe Kapal"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":31,"raw_title":"623.82005 Terbitan Berseri Teknik Perkapalan, Terbitan Berkala Teknik Perkapalan"}]'::jsonb,
            31,
            'majalah teknik perkapalan, jurnal teknik perkapalan, buletin teknik perkapalan masuk ke kelas ini
Tipe-tipe Kapal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.15',
            'Teknik Dasar, Teknik Pondasi',
            NULL,
            '624.15 Teknik Dasar, Teknik Pondasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.15 Teknik Dasar, Teknik Pondasi"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.17',
            'Analisis Struktur dan Desain Struktur',
            NULL,
            '624.17 Analisis Struktur dan Desain Struktur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.17 Analisis Struktur dan Desain Struktur"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.18',
            'Desain Material, Konstruksi Material',
            NULL,
            '624.18 Desain Material, Konstruksi Material',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.18 Desain Material, Konstruksi Material"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.19',
            'Teknik Konstruksi Bawah Tanah',
            NULL,
            '624.19 Teknik Konstruksi Bawah Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik bawah tanah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.19 Teknik Konstruksi Bawah Tanah"}]'::jsonb,
            35,
            'teknik bawah tanah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.21',
            'Teknik Konstruksi Jembatan Balok',
            NULL,
            '624.21 Teknik Konstruksi Jembatan Balok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"jembatan bentang, jembatan bertiang, jembatan tubular, jembatan berpenopang, jembatan bertingkat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.21 Teknik Konstruksi Jembatan Balok"}]'::jsonb,
            36,
            'jembatan bentang, jembatan bertiang, jembatan tubular, jembatan berpenopang, jembatan bertingkat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.22',
            'Teknik Konstruksi Jembatan Lengkung',
            NULL,
            '624.22 Teknik Konstruksi Jembatan Lengkung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.22 Teknik Konstruksi Jembatan Lengkung"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.23',
            'Teknik Konstruksi Jembatan Gantung',
            NULL,
            '624.23 Teknik Konstruksi Jembatan Gantung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.23 Teknik Konstruksi Jembatan Gantung"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.24',
            'Teknik Konstruksi Jembatan Berpindah',
            NULL,
            '624.24 Teknik Konstruksi Jembatan Berpindah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.24 Teknik Konstruksi Jembatan Berpindah"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.25',
            'Analisis Jembatan dan Desain Jembatan',
            NULL,
            '624.25 Analisis Jembatan dan Desain Jembatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"daya tampung jembatan, daya tahan jembatan, daya beban jembatan, kekuatan jembatan, pondasi jembatan masuk ke kelas ini"},{"type":"note","text":"Teknik Jalan Kereta Api dan Teknik Jalan Raya"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.25 Analisis Jembatan dan Desain Jembatan"}]'::jsonb,
            36,
            'daya tampung jembatan, daya tahan jembatan, daya beban jembatan, kekuatan jembatan, pondasi jembatan masuk ke kelas ini
Teknik Jalan Kereta Api dan Teknik Jalan Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.151',
            'Teknik Geologi, Teknologi Geologi',
            NULL,
            '624.151 Teknik Geologi, Teknologi Geologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.15' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.151 Teknik Geologi, Teknologi Geologi"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.176'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.176',
            'Teknik Deformasi, Teknik Tekanan dan Teknik Tegangan',
            NULL,
            '624.176 Teknik Deformasi, Teknik Tekanan dan Teknik Tegangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.17' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.176 Teknik Deformasi, Teknik Tekanan dan Teknik Tegangan"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.192',
            'Teknik Konstruksi Terowongan Gunung',
            NULL,
            '624.192 Teknik Konstruksi Terowongan Gunung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.192 Teknik Konstruksi Terowongan Gunung"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.193'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.193',
            'Teknik Konstruksi Terowongan',
            NULL,
            '624.193 Teknik Konstruksi Terowongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"},{"type":"note","text":"teknik terowongan, terowongan gunung, terowongan bawah laut masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.193 Teknik Konstruksi Terowongan"}]'::jsonb,
            35,
            'teknik terowongan, terowongan gunung, terowongan bawah laut masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.194'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.194',
            'Teknik Konstruksi Terowongan Bawah Air',
            NULL,
            '624.194 Teknik Konstruksi Terowongan Bawah Air',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.194 Teknik Konstruksi Terowongan Bawah Air"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.238',
            'Teknik Konstruksi Jembatan Kabel',
            NULL,
            '624.238 Teknik Konstruksi Jembatan Kabel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":36,"raw_title":"624.238 Teknik Konstruksi Jembatan Kabel"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.1762'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.1762',
            'Teknik Gempa Bumi',
            NULL,
            '624.1762 Teknik Gempa Bumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.176' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.1762 Teknik Gempa Bumi"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.15132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.15132',
            'Mekanika Batuan',
            NULL,
            '624.15132 Mekanika Batuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.15132 Mekanika Batuan"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '624.15136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '624.15136',
            'Mekanika Tanah',
            NULL,
            '624.15136 Mekanika Tanah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '624.151' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Teknik dan Ilmu yang Berkaitan"}]'::jsonb,
            '[{"file":"Kelas 620-629.pdf","page":35,"raw_title":"624.15136 Mekanika Tanah"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 622–624 (Teknik Pertambangan, Militer & Rekayasa Sipil) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
