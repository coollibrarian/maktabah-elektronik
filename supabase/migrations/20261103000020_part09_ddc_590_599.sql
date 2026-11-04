-- ====================================================================
-- Maktabah Elektronik — DDC 590–599 (Hewan / Zoologi) (Bagian 09 dari 09)
-- Total Entri: 142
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590',
            'Hewan-hewan, Binatang-Binatang, Zoologi, Alam Liar',
            NULL,
            '590 Hewan-hewan, Binatang-Binatang, Zoologi, Alam Liar',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Zoologi: ilmu yang mempelajari tentang hewan-hewan, ilmu tentang binatang-binatang."},{"type":"note","text":"Karya komprehensif tentang biologi hewan, karya interdisipliner tentang hewan-hewan masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang fauna, karya interdisipliner tentang satwa masuk ke kelas ini."},{"type":"note","text":"Begitu juga alam liar."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590 Hewan-hewan, Binatang-Binatang, Zoologi, Alam Liar"}]'::jsonb,
            1,
            'Zoologi: ilmu yang mempelajari tentang hewan-hewan, ilmu tentang binatang-binatang.
Karya komprehensif tentang biologi hewan, karya interdisipliner tentang hewan-hewan masuk ke kelas ini.
Karya interdisipliner tentang fauna, karya interdisipliner tentang satwa masuk ke kelas ini.
Begitu juga alam liar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.1',
            'Filsafat dan Teori Zoologi',
            NULL,
            '590.1 Filsafat dan Teori Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Filsafat dan teori Ilmu hewan, filsafat dan teori fauna, filsafat dan teori satwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590.1 Filsafat dan Teori Zoologi"}]'::jsonb,
            1,
            'Filsafat dan teori Ilmu hewan, filsafat dan teori fauna, filsafat dan teori satwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.1 - 590.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.1 - 590.9',
            'Subdivisi Standar dari Ilmu Hewan',
            NULL,
            '590.1 - 590.9 Subdivisi Standar dari Ilmu Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590.1 - 590.9 Subdivisi Standar dari Ilmu Hewan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.3',
            'Kamus Zoologi, Ensiklopedia Zoologi, Konkordans Zoologi',
            NULL,
            '590.3 Kamus Zoologi, Ensiklopedia Zoologi, Konkordans Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Kamus hewan, ensiklopedia hewan, konkordans hewan, kamus binatang, ensiklopedia binatang, konkordans bintang, kamus fauna,"},{"type":"note","text":"ensiklopedia fauna, konkordans fauna, kamus satwa, ensiklopedia satwa, konkordans satwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590.3 Kamus Zoologi, Ensiklopedia Zoologi, Konkordans Zoologi"}]'::jsonb,
            1,
            'Kamus hewan, ensiklopedia hewan, konkordans hewan, kamus binatang, ensiklopedia binatang, konkordans bintang, kamus fauna,
ensiklopedia fauna, konkordans fauna, kamus satwa, ensiklopedia satwa, konkordans satwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.5',
            'Terbitan Berseri Zoologi, Terbitan Berkala Umum Zoologi',
            NULL,
            '590.5 Terbitan Berseri Zoologi, Terbitan Berkala Umum Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Majalah zoologi, jurnal zoologi, buletin zoologi, majalah ilmu hewan, jurnal ilmu hewan, buletin ilmu hewan, majalah binatang, jurnal"},{"type":"note","text":"binatang, buletin binatang, majalah fauna, jurnal fauna, buletin fauna, majalah satwa, jurnal satwa, buletin satwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.5 Terbitan Berseri Zoologi, Terbitan Berkala Umum Zoologi"}]'::jsonb,
            2,
            'Majalah zoologi, jurnal zoologi, buletin zoologi, majalah ilmu hewan, jurnal ilmu hewan, buletin ilmu hewan, majalah binatang, jurnal
binatang, buletin binatang, majalah fauna, jurnal fauna, buletin fauna, majalah satwa, jurnal satwa, buletin satwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.6',
            'Organisasi dan Manajemen Zoologi',
            NULL,
            '590.6 Organisasi dan Manajemen Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.6 Organisasi dan Manajemen Zoologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.7',
            'Pendidikan Zoologi, Pelatihan Zoologi',
            NULL,
            '590.7 Pendidikan Zoologi, Pelatihan Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Pendidikan ilmu hewan, pendidikan ilmu binatang, pendidikan fauna, pelatihan ilmu hewan, pelatihan ilmu binatang, pelatihan fauna"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.7 Pendidikan Zoologi, Pelatihan Zoologi"}]'::jsonb,
            2,
            'Pendidikan ilmu hewan, pendidikan ilmu binatang, pendidikan fauna, pelatihan ilmu hewan, pelatihan ilmu binatang, pelatihan fauna
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.25',
            'Direktori Zoologi',
            NULL,
            '590.25 Direktori Zoologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Direktori ilmu hewan, direktori fauna, direktori satwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590.25 Direktori Zoologi"}]'::jsonb,
            1,
            'Direktori ilmu hewan, direktori fauna, direktori satwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.92',
            'Ahli Zoologi, Ahli Ilmu Hewan',
            NULL,
            '590.92 Ahli Zoologi, Ahli Ilmu Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Nomor opsional: 925.9 biografi ahli zoologi, biografi ahli ilmu hewan."},{"type":"note","text":"Ahli ilmu binatang, ahli fauna, ahli satwa masuk ke kelas ini."},{"type":"note","text":"Begitu juga pawang hewan, pawang binatang."},{"type":"note","text":"Topik Tertentu dalam Peri Kehidupan Hewan"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"590.92 Ahli Zoologi, Ahli Ilmu Hewan"}]'::jsonb,
            3,
            'Nomor opsional: 925.9 biografi ahli zoologi, biografi ahli ilmu hewan.
Ahli ilmu binatang, ahli fauna, ahli satwa masuk ke kelas ini.
Begitu juga pawang hewan, pawang binatang.
Topik Tertentu dalam Peri Kehidupan Hewan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.285',
            'Pengolahan dan Analisa Data Zoologi, Pengolahan dan Analisa Data Ilmu Hewan',
            NULL,
            '590.285 Pengolahan dan Analisa Data Zoologi, Pengolahan dan Analisa Data Ilmu Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Proses komputerisasi zoologi, proses komputerisasi ilmu hewan, proses komputerisasi ilmu binatang, proses komputerisasi fauna,"},{"type":"note","text":"proses komputerisasi satwa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":1,"raw_title":"590.285 Pengolahan dan Analisa Data Zoologi, Pengolahan dan Analisa Data Ilmu Hewan"}]'::jsonb,
            1,
            'Proses komputerisasi zoologi, proses komputerisasi ilmu hewan, proses komputerisasi ilmu binatang, proses komputerisasi fauna,
proses komputerisasi satwa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591',
            'Topik Tertentu dalam Sejarah Kehidupan Hewan',
            NULL,
            '591 Topik Tertentu dalam Sejarah Kehidupan Hewan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591 Topik Tertentu dalam Sejarah Kehidupan Hewan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592',
            'Invertebrata, Avertebrata',
            NULL,
            '592 Invertebrata, Avertebrata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Invertebrata: hewan tidak bertulang belakang, binatang tidak bertulang belakang."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592 Invertebrata, Avertebrata"}]'::jsonb,
            5,
            'Invertebrata: hewan tidak bertulang belakang, binatang tidak bertulang belakang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593',
            'Aneka Ragam Invertebrata Laut dan Pantai, Aneka Ragam Avertebrata Laut dan Pantai',
            NULL,
            '593 Aneka Ragam Invertebrata Laut dan Pantai, Aneka Ragam Avertebrata Laut dan Pantai',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hewan bersel satu yang hidup di laut dan pantai masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593 Aneka Ragam Invertebrata Laut dan Pantai, Aneka Ragam Avertebrata Laut dan Pantai"}]'::jsonb,
            6,
            'Hewan bersel satu yang hidup di laut dan pantai masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594',
            'Moluska dan Moluskoidea, Kerang-kerangan',
            NULL,
            '594 Moluska dan Moluskoidea, Kerang-kerangan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Moluska: hewan yang memiliki tubuh lunak, bangsa kerang."},{"type":"note","text":"Malacologi, karya komprehensif tentang kerang masuk ke kelas ini."},{"type":"note","text":"Malacologi: cabang ilmu zoologi yang mempelajari moluska."},{"type":"exclusion_note","text":"Jangan digunakan untuk moluskoidea saja; kelaskan di 594.6."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"594 Moluska dan Moluskoidea, Kerang-kerangan"}]'::jsonb,
            6,
            'Moluska: hewan yang memiliki tubuh lunak, bangsa kerang.
Malacologi, karya komprehensif tentang kerang masuk ke kelas ini.
Malacologi: cabang ilmu zoologi yang mempelajari moluska.
Jangan digunakan untuk moluskoidea saja; kelaskan di 594.6.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '595'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '595',
            'Arthropoda',
            NULL,
            '595 Arthropoda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Arthropoda: hewan yang memiliki kaki beruas-ruas."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"595 Arthropoda"}]'::jsonb,
            7,
            'Arthropoda: hewan yang memiliki kaki beruas-ruas.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '596'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '596',
            'Chordata, Vertebrata',
            NULL,
            '596 Chordata, Vertebrata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Vertebrata: hewan bertulang belakang."},{"type":"note","text":"Craniata, tetrapoda/vertebrata darat, urochordata, cephalochordata masuk ke kelas ini."},{"type":"note","text":"Begitu juga amniots, ascidiacea, larvacea, thaliacea, lancelets."},{"type":"note","text":"Vertebrata Berdarah Dingin"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":8,"raw_title":"596 Chordata, Vertebrata"}]'::jsonb,
            8,
            'Vertebrata: hewan bertulang belakang.
Craniata, tetrapoda/vertebrata darat, urochordata, cephalochordata masuk ke kelas ini.
Begitu juga amniots, ascidiacea, larvacea, thaliacea, lancelets.
Vertebrata Berdarah Dingin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597',
            'Vertebrata Berdarah Dingin, Ikan',
            NULL,
            '597 Vertebrata Berdarah Dingin, Ikan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Ikhtiologi, karya komprehensif tentang ikan masuk ke kelas ini."},{"type":"note","text":"Ichthyology: ilmu yang mempelajari tentang ikan."},{"type":"note","text":"Begitu juga karya komprehensif tentang ikan laut."},{"type":"exclusion_note","text":"Jangan digunakan untuk ikan air tawar; kelaskan di 597.4."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597 Vertebrata Berdarah Dingin, Ikan"}]'::jsonb,
            9,
            'Ikhtiologi, karya komprehensif tentang ikan masuk ke kelas ini.
Ichthyology: ilmu yang mempelajari tentang ikan.
Begitu juga karya komprehensif tentang ikan laut.
Jangan digunakan untuk ikan air tawar; kelaskan di 597.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598',
            'Burung',
            NULL,
            '598 Burung',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Ornitologi masuk ke kelas ini."},{"type":"note","text":"Ornitologi: ilmu yang mempelajari tentang burung."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"598 Burung"}]'::jsonb,
            10,
            'Ornitologi masuk ke kelas ini.
Ornitologi: ilmu yang mempelajari tentang burung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599',
            'Mamalia, Hewan Menyusui',
            NULL,
            '599 Mamalia, Hewan Menyusui',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Karya komprehensif tentang vertebrata berdarah panas masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang eutheria/mamalia berplasenta masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"599 Mamalia, Hewan Menyusui"}]'::jsonb,
            12,
            'Karya komprehensif tentang vertebrata berdarah panas masuk ke kelas ini.
Karya komprehensif tentang eutheria/mamalia berplasenta masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.72',
            'Riset Penelitian Zoologi, Riset Penelitian Hewan, Riset Penelitian Binatang',
            NULL,
            '590.72 Riset Penelitian Zoologi, Riset Penelitian Hewan, Riset Penelitian Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Eksperimen zoologi, eksperimen hewan, eksperimen binatang, eksperimen fauna, percobaan zoologi, percobaan hewan, percobaan"},{"type":"note","text":"binatang, percobaan fauna masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.72 Riset Penelitian Zoologi, Riset Penelitian Hewan, Riset Penelitian Binatang"}]'::jsonb,
            2,
            'Eksperimen zoologi, eksperimen hewan, eksperimen binatang, eksperimen fauna, percobaan zoologi, percobaan hewan, percobaan
binatang, percobaan fauna masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.73',
            'Kebun Binatang',
            NULL,
            '590.73 Kebun Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Taman safari masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 590.73 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kebun binatang di Jerman 590.7343."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.73 Kebun Binatang"}]'::jsonb,
            2,
            'Taman safari masuk ke kelas ini.
Tambahkan pada nomor dasar 590.73 notasi 1 - 9 dari Tabel 2 .
Contoh: kebun binatang di Jerman 590.7343.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.3',
            'Genetika Evolusi Hewan, Genetika Evolusi Binatang',
            NULL,
            '591.3 Genetika Evolusi Hewan, Genetika Evolusi Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Evolusi genetika hewan, evolusi genetika binatang masuk ke kelas ini."},{"type":"note","text":"Begitu juga filogeni."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.3 Genetika Evolusi Hewan, Genetika Evolusi Binatang"}]'::jsonb,
            3,
            'Evolusi genetika hewan, evolusi genetika binatang masuk ke kelas ini.
Begitu juga filogeni.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.4',
            'Adaptasi Fisik Hewan, Adaptasi Fisik Binatang',
            NULL,
            '591.4 Adaptasi Fisik Hewan, Adaptasi Fisik Binatang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Kamuflase hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.4 Adaptasi Fisik Hewan, Adaptasi Fisik Binatang"}]'::jsonb,
            3,
            'Kamuflase hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.5',
            'Psikologi Hewan, Psikologi Binatang, Etologi',
            NULL,
            '591.5 Psikologi Hewan, Psikologi Binatang, Etologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Perilaku hewan, tingkah laku hewan, insting hewan, kecerdasan hewan, perilaku makan hewan, kebiasaan makan hewan masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.5 Psikologi Hewan, Psikologi Binatang, Etologi"}]'::jsonb,
            4,
            'Perilaku hewan, tingkah laku hewan, insting hewan, kecerdasan hewan, perilaku makan hewan, kebiasaan makan hewan masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.6',
            'Jenis Hewan Nontaksonomik, Jenis Binatang Nontaksonomik, Zoologi Ekonomi',
            NULL,
            '591.6 Jenis Hewan Nontaksonomik, Jenis Binatang Nontaksonomik, Zoologi Ekonomi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hewan yang bernilai ekonomis, hewan buas, hewan beracun, binatang yang bernilai ekonomis, binatang buas, binatang beracun,"},{"type":"note","text":"hewan predator, binatang predator masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.6 Jenis Hewan Nontaksonomik, Jenis Binatang Nontaksonomik, Zoologi Ekonomi"}]'::jsonb,
            4,
            'Hewan yang bernilai ekonomis, hewan buas, hewan beracun, binatang yang bernilai ekonomis, binatang buas, binatang beracun,
hewan predator, binatang predator masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.7',
            'Ekologi Hewan, Ekologi Binatang, Autekologi',
            NULL,
            '591.7 Ekologi Hewan, Ekologi Binatang, Autekologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Autecologi: cabang ekologi yang mempelajari spesies organisme secara individu atau yang berinteraksi dengan lingkungannya."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.7 Ekologi Hewan, Ekologi Binatang, Autekologi"}]'::jsonb,
            4,
            'Autecologi: cabang ekologi yang mempelajari spesies organisme secara individu atau yang berinteraksi dengan lingkungannya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.9',
            'Hewan-hewan di Lokasi Tertentu, Binatang-binatang di Lokasi Tertentu, Satwa di Lokasi Tertentu, Fauna di Lokasi',
            NULL,
            '591.9 Hewan-hewan di Lokasi Tertentu, Binatang-binatang di Lokasi Tertentu, Satwa di Lokasi Tertentu, Fauna di Lokasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tertentu"},{"type":"note","text":"Sejarah zoologi di lokasi tertentu, sejarah ilmu hewan di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 591.9 notasi dari Tabel 2 ."},{"type":"example","text":"Contoh: hewan kutub, binatang kutub 591.911; hewan gurun, binatang gurun 591.9154; sejarah zoologi di Rusia 591.947."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.9 Hewan-hewan di Lokasi Tertentu, Binatang-binatang di Lokasi Tertentu, Satwa di Lokasi Tertentu, Fauna di Lokasi"}]'::jsonb,
            4,
            'Tertentu
Sejarah zoologi di lokasi tertentu, sejarah ilmu hewan di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 591.9 notasi dari Tabel 2 .
Contoh: hewan kutub, binatang kutub 591.911; hewan gurun, binatang gurun 591.9154; sejarah zoologi di Rusia 591.947.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592.3',
            'Cacing, Helmintologi',
            NULL,
            '592.3 Cacing, Helmintologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Helmintologi: ilmu yang mempelajari parasit yang berupa cacing."},{"type":"note","text":"Nemertea, acanthocephala, sipuncula, chaetogntha masuk ke kelas ini."},{"type":"note","text":"Begitu juga rhynchocoela, cacing pita, cacing panah, priapulida, sagitta."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592.3 Cacing, Helmintologi"}]'::jsonb,
            5,
            'Helmintologi: ilmu yang mempelajari parasit yang berupa cacing.
Nemertea, acanthocephala, sipuncula, chaetogntha masuk ke kelas ini.
Begitu juga rhynchocoela, cacing pita, cacing panah, priapulida, sagitta.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592.4',
            'Platyhelminthes, Cacing Pipih',
            NULL,
            '592.4 Platyhelminthes, Cacing Pipih',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Platyhelminthes: cacing yang menyebabkan penyakit dan tinggal di tubuh manusia atau hewan."},{"type":"note","text":"Turbellaria, monogenea, cestoda, tapeworm, trematoda, flukes masuk ke kelas ini."},{"type":"note","text":"Begitu juga acoela, planarian, eucestoda, digenea."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592.4 Platyhelminthes, Cacing Pipih"}]'::jsonb,
            5,
            'Platyhelminthes: cacing yang menyebabkan penyakit dan tinggal di tubuh manusia atau hewan.
Turbellaria, monogenea, cestoda, tapeworm, trematoda, flukes masuk ke kelas ini.
Begitu juga acoela, planarian, eucestoda, digenea.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592.5',
            'Aschelminthes, Cacing Gelang',
            NULL,
            '592.5 Aschelminthes, Cacing Gelang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Rotifera, gastrotricha, kinorhyncha, echinodera, nematoda, nematomorpha masuk ke kelas ini."},{"type":"note","text":"Begitu juga nemata, cacing rambut, cacing ekor kuda, cacing gelang, gordioida."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592.5 Aschelminthes, Cacing Gelang"}]'::jsonb,
            5,
            'Rotifera, gastrotricha, kinorhyncha, echinodera, nematoda, nematomorpha masuk ke kelas ini.
Begitu juga nemata, cacing rambut, cacing ekor kuda, cacing gelang, gordioida.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592.6',
            'Annelida',
            NULL,
            '592.6 Annelida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Polychaeta, oligochaeta, hirudinea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592.6 Annelida"}]'::jsonb,
            5,
            'Polychaeta, oligochaeta, hirudinea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '592.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '592.7',
            'Oncopods, Pararthropoda',
            NULL,
            '592.7 Oncopods, Pararthropoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '592' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tardigrada, onychophora, pentastomida masuk ke kelas ini."},{"type":"note","text":"Aneka Ragam Invertebrata Laut dan Pantai"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"592.7 Oncopods, Pararthropoda"}]'::jsonb,
            5,
            'Tardigrada, onychophora, pentastomida masuk ke kelas ini.
Aneka Ragam Invertebrata Laut dan Pantai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593.4',
            'Porifera, Spons',
            NULL,
            '593.4 Porifera, Spons',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '593' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Porifera: hewan invertebrata laut yang tubuhnya berpori-pori."},{"type":"note","text":"Parazoa, calcispongiae, hylospongiae, demospongiae masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593.4 Porifera, Spons"}]'::jsonb,
            6,
            'Porifera: hewan invertebrata laut yang tubuhnya berpori-pori.
Parazoa, calcispongiae, hylospongiae, demospongiae masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593.5',
            'Cnidara, Coelenterata',
            NULL,
            '593.5 Cnidara, Coelenterata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '593' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Cnidara: hewan invertebrata laut yang memiliki sengat."},{"type":"note","text":"Scyphozoa. hydrozoa, hydras, hydroid, ubur-ubur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593.5 Cnidara, Coelenterata"}]'::jsonb,
            6,
            'Cnidara: hewan invertebrata laut yang memiliki sengat.
Scyphozoa. hydrozoa, hydras, hydroid, ubur-ubur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593.6',
            'Anthozoa',
            NULL,
            '593.6 Anthozoa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '593' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Alcyonaria, zoantharia, anemones, coral masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593.6 Anthozoa"}]'::jsonb,
            6,
            'Alcyonaria, zoantharia, anemones, coral masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593.8',
            'Ctenophora',
            NULL,
            '593.8 Ctenophora',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '593' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Nuda, tentaculata, kenari laut, gamat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593.8 Ctenophora"}]'::jsonb,
            6,
            'Nuda, tentaculata, kenari laut, gamat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '593.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '593.9',
            'Echinodermata dan Hemichordata',
            NULL,
            '593.9 Echinodermata dan Hemichordata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '593' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Echinodermata: hewan invertebrata laut yang memiliki duri."},{"type":"note","text":"Crinozoa, asterozoa, ophiuroidea, echinozoa, holothurioidea, hemichordata masuk ke kelas ini."},{"type":"note","text":"Begitu juga bintang laut, mentimun laut."},{"type":"note","text":"Moluska dan Moluskoidea"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":6,"raw_title":"593.9 Echinodermata dan Hemichordata"}]'::jsonb,
            6,
            'Echinodermata: hewan invertebrata laut yang memiliki duri.
Crinozoa, asterozoa, ophiuroidea, echinozoa, holothurioidea, hemichordata masuk ke kelas ini.
Begitu juga bintang laut, mentimun laut.
Moluska dan Moluskoidea'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594.2',
            'Moluska Minor',
            NULL,
            '594.2 Moluska Minor',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '594' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Polyplacophora, scaphopoda masuk ke kelas ini."},{"type":"note","text":"Begitu juga aplacophora, caudofoveata, monoplacophora, amphineura, chitons."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"594.2 Moluska Minor"}]'::jsonb,
            7,
            'Polyplacophora, scaphopoda masuk ke kelas ini.
Begitu juga aplacophora, caudofoveata, monoplacophora, amphineura, chitons.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594.3',
            'Gastropoda, Siput, Keong',
            NULL,
            '594.3 Gastropoda, Siput, Keong',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '594' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Prosobanchia, opisthobranchia, sacoglossa, nudibranchia, anaspidea, pulmonata masuk ke kelas ini."},{"type":"note","text":"Begitu juga tiram, bekicot, kelomang."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"594.3 Gastropoda, Siput, Keong"}]'::jsonb,
            7,
            'Prosobanchia, opisthobranchia, sacoglossa, nudibranchia, anaspidea, pulmonata masuk ke kelas ini.
Begitu juga tiram, bekicot, kelomang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594.4',
            'Bivalvia',
            NULL,
            '594.4 Bivalvia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '594' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Protobranchia, lamellibranchia, remis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"594.4 Bivalvia"}]'::jsonb,
            7,
            'Protobranchia, lamellibranchia, remis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594.5',
            'Cephalopoda',
            NULL,
            '594.5 Cephalopoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '594' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Nautiloidea, vampyromorphine, octopoda, decapuda masuk ke kelas ini."},{"type":"note","text":"Begitu juga coleoidea, gurita, cumi-cumi, ubur-ubur."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"594.5 Cephalopoda"}]'::jsonb,
            7,
            'Nautiloidea, vampyromorphine, octopoda, decapuda masuk ke kelas ini.
Begitu juga coleoidea, gurita, cumi-cumi, ubur-ubur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '594.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '594.6',
            'Moluskoidea',
            NULL,
            '594.6 Moluskoidea',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '594' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Entoprocta, bryozoa, gymnolaemata masuk ke kelas ini."},{"type":"note","text":"Begitu juga cyclotomata, stenolaemata, brachiopoda, ctenostomata."},{"type":"note","text":"Arthropoda"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":7,"raw_title":"594.6 Moluskoidea"}]'::jsonb,
            7,
            'Entoprocta, bryozoa, gymnolaemata masuk ke kelas ini.
Begitu juga cyclotomata, stenolaemata, brachiopoda, ctenostomata.
Arthropoda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '595.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '595.3',
            'Crustacea',
            NULL,
            '595.3 Crustacea',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '595' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Crustacea: hewan invertebrata air yang berkulit keras."},{"type":"note","text":"Branchiopoda, ostracoda, copepoda, cirripedia, eucarida, branchiura, malacostraca, peracarida, isopoda, decapoda, reptantia, caridea"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Begitu juga kunang-kunang, kepiting, udang, lobster, krill, kijing, kutu."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":8,"raw_title":"595.3 Crustacea"}]'::jsonb,
            8,
            'Crustacea: hewan invertebrata air yang berkulit keras.
Branchiopoda, ostracoda, copepoda, cirripedia, eucarida, branchiura, malacostraca, peracarida, isopoda, decapoda, reptantia, caridea
masuk ke kelas ini.
Begitu juga kunang-kunang, kepiting, udang, lobster, krill, kijing, kutu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '595.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '595.4',
            'Chelicerata, Arachnida',
            NULL,
            '595.4 Chelicerata, Arachnida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '595' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Arachnida: hewan sebangsa laba-laba."},{"type":"note","text":"Acari, opiliones, araneida, schizomida, palpigradi, kalajengking, pycnogonida, pseudoscorpiones, xiphosura, laba-laba laut, laba-laba,"},{"type":"note","text":"tarantula masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":8,"raw_title":"595.4 Chelicerata, Arachnida"}]'::jsonb,
            8,
            'Arachnida: hewan sebangsa laba-laba.
Acari, opiliones, araneida, schizomida, palpigradi, kalajengking, pycnogonida, pseudoscorpiones, xiphosura, laba-laba laut, laba-laba,
tarantula masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '595.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '595.6',
            'Myriapoda',
            NULL,
            '595.6 Myriapoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '595' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Chilopoda, lipan, symphyla, pauropoda, diplopoda, luing masuk ke kelas ini."},{"type":"note","text":"Begitu juga kelabang."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":8,"raw_title":"595.6 Myriapoda"}]'::jsonb,
            8,
            'Chilopoda, lipan, symphyla, pauropoda, diplopoda, luing masuk ke kelas ini.
Begitu juga kelabang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '595.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '595.7',
            'Insekta, Serangga',
            NULL,
            '595.7 Insekta, Serangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '595' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Entomologi masuk ke kelas ini."},{"type":"note","text":"Entomologi: ilmu yang mempelajari tentang serangga."},{"type":"note","text":"Apterygota, anopheles, orthoptera, exopterygota, mecoptera, protura, coleoptera, trichoptera, neuroptera, papilionoidea, megaloptera,"},{"type":"note","text":"raphidiodea, homoptera, heteroptera, anoplura, mallophaga, diptera, thysanoptera, siphonaptera, lepidoptera, hymenoptera masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Begitu juga kutu buku, rayap, hama, kutu busuk, apoidea, lebah, tawon, jangkrik, semut, kupu-kupu, capung, belalang, cangcorang,"},{"type":"note","text":"nyamuk, jentik-jentik nyamuk, kecoa, kumbang, kepik, lalat."},{"type":"note","text":"Chordata, Vertebrata"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":8,"raw_title":"595.7 Insekta, Serangga"}]'::jsonb,
            8,
            'Entomologi masuk ke kelas ini.
Entomologi: ilmu yang mempelajari tentang serangga.
Apterygota, anopheles, orthoptera, exopterygota, mecoptera, protura, coleoptera, trichoptera, neuroptera, papilionoidea, megaloptera,
raphidiodea, homoptera, heteroptera, anoplura, mallophaga, diptera, thysanoptera, siphonaptera, lepidoptera, hymenoptera masuk ke
kelas ini.
Begitu juga kutu buku, rayap, hama, kutu busuk, apoidea, lebah, tawon, jangkrik, semut, kupu-kupu, capung, belalang, cangcorang,
nyamuk, jentik-jentik nyamuk, kecoa, kumbang, kepik, lalat.
Chordata, Vertebrata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.2',
            'Agnatha, Ikan tanpa Taring',
            NULL,
            '597.2 Agnatha, Ikan tanpa Taring',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Cyclostomata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597.2 Agnatha, Ikan tanpa Taring"}]'::jsonb,
            9,
            'Cyclostomata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.3',
            'Sarcopterygii, Selachii, Holochephali',
            NULL,
            '597.3 Sarcopterygii, Selachii, Holochephali',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Chondrichthyes, elesmobranchii, lamnidae, carcharhinidae, holochepali, dogfish, barramunda masuk ke kelas ini."},{"type":"note","text":"Begitu juga hiu, ikan gergaji, ikan pari, ikan bertulang rawan."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597.3 Sarcopterygii, Selachii, Holochephali"}]'::jsonb,
            9,
            'Chondrichthyes, elesmobranchii, lamnidae, carcharhinidae, holochepali, dogfish, barramunda masuk ke kelas ini.
Begitu juga hiu, ikan gergaji, ikan pari, ikan bertulang rawan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.4',
            'Aneka Ragam Actinopterygii, Ikan Air Tawar',
            NULL,
            '597.4 Aneka Ragam Actinopterygii, Ikan Air Tawar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Holostei, chondrostei, bowfin, river dogfish, bony ganoids, elopomorpha, anguilliformes, charicin, carrassius, anguillidae, clupeomorpha,"},{"type":"note","text":"osteglossomorpha, cyprinidae, carpio, cypriniformes, ostariophysi masuk ke kelas ini."},{"type":"note","text":"Begitu juga ikan herring, belut, belut listrik, ikan koi, ikan mas, ikan arwana, ikan lele, piranha."},{"type":"exclusion_note","text":"Jangan digunakan untuk ikan air laut; kelaskan di 597."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597.4 Aneka Ragam Actinopterygii, Ikan Air Tawar"}]'::jsonb,
            9,
            'Holostei, chondrostei, bowfin, river dogfish, bony ganoids, elopomorpha, anguilliformes, charicin, carrassius, anguillidae, clupeomorpha,
osteglossomorpha, cyprinidae, carpio, cypriniformes, ostariophysi masuk ke kelas ini.
Begitu juga ikan herring, belut, belut listrik, ikan koi, ikan mas, ikan arwana, ikan lele, piranha.
Jangan digunakan untuk ikan air laut; kelaskan di 597.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.5',
            'Protacanthopterygii, Ikan Salmon',
            NULL,
            '597.5 Protacanthopterygii, Ikan Salmon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Salmonidae, graylings, oncorhynchus, esocidae, muskie, pickerels, pike, ikan salem, ikan trout masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597.5 Protacanthopterygii, Ikan Salmon"}]'::jsonb,
            9,
            'Salmonidae, graylings, oncorhynchus, esocidae, muskie, pickerels, pike, ikan salem, ikan trout masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.6',
            'Scopelomorpha, Paracanthopterygii, Acanthopterygii',
            NULL,
            '597.6 Scopelomorpha, Paracanthopterygii, Acanthopterygii',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Gadiformes, myctophiformes, gadiformes, gadus, beryciformes, atheriniformes, gasterosteiformes, scorpaeniformes, plauronectiformes"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Begitu juga ikan lentera, ikan kod, ikan terbang, ikan killi, ikan gupi, turbots, halibut, kuda laut."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"597.6 Scopelomorpha, Paracanthopterygii, Acanthopterygii"}]'::jsonb,
            10,
            'Gadiformes, myctophiformes, gadiformes, gadus, beryciformes, atheriniformes, gasterosteiformes, scorpaeniformes, plauronectiformes
masuk ke kelas ini.
Begitu juga ikan lentera, ikan kod, ikan terbang, ikan killi, ikan gupi, turbots, halibut, kuda laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.7',
            'Perciformes',
            NULL,
            '597.7 Perciformes',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Percoidea, cichlidae, percidae, blennioidei, scombroidei masuk ke kelas ini."},{"type":"note","text":"Begitu juga barracuda, mackerel, ikan pedang, bonito, skipjack."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"597.7 Perciformes"}]'::jsonb,
            10,
            'Percoidea, cichlidae, percidae, blennioidei, scombroidei masuk ke kelas ini.
Begitu juga barracuda, mackerel, ikan pedang, bonito, skipjack.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.8',
            'Amfibi',
            NULL,
            '597.8 Amfibi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Amfibi: binatang yang hidup di dua alam, darat dan air."},{"type":"note","text":"Gymnophiona, urodela, newt, pipoidea, discoglossoidea, pelobatoidea, bufoniodea, ranoidea masuk ke kelas ini."},{"type":"note","text":"Begitu juga katak, katak pohon, kodok, kecebong, berudu, salamander, bullfrog."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"597.8 Amfibi"}]'::jsonb,
            10,
            'Amfibi: binatang yang hidup di dua alam, darat dan air.
Gymnophiona, urodela, newt, pipoidea, discoglossoidea, pelobatoidea, bufoniodea, ranoidea masuk ke kelas ini.
Begitu juga katak, katak pohon, kodok, kecebong, berudu, salamander, bullfrog.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.9',
            'Reptil',
            NULL,
            '597.9 Reptil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Herpetologi, karya komprehensif tentang amfibi dan reptil masuk ke kelas ini."},{"type":"note","text":"Herpetologi: cabang ilmu zoologi yang mempelajari tentang amfibi dan reptil."},{"type":"note","text":"Chelonia, lepidosauria, sauria, serpentes, crocodilia masuk ke kelas ini."},{"type":"note","text":"Begitu juga kura-kura, penyu, bulus, iguana, cecak, kadal, bunglon, serpentes, ular, kobra, rattler, buaya, alligator, gavial, tokek, biawak,"},{"type":"note","text":"anaconda, komodo dragon, komodo."},{"type":"exclusion_note","text":"Jangan digunakan untuk amfibi saja; kelaskan di 597.8."},{"type":"note","text":"Burung"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"597.9 Reptil"}]'::jsonb,
            10,
            'Herpetologi, karya komprehensif tentang amfibi dan reptil masuk ke kelas ini.
Herpetologi: cabang ilmu zoologi yang mempelajari tentang amfibi dan reptil.
Chelonia, lepidosauria, sauria, serpentes, crocodilia masuk ke kelas ini.
Begitu juga kura-kura, penyu, bulus, iguana, cecak, kadal, bunglon, serpentes, ular, kobra, rattler, buaya, alligator, gavial, tokek, biawak,
anaconda, komodo dragon, komodo.
Jangan digunakan untuk amfibi saja; kelaskan di 597.8.
Burung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '597.073'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '597.073',
            'Koleksi Ikan Hidup, Akuarium',
            NULL,
            '597.073 Koleksi Ikan Hidup, Akuarium',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '597' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Karya interdisipliner tentang akuarium masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":9,"raw_title":"597.073 Koleksi Ikan Hidup, Akuarium"}]'::jsonb,
            9,
            'Karya interdisipliner tentang akuarium masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.3',
            'Burung yang Hidup di Perairan',
            NULL,
            '598.3 Burung yang Hidup di Perairan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Gruiformers, charadriiformes, ciconiiformes, phoenicopteriformes masuk ke kelas ini."},{"type":"note","text":"Begitu juga gruidae, burung bangau, bustard, coot, sandpiper, snipe, auk, murres, puffin, turnstone, woodcock, skimmer, burung camar,"},{"type":"note","text":"burung laut, burung kuntul, flamengo, ibis, spoonbill, heron, rangkong."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.3 Burung yang Hidup di Perairan"}]'::jsonb,
            11,
            'Gruiformers, charadriiformes, ciconiiformes, phoenicopteriformes masuk ke kelas ini.
Begitu juga gruidae, burung bangau, bustard, coot, sandpiper, snipe, auk, murres, puffin, turnstone, woodcock, skimmer, burung camar,
burung laut, burung kuntul, flamengo, ibis, spoonbill, heron, rangkong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.4',
            'Aneka Ragam Burung Perairan lainnya',
            NULL,
            '598.4 Aneka Ragam Burung Perairan lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Anseriformer, procellariiformes, pelecaniformes, gaviiformes, podicipediformes, sphenisciformes masuk ke kelas ini."},{"type":"note","text":"Begitu juga bebek, itik, angsa, mentok, pelikan, albatros, fulmar, cygnus, penguin."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.4 Aneka Ragam Burung Perairan lainnya"}]'::jsonb,
            11,
            'Anseriformer, procellariiformes, pelecaniformes, gaviiformes, podicipediformes, sphenisciformes masuk ke kelas ini.
Begitu juga bebek, itik, angsa, mentok, pelikan, albatros, fulmar, cygnus, penguin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.5',
            'Palaeognathae',
            NULL,
            '598.5 Palaeognathae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Rheiformes, struthioniformes, casuariiformes, apterygiformes, tinamiformes masuk ke kelas ini."},{"type":"note","text":"Begitu juga rhea, ostrich, kasuari, emu, burung kiwi."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.5 Palaeognathae"}]'::jsonb,
            11,
            'Rheiformes, struthioniformes, casuariiformes, apterygiformes, tinamiformes masuk ke kelas ini.
Begitu juga rhea, ostrich, kasuari, emu, burung kiwi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.6',
            'Galliformes dan Columbiformes, Burung yang Hidup di Daratan',
            NULL,
            '598.6 Galliformes dan Columbiformes, Burung yang Hidup di Daratan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Phasianidae, tetraonidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga burung unta, kalkun, merak, ayam, ayam hutan, burung kuau, burung puyuh, burung belibis, unggas liar, burung dodo,"},{"type":"note","text":"burung dara, burung merpati."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.6 Galliformes dan Columbiformes, Burung yang Hidup di Daratan"}]'::jsonb,
            11,
            'Phasianidae, tetraonidae masuk ke kelas ini.
Begitu juga burung unta, kalkun, merak, ayam, ayam hutan, burung kuau, burung puyuh, burung belibis, unggas liar, burung dodo,
burung dara, burung merpati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.7',
            'Aneka Ragam Burung Daratan Lainnya',
            NULL,
            '598.7 Aneka Ragam Burung Daratan Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Psittaciformes, piciformer, trogoniformes, cuculiformes, coliiformes, apodiformes, coraciiformes masuk ke kelas ini."},{"type":"note","text":"Begitu juga budgerigar, toucan, burung kakatua, burung parkit, burung lori, burung nuri, burung pelatuk, trogon, cuculidae, burung"},{"type":"note","text":"tekukur, anis, burung pukau, burung kecil pemakan serangga, kolibri, meropidae, burung pemakan lebah, burung walet, roadrunners."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"598.7 Aneka Ragam Burung Daratan Lainnya"}]'::jsonb,
            12,
            'Psittaciformes, piciformer, trogoniformes, cuculiformes, coliiformes, apodiformes, coraciiformes masuk ke kelas ini.
Begitu juga budgerigar, toucan, burung kakatua, burung parkit, burung lori, burung nuri, burung pelatuk, trogon, cuculidae, burung
tekukur, anis, burung pukau, burung kecil pemakan serangga, kolibri, meropidae, burung pemakan lebah, burung walet, roadrunners.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.8',
            'Passeriformes, Burung Petengger',
            NULL,
            '598.8 Passeriformes, Burung Petengger',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Paridae, alaudidae, hirundinidae, certhiidae, cinclidae, turdidae, laniidae, parulidae, ploceidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga creeper, martins, raven, jay, burung gagak, burung jalak, burung layang-layang, burung pemanjat, burung penyanyi, burung"},{"type":"note","text":"penyelam, burung pipit, burung bul-bul, burung robin, burung berparuh bengkok, burung berjambul, burung gagak hitam, burung"},{"type":"note","text":"petengger hitam, burung pembuat sarang, burung kenai."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"598.8 Passeriformes, Burung Petengger"}]'::jsonb,
            12,
            'Paridae, alaudidae, hirundinidae, certhiidae, cinclidae, turdidae, laniidae, parulidae, ploceidae masuk ke kelas ini.
Begitu juga creeper, martins, raven, jay, burung gagak, burung jalak, burung layang-layang, burung pemanjat, burung penyanyi, burung
penyelam, burung pipit, burung bul-bul, burung robin, burung berparuh bengkok, burung berjambul, burung gagak hitam, burung
petengger hitam, burung pembuat sarang, burung kenai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.9',
            'Falconiformes, Burung Rajawali dan Elang',
            NULL,
            '598.9 Falconiformes, Burung Rajawali dan Elang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Carthartidae, pandionidae, accipitridae, falconidae, strigiformes, caprimulgiformes masuk ke kelas ini."},{"type":"note","text":"Begitu juga vulture, burung pemangsa, burung kondor, burung nasar, burung pemakan bangkai, burung elang, elang pemakan ikan,"},{"type":"note","text":"burung rajawali besar, burung hantu, burung elang malam, raptor."},{"type":"note","text":"Mamalia"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"598.9 Falconiformes, Burung Rajawali dan Elang"}]'::jsonb,
            12,
            'Carthartidae, pandionidae, accipitridae, falconidae, strigiformes, caprimulgiformes masuk ke kelas ini.
Begitu juga vulture, burung pemangsa, burung kondor, burung nasar, burung pemakan bangkai, burung elang, elang pemakan ikan,
burung rajawali besar, burung hantu, burung elang malam, raptor.
Mamalia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.163',
            'Lomba Burung',
            NULL,
            '598.163 Lomba Burung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Permainan adu burung, lomba kicau burung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.163 Lomba Burung"}]'::jsonb,
            11,
            'Permainan adu burung, lomba kicau burung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.07234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.07234',
            'Pengawasan Burung, Penangkaran Burung',
            NULL,
            '598.07234 Pengawasan Burung, Penangkaran Burung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":10,"raw_title":"598.07234 Pengawasan Burung, Penangkaran Burung"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.072344 - 598.072349'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.072344 - 598.072349',
            'Pengawasan Burung di Lokasi Tertentu, Penangkaran Burung di Lokasi Tertentu',
            NULL,
            '598.072344 - 598.072349 Pengawasan Burung di Lokasi Tertentu, Penangkaran Burung di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 598.07234 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pengawasan burung di Afrika Selatan 598.0723468."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.072344 - 598.072349 Pengawasan Burung di Lokasi Tertentu, Penangkaran Burung di Lokasi Tertentu"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 598.07234 notasi 4 - 9 dari Tabel 2 .
Contoh: pengawasan burung di Afrika Selatan 598.0723468.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.2',
            'Marsupialia dan Monotremata',
            NULL,
            '599.2 Marsupialia dan Monotremata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Diprotodonta, metatheria masuk ke kelas ini."},{"type":"note","text":"Begitu juga marsupilami."},{"type":"exclusion_note","text":"Jangan digunakan untuk monotremata saja; kelaskan di 599.29."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"599.2 Marsupialia dan Monotremata"}]'::jsonb,
            12,
            'Diprotodonta, metatheria masuk ke kelas ini.
Begitu juga marsupilami.
Jangan digunakan untuk monotremata saja; kelaskan di 599.29.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.3',
            'Aneka Ragam Eutheria Lainnya, Mamalia Plasenta',
            NULL,
            '599.3 Aneka Ragam Eutheria Lainnya, Mamalia Plasenta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang eutheria/mamalia berplasenta; kelaskan di 599."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.3 Aneka Ragam Eutheria Lainnya, Mamalia Plasenta"}]'::jsonb,
            13,
            'Jangan digunakan untuk karya komprehensif tentang eutheria/mamalia berplasenta; kelaskan di 599.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.4',
            'Chiroptera, Kelelawar',
            NULL,
            '599.4 Chiroptera, Kelelawar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Microchiroptera masuk ke kelas ini."},{"type":"note","text":"Begitu juga kalong."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.4 Chiroptera, Kelelawar"}]'::jsonb,
            14,
            'Microchiroptera masuk ke kelas ini.
Begitu juga kalong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.5',
            'Cetacea dan Sirenia, Mamalia Laut, Paus',
            NULL,
            '599.5 Cetacea dan Sirenia, Mamalia Laut, Paus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Mysticeti, odontoceti masuk ke kelas ini."},{"type":"note","text":"Begitu juga paus balin, paus bergigi, paus abu-abu, paus biru, paus bungkuk, paus pembunuh."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.5 Cetacea dan Sirenia, Mamalia Laut, Paus"}]'::jsonb,
            14,
            'Mysticeti, odontoceti masuk ke kelas ini.
Begitu juga paus balin, paus bergigi, paus abu-abu, paus biru, paus bungkuk, paus pembunuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.6',
            'Ungulata, Mamalia Berkuku',
            NULL,
            '599.6 Ungulata, Mamalia Berkuku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.6 Ungulata, Mamalia Berkuku"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.7',
            'Fissipedia, Karnivora Darat',
            NULL,
            '599.7 Fissipedia, Karnivora Darat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Karnivora: hewan pemakan daging."},{"type":"note","text":"Karya komprehensif tentang hewan berburu tebal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.7 Fissipedia, Karnivora Darat"}]'::jsonb,
            16,
            'Karnivora: hewan pemakan daging.
Karya komprehensif tentang hewan berburu tebal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.8',
            'Primata, Monyet',
            NULL,
            '599.8 Primata, Monyet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Anthopoidea, prosimii, callitrichidae, cebidae, saimiri, alouatta, atelinae masuk ke kelas ini."},{"type":"note","text":"Begitu juga lemur, marmoset, tamarin."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.8 Primata, Monyet"}]'::jsonb,
            17,
            'Anthopoidea, prosimii, callitrichidae, cebidae, saimiri, alouatta, atelinae masuk ke kelas ini.
Begitu juga lemur, marmoset, tamarin.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9',
            'Hominidae, Homo Sapiens, Manusia',
            NULL,
            '599.9 Hominidae, Homo Sapiens, Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Antropologi fisik masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang manusia masuk ke kelas ini."},{"type":"note","text":"Begitu juga paleoantropologi/antropologi ragawi."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.9 Hominidae, Homo Sapiens, Manusia"}]'::jsonb,
            17,
            'Antropologi fisik masuk ke kelas ini.
Karya komprehensif tentang manusia masuk ke kelas ini.
Begitu juga paleoantropologi/antropologi ragawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.163',
            'Mamalia yang Berfaedah',
            NULL,
            '599.163 Mamalia yang Berfaedah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":12,"raw_title":"599.163 Mamalia yang Berfaedah"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.723',
            'Pengawasan Alam Liar',
            NULL,
            '590.723 Pengawasan Alam Liar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590.72' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.723 Pengawasan Alam Liar"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.7234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.7234',
            'Pengawas Hewan, Pengawas Binatang',
            NULL,
            '590.7234 Pengawas Hewan, Pengawas Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590.723' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Pengawasan hewan liar, pengawasan binatang liar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.7234 Pengawas Hewan, Pengawas Binatang"}]'::jsonb,
            2,
            'Pengawasan hewan liar, pengawasan binatang liar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '590.73598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '590.73598',
            'Kebun Binatang di Indonesia, Taman Safari di Indonesia',
            NULL,
            '590.73598 Kebun Binatang di Indonesia, Taman Safari di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '590.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 590.73 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Kebun Binatang Surabaya/KBS 590.735982861, taman safari di Prigen Kabupaten Pasuruan 590.735982863."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":2,"raw_title":"590.73598 Kebun Binatang di Indonesia, Taman Safari di Indonesia"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 590.73 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Kebun Binatang Surabaya/KBS 590.735982861, taman safari di Prigen Kabupaten Pasuruan 590.735982863.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.42',
            'Adaptasi Iklim Hewan, Adaptasi Iklim Binatang',
            NULL,
            '591.42 Adaptasi Iklim Hewan, Adaptasi Iklim Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Proses aklimatisasi hewan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.42 Adaptasi Iklim Hewan, Adaptasi Iklim Binatang"}]'::jsonb,
            3,
            'Proses aklimatisasi hewan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.46'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.46',
            'Adaptasi Reproduksi Hewan, Adaptasi Reproduksi Binatang',
            NULL,
            '591.46 Adaptasi Reproduksi Hewan, Adaptasi Reproduksi Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.46 Adaptasi Reproduksi Hewan, Adaptasi Reproduksi Binatang"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.47'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.47',
            'Adaptasi Pertahanan Diri Hewan, Adaptasi Pertahanan Diri Binatang',
            NULL,
            '591.47 Adaptasi Pertahanan Diri Hewan, Adaptasi Pertahanan Diri Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Sistem pertahanan hewan, kamuflase hewan masuk ke kelas ini."},{"type":"note","text":"Begitu juga senjata hewan, taring, cakar, kuku hewan."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.47 Adaptasi Pertahanan Diri Hewan, Adaptasi Pertahanan Diri Binatang"}]'::jsonb,
            3,
            'Sistem pertahanan hewan, kamuflase hewan masuk ke kelas ini.
Begitu juga senjata hewan, taring, cakar, kuku hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.56',
            'Perilaku Hewan yang Berhubungan dengan Siklus Hidup',
            NULL,
            '591.56 Perilaku Hewan yang Berhubungan dengan Siklus Hidup',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Perilaku siklus hidup hewan masuk ke kelas ini."},{"type":"note","text":"Begitu juga perilaku seksual hewan, sarang dan cara membuat sarang hewan, hibernasi hewan, migrasi hewan, nyanyian hewan, cara"},{"type":"note","text":"berenang hewan, cara terbang hewan, cara hewan mempertahankan daerah kekuasaan."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.56 Perilaku Hewan yang Berhubungan dengan Siklus Hidup"}]'::jsonb,
            4,
            'Perilaku siklus hidup hewan masuk ke kelas ini.
Begitu juga perilaku seksual hewan, sarang dan cara membuat sarang hewan, hibernasi hewan, migrasi hewan, nyanyian hewan, cara
berenang hewan, cara terbang hewan, cara hewan mempertahankan daerah kekuasaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.68',
            'Hewan Langka, Binatang Langka, Satwa Langka',
            NULL,
            '591.68 Hewan Langka, Binatang Langka, Satwa Langka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hewan yang sudah punah, binatang yang sudah punah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":4,"raw_title":"591.68 Hewan Langka, Binatang Langka, Satwa Langka"}]'::jsonb,
            4,
            'Hewan yang sudah punah, binatang yang sudah punah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.468'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.468',
            'Telur Hewan, Telur Binatang',
            NULL,
            '591.468 Telur Hewan, Telur Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.46' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.468 Telur Hewan, Telur Binatang"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.479'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.479',
            'Sayap Hewan, Sayap Binatang',
            NULL,
            '591.479 Sayap Hewan, Sayap Binatang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.47' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Karya komprehensif tentang sayap masuk ke kelas ini."},{"type":"note","text":"Ternasuk kaki hewan, jejak hewan."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":3,"raw_title":"591.479 Sayap Hewan, Sayap Binatang"}]'::jsonb,
            3,
            'Karya komprehensif tentang sayap masuk ke kelas ini.
Ternasuk kaki hewan, jejak hewan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '591.598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '591.598',
            'Hewan-hewan di Indonesia, Binatang-binatang di Indonesia, Satwa di Indonesia, Fauna di Indonesia',
            NULL,
            '591.598 Hewan-hewan di Indonesia, Binatang-binatang di Indonesia, Satwa di Indonesia, Fauna di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '591.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hewan-hewan khas Indonesia, binatang-binatang khas Indonesia, satwa khas Indonesia, fauna khas Indonesia masuk ke kelas ini."},{"type":"note","text":"Sejarah zoologi di Indonesia, sejarah ilmu hewan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 591.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: hewan di Makassar 591.95984771, binatang di Kota Palembang 591.959816162."},{"type":"note","text":"Invertebrata, Avertebrata"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":5,"raw_title":"591.598 Hewan-hewan di Indonesia, Binatang-binatang di Indonesia, Satwa di Indonesia, Fauna di Indonesia"}]'::jsonb,
            5,
            'Hewan-hewan khas Indonesia, binatang-binatang khas Indonesia, satwa khas Indonesia, fauna khas Indonesia masuk ke kelas ini.
Sejarah zoologi di Indonesia, sejarah ilmu hewan di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 591.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: hewan di Makassar 591.95984771, binatang di Kota Palembang 591.959816162.
Invertebrata, Avertebrata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '598.07234598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '598.07234598',
            'Pengawasan Burung di Indonesia, Penangkaran Burung di Indonesia',
            NULL,
            '598.07234598 Pengawasan Burung di Indonesia, Penangkaran Burung di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '598.07234' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 598.07234 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pengawasan burung di Surabaya 598.072345982861, penangkaran burung di Banyuwangi 598.072345982882."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":11,"raw_title":"598.07234598 Pengawasan Burung di Indonesia, Penangkaran Burung di Indonesia"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 598.07234 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pengawasan burung di Surabaya 598.072345982861, penangkaran burung di Banyuwangi 598.072345982882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.22',
            'Macropodidae',
            NULL,
            '599.22 Macropodidae',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Karya komprehensif tentang kanguru masuk ke kelas ini."},{"type":"note","text":"Begitu juga kanguru, kanguru pohon, kanguru abu-abu, wallaby, kanguru merah, wallaroos."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.22 Macropodidae"}]'::jsonb,
            13,
            'Karya komprehensif tentang kanguru masuk ke kelas ini.
Begitu juga kanguru, kanguru pohon, kanguru abu-abu, wallaby, kanguru merah, wallaroos.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.23',
            'Australia Possum',
            NULL,
            '599.23 Australia Possum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Phalangeroidea masuk ke kelas ini."},{"type":"note","text":"Begitu juga possum, kuskus."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.23 Australia Possum"}]'::jsonb,
            13,
            'Phalangeroidea masuk ke kelas ini.
Begitu juga possum, kuskus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.24',
            'Vombatidae, Wombat',
            NULL,
            '599.24 Vombatidae, Wombat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.24 Vombatidae, Wombat"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.25',
            'Phascolarctidae, Koala',
            NULL,
            '599.25 Phascolarctidae, Koala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.25 Phascolarctidae, Koala"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.26',
            'Pertamelina, Bandicoot',
            NULL,
            '599.26 Pertamelina, Bandicoot',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.26 Pertamelina, Bandicoot"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.27',
            'Marsupicarnivora dan Paucituberculata',
            NULL,
            '599.27 Marsupicarnivora dan Paucituberculata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Opossum, tasmanian devil, moles, numbat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.27 Marsupicarnivora dan Paucituberculata"}]'::jsonb,
            13,
            'Opossum, tasmanian devil, moles, numbat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.29',
            'Monotremata',
            NULL,
            '599.29 Monotremata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Phrototeri masuk ke kelas ini."},{"type":"note","text":"Begitu juga platipus, ekidna."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.29 Monotremata"}]'::jsonb,
            13,
            'Phrototeri masuk ke kelas ini.
Begitu juga platipus, ekidna.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.31',
            'Edentata, Pholidota, Tubulidentata',
            NULL,
            '599.31 Edentata, Pholidota, Tubulidentata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Pangolin, aardvark, kukang, armadilo, hewan pemakan semut, trenggiling masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":13,"raw_title":"599.31 Edentata, Pholidota, Tubulidentata"}]'::jsonb,
            13,
            'Pangolin, aardvark, kukang, armadilo, hewan pemakan semut, trenggiling masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.32',
            'Lagomorpha, Kelinci',
            NULL,
            '599.32 Lagomorpha, Kelinci',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Leporidae, ochotonidae masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.32 Lagomorpha, Kelinci"}]'::jsonb,
            14,
            'Leporidae, ochotonidae masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.33',
            'Insektivora dan Ordo yang Berkaitan',
            NULL,
            '599.33 Insektivora dan Ordo yang Berkaitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Lipotyphla masuk ke kelas ini."},{"type":"inclusion_note","text":"Termasuk solenodon, landak."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.33 Insektivora dan Ordo yang Berkaitan"}]'::jsonb,
            14,
            'Lipotyphla masuk ke kelas ini.
Termasuk solenodon, landak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.35',
            'Rodentia, Hewan Pengerat, Tikus',
            NULL,
            '599.35 Rodentia, Hewan Pengerat, Tikus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Myomorpha, ratus, voles, peromycus, arvicola, muridae masuk ke kelas ini."},{"type":"note","text":"Begitu juga tikus rumah, tikus rawa, mole, tikus rumah, tikus besar, tikus mondok, tikus pohon, gerbil, lemmus, bajing, bajing tanah,"},{"type":"note","text":"guinea pigs, squirrel, chipmunk, tupai, tupai terbang, marmut, trewelu, castor, berang-berang."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.35 Rodentia, Hewan Pengerat, Tikus"}]'::jsonb,
            14,
            'Myomorpha, ratus, voles, peromycus, arvicola, muridae masuk ke kelas ini.
Begitu juga tikus rumah, tikus rawa, mole, tikus rumah, tikus besar, tikus mondok, tikus pohon, gerbil, lemmus, bajing, bajing tanah,
guinea pigs, squirrel, chipmunk, tupai, tupai terbang, marmut, trewelu, castor, berang-berang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.53',
            'Lumba-lumba dan Pesut',
            NULL,
            '599.53 Lumba-lumba dan Pesut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Delphinidae masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.53 Lumba-lumba dan Pesut"}]'::jsonb,
            14,
            'Delphinidae masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.54',
            'Ordo Paus Bergigi Lainnya',
            NULL,
            '599.54 Ordo Paus Bergigi Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Paus putih, paus kerdil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":14,"raw_title":"599.54 Ordo Paus Bergigi Lainnya"}]'::jsonb,
            14,
            'Paus putih, paus kerdil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.55',
            'Sirenia, Sapi Laut',
            NULL,
            '599.55 Sirenia, Sapi Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Trichechidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga duyung, dugong."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.55 Sirenia, Sapi Laut"}]'::jsonb,
            15,
            'Trichechidae masuk ke kelas ini.
Begitu juga duyung, dugong.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.63',
            'Artiodactyla, Ungulata Berkuku Genap',
            NULL,
            '599.63 Artiodactyla, Ungulata Berkuku Genap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Ruminantia, suidae, tayassuidae, hippopotamidae, camelidae, giraffidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga babi, celeng, babirusa, warthog, babi hutan, anoa, kuda nil, unta, llama, guanaco, okapi, jerapah."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.63 Artiodactyla, Ungulata Berkuku Genap"}]'::jsonb,
            15,
            'Ruminantia, suidae, tayassuidae, hippopotamidae, camelidae, giraffidae masuk ke kelas ini.
Begitu juga babi, celeng, babirusa, warthog, babi hutan, anoa, kuda nil, unta, llama, guanaco, okapi, jerapah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.64',
            'Bovidae',
            NULL,
            '599.64 Bovidae',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Bovinae, cephalophinae, hippotraginae, antilopinae, caprinae masuk ke kelas ini."},{"type":"note","text":"Begitu juga antelop, sapi, lembu, kerbau, banteng, ox, yak, bison, x, wildebeest, impala. kambing gunung, springbok, domba, biri-biri,"},{"type":"note","text":"kambing."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.64 Bovidae"}]'::jsonb,
            15,
            'Bovinae, cephalophinae, hippotraginae, antilopinae, caprinae masuk ke kelas ini.
Begitu juga antelop, sapi, lembu, kerbau, banteng, ox, yak, bison, x, wildebeest, impala. kambing gunung, springbok, domba, biri-biri,
kambing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.65',
            'Cervidae, Rusa',
            NULL,
            '599.65 Cervidae, Rusa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Odocoileus, cervus, alces, capreolus masuk ke kelas ini."},{"type":"note","text":"Begitu juga rusa kutub, kijang, menjangan, karibu, reindeer."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.65 Cervidae, Rusa"}]'::jsonb,
            15,
            'Odocoileus, cervus, alces, capreolus masuk ke kelas ini.
Begitu juga rusa kutub, kijang, menjangan, karibu, reindeer.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.66',
            'Perissodactyla, Ungulata Berkuku Ganjil',
            NULL,
            '599.66 Perissodactyla, Ungulata Berkuku Ganjil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tapiridae, equidae, rhinocerotidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga kuda, kuda liar, mustang, zebra, badak, tapir."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.66 Perissodactyla, Ungulata Berkuku Ganjil"}]'::jsonb,
            15,
            'Tapiridae, equidae, rhinocerotidae masuk ke kelas ini.
Begitu juga kuda, kuda liar, mustang, zebra, badak, tapir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.67',
            'Proboscidea, Gajah',
            NULL,
            '599.67 Proboscidea, Gajah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Loxodonta masuk ke kelas ini."},{"type":"note","text":"Begitu juga gajah asia, gajah afrika."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.67 Proboscidea, Gajah"}]'::jsonb,
            15,
            'Loxodonta masuk ke kelas ini.
Begitu juga gajah asia, gajah afrika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.68',
            'Hyracoidea',
            NULL,
            '599.68 Hyracoidea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hyrax masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":15,"raw_title":"599.68 Hyracoidea"}]'::jsonb,
            15,
            'Hyrax masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.74',
            'Feloidea',
            NULL,
            '599.74 Feloidea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Viverridea, hyaenidea masuk ke kelas ini."},{"type":"note","text":"Begitu juga fossa, mongooses, hyena, civetta, musang."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.74 Feloidea"}]'::jsonb,
            16,
            'Viverridea, hyaenidea masuk ke kelas ini.
Begitu juga fossa, mongooses, hyena, civetta, musang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.75',
            'Felidae, Kucing',
            NULL,
            '599.75 Felidae, Kucing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Felis, lynx, panthera, acinonyx masuk ke kelas ini."},{"type":"note","text":"Begitu juga macan, harimau, macan tutul, ocelot, panther, macan kumbang, puma, singa, kucing liar, jaguar, kucing besar, cheetah."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.75 Felidae, Kucing"}]'::jsonb,
            16,
            'Felis, lynx, panthera, acinonyx masuk ke kelas ini.
Begitu juga macan, harimau, macan tutul, ocelot, panther, macan kumbang, puma, singa, kucing liar, jaguar, kucing besar, cheetah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.76',
            'Canoidea',
            NULL,
            '599.76 Canoidea',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Procyonidae, mustelidae, melinae, mellivorinae, mephitinae, lutrinae masuk ke kelas ini."},{"type":"note","text":"Begitu juga wolverine, zorilla, weasel, cerpelei, sigung, rakun, linsang air, luak, garangan."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.76 Canoidea"}]'::jsonb,
            16,
            'Procyonidae, mustelidae, melinae, mellivorinae, mephitinae, lutrinae masuk ke kelas ini.
Begitu juga wolverine, zorilla, weasel, cerpelei, sigung, rakun, linsang air, luak, garangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.77',
            'Canidae, Anjing',
            NULL,
            '599.77 Canidae, Anjing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Canis, vulpes masuk ke kelas ini."},{"type":"note","text":"Begitu juga anjing liar, dingo, jackal, coyote, serigala, rubah."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.77 Canidae, Anjing"}]'::jsonb,
            16,
            'Canis, vulpes masuk ke kelas ini.
Begitu juga anjing liar, dingo, jackal, coyote, serigala, rubah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.78',
            'Ursidae, Beruang',
            NULL,
            '599.78 Ursidae, Beruang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Ursus, ailuropoda masuk ke kelas ini."},{"type":"note","text":"Begitu juga beruang grizzly, beruang coklat, beruang kutub, panda, panda raksasa."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.78 Ursidae, Beruang"}]'::jsonb,
            16,
            'Ursus, ailuropoda masuk ke kelas ini.
Begitu juga beruang grizzly, beruang coklat, beruang kutub, panda, panda raksasa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.79',
            'Karnivora Laut',
            NULL,
            '599.79 Karnivora Laut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Phocidae, phoca, halichoerus, miroung, monachus, otariidae, odobenidae masuk ke kelas ini."},{"type":"note","text":"Begitu juga singa laut, anjing laut, gajah laut, walrus."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":16,"raw_title":"599.79 Karnivora Laut"}]'::jsonb,
            16,
            'Phocidae, phoca, halichoerus, miroung, monachus, otariidae, odobenidae masuk ke kelas ini.
Begitu juga singa laut, anjing laut, gajah laut, walrus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.86',
            'Cercopithecidae',
            NULL,
            '599.86 Cercopithecidae',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Carcopithecus, papio masuk ke kelas ini."},{"type":"note","text":"Begitu juga macaca, baboon, monyet salju."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.86 Cercopithecidae"}]'::jsonb,
            17,
            'Carcopithecus, papio masuk ke kelas ini.
Begitu juga macaca, baboon, monyet salju.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.88',
            'Hominidae and Hylobatidae, Kera Raksasa',
            NULL,
            '599.88 Hominidae and Hylobatidae, Kera Raksasa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Hominoidea, hylobates masuk ke kelas ini."},{"type":"note","text":"Begitu juga gibbons, siamang, pongo, orangutan, gorila, simpanse."},{"type":"note","text":"Homo Sapiens, Manusia"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.88 Hominidae and Hylobatidae, Kera Raksasa"}]'::jsonb,
            17,
            'Hominoidea, hylobates masuk ke kelas ini.
Begitu juga gibbons, siamang, pongo, orangutan, gorila, simpanse.
Homo Sapiens, Manusia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.93',
            'Genetika, Karakteristik Jenis Kelamin dan Umur, Evolusi Manusia',
            NULL,
            '599.93 Genetika, Karakteristik Jenis Kelamin dan Umur, Evolusi Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Genetika, karakteristik jenis kelamin dan umur, evolusi homo sapiens masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.93 Genetika, Karakteristik Jenis Kelamin dan Umur, Evolusi Manusia"}]'::jsonb,
            17,
            'Genetika, karakteristik jenis kelamin dan umur, evolusi homo sapiens masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.94',
            'Antropometri',
            NULL,
            '599.94 Antropometri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Variasi gigi, kulit, dan tulang manusia, variasi gigi, kulit, dan tulang homo sapiens masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.94 Antropometri"}]'::jsonb,
            17,
            'Variasi gigi, kulit, dan tulang manusia, variasi gigi, kulit, dan tulang homo sapiens masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.95',
            'Ekologi Biologikal Manusia',
            NULL,
            '599.95 Ekologi Biologikal Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Pengaruh lingkungan terhadap fisik, efek pigmentasi, warna kulit manusia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.95 Ekologi Biologikal Manusia"}]'::jsonb,
            18,
            'Pengaruh lingkungan terhadap fisik, efek pigmentasi, warna kulit manusia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.97',
            'Fisikal Etnologi, Ras Manusia',
            NULL,
            '599.97 Fisikal Etnologi, Ras Manusia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.97 Fisikal Etnologi, Ras Manusia"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98',
            'Ras Tertentu',
            NULL,
            '599.98 Ras Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 599.98 notasi 1 - 9 dari Tabel 5 ."},{"type":"example","text":"Contoh: ras Celtic 599.98916."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.98 Ras Tertentu"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 599.98 notasi 1 - 9 dari Tabel 5 .
Contoh: ras Celtic 599.98916.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.948'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.948',
            'Kraniologi',
            NULL,
            '599.948 Kraniologi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Kraniologi: ilmu yang mempelajari struktur dan susunan tengkorak manusia."},{"type":"note","text":"Kepala dan wajah manusia, kepala dan wajah homo sapiens masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":17,"raw_title":"599.948 Kraniologi"}]'::jsonb,
            17,
            'Kraniologi: ilmu yang mempelajari struktur dan susunan tengkorak manusia.
Kepala dan wajah manusia, kepala dan wajah homo sapiens masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.949'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.949',
            'Bentuk Manusia, Bentuk Seseorang',
            NULL,
            '599.949 Bentuk Manusia, Bentuk Seseorang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.94' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Cebol, kerdil, raksasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.949 Bentuk Manusia, Bentuk Seseorang"}]'::jsonb,
            18,
            'Cebol, kerdil, raksasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9895'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9895',
            'Ras Asia Timur dan Asia Tenggara',
            NULL,
            '599.9895 Ras Asia Timur dan Asia Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Ras Asia, etnis Asia, manusia Asia, orang Asia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.9895 Ras Asia Timur dan Asia Tenggara"}]'::jsonb,
            18,
            'Ras Asia, etnis Asia, manusia Asia, orang Asia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98951'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98951',
            'Ras Cina, Etnis Tionghoa',
            NULL,
            '599.98951 Ras Cina, Etnis Tionghoa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9895' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Tionghoa, orang Tionghoa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.98951 Ras Cina, Etnis Tionghoa"}]'::jsonb,
            18,
            'Manusia Tionghoa, orang Tionghoa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992',
            'Ras Malaysia, Etnis Melayu',
            NULL,
            '599.98992 Ras Malaysia, Etnis Melayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Melayu, orang Melayu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.98992 Ras Malaysia, Etnis Melayu"}]'::jsonb,
            18,
            'Manusia Melayu, orang Melayu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.989912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.989912',
            'Ras Papua, Etnis Papua',
            NULL,
            '599.989912 Ras Papua, Etnis Papua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Papua, orang Papua masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.989912 Ras Papua, Etnis Papua"}]'::jsonb,
            18,
            'Manusia Papua, orang Papua masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.989922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.989922',
            'Ras Indonesia, Etnis indonesia',
            NULL,
            '599.989922 Ras Indonesia, Etnis indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98992' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Nomor opsional: 599.981 ras Indonesia, etnis Indonesia."},{"type":"note","text":"Manusia Indonesia, orang Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk"},{"type":"note","text":"etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras"},{"type":"note","text":"Amerika Utara."},{"type":"note","text":"Lebih direkomendasikan menggunakan 599.989922 untuk ras Indonesia, etnis Indonesia, manusia Indonesia, orang Indonesia."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":18,"raw_title":"599.989922 Ras Indonesia, Etnis indonesia"}]'::jsonb,
            18,
            'Nomor opsional: 599.981 ras Indonesia, etnis Indonesia.
Manusia Indonesia, orang Indonesia masuk ke kelas ini.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk
etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras
Amerika Utara.
Lebih direkomendasikan menggunakan 599.989922 untuk ras Indonesia, etnis Indonesia, manusia Indonesia, orang Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9899222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9899222',
            'Ras Jawa, Etnis Jawa',
            NULL,
            '599.9899222 Ras Jawa, Etnis Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Jawa, orang Jawa masuk ke kelas ini."},{"type":"note","text":"Begitu juga ras Betawi, etnis Betawi, manusia Betawi, orang Betawi."},{"type":"note","text":"Begitu juga ras Osing, etnis Osing, manusia Osing, orang Osing."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.9899222 Ras Jawa, Etnis Jawa"}]'::jsonb,
            19,
            'Manusia Jawa, orang Jawa masuk ke kelas ini.
Begitu juga ras Betawi, etnis Betawi, manusia Betawi, orang Betawi.
Begitu juga ras Osing, etnis Osing, manusia Osing, orang Osing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9899224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9899224',
            'Ras Sumatera, Etnis Sumatera',
            NULL,
            '599.9899224 Ras Sumatera, Etnis Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Sumatera, orang Sumatera masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.9899224 Ras Sumatera, Etnis Sumatera"}]'::jsonb,
            19,
            'Manusia Sumatera, orang Sumatera masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9899225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9899225',
            'Ras Kalimantan, Etnis Kalimantan',
            NULL,
            '599.9899225 Ras Kalimantan, Etnis Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Kalimantan, orang Kalimantan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ras Dayak, etnis Dayak, manusia Dayak, orang Dayak."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.9899225 Ras Kalimantan, Etnis Kalimantan"}]'::jsonb,
            20,
            'Manusia Kalimantan, orang Kalimantan masuk ke kelas ini.
Begitu juga ras Dayak, etnis Dayak, manusia Dayak, orang Dayak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.9899226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.9899226',
            'Ras Sulawesi, Etnis Sulawesi',
            NULL,
            '599.9899226 Ras Sulawesi, Etnis Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Sulawesi, orang Sulawesi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.9899226 Ras Sulawesi, Etnis Sulawesi"}]'::jsonb,
            20,
            'Manusia Sulawesi, orang Sulawesi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992232',
            'Ras Sunda, Etnis Sunda',
            NULL,
            '599.98992232 Ras Sunda, Etnis Sunda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Sunda, orang Sunda masuk ke kelas ini."},{"type":"note","text":"Begitu juga ras Baduy, etnis Baduy, manusia Baduy, orang Baduy."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.98992232 Ras Sunda, Etnis Sunda"}]'::jsonb,
            19,
            'Manusia Sunda, orang Sunda masuk ke kelas ini.
Begitu juga ras Baduy, etnis Baduy, manusia Baduy, orang Baduy.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992234',
            'Ras Madura, Etnis Madura',
            NULL,
            '599.98992234 Ras Madura, Etnis Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Madura, orang Madura masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.98992234 Ras Madura, Etnis Madura"}]'::jsonb,
            19,
            'Manusia Madura, orang Madura masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992238',
            'Ras Bali, Etnis Bali',
            NULL,
            '599.98992238 Ras Bali, Etnis Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.989922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Bali, orang Bali masuk ke kelas ini."},{"type":"note","text":"Begitu juga ras Sasak, etnis Sasak, manusia Sasak, orang Sasak."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.98992238 Ras Bali, Etnis Bali"}]'::jsonb,
            19,
            'Manusia Bali, orang Bali masuk ke kelas ini.
Begitu juga ras Sasak, etnis Sasak, manusia Sasak, orang Sasak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992242',
            'Ras Aceh, Etnis Aceh',
            NULL,
            '599.98992242 Ras Aceh, Etnis Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Aceh, orang Aceh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":19,"raw_title":"599.98992242 Ras Aceh, Etnis Aceh"}]'::jsonb,
            19,
            'Manusia Aceh, orang Aceh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992244',
            'Ras Minangkabau, Etnis Minangkabau',
            NULL,
            '599.98992244 Ras Minangkabau, Etnis Minangkabau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Minangkabau, orang Minangkabau masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.98992244 Ras Minangkabau, Etnis Minangkabau"}]'::jsonb,
            20,
            'Manusia Minangkabau, orang Minangkabau masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992246',
            'Ras Batak, Etnis Batak',
            NULL,
            '599.98992246 Ras Batak, Etnis Batak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Batak, orang Batak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.98992246 Ras Batak, Etnis Batak"}]'::jsonb,
            20,
            'Manusia Batak, orang Batak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992248',
            'Ras Lampung, Etnis Lampung',
            NULL,
            '599.98992248 Ras Lampung, Etnis Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Lampung, orang Lampung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.98992248 Ras Lampung, Etnis Lampung"}]'::jsonb,
            20,
            'Manusia Lampung, orang Lampung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992256',
            'Ras Banjar, Etnis Banjar',
            NULL,
            '599.98992256 Ras Banjar, Etnis Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Banjar, orang Banjar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.98992256 Ras Banjar, Etnis Banjar"}]'::jsonb,
            20,
            'Manusia Banjar, orang Banjar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992262',
            'Ras Bugis, Etnis Bugis',
            NULL,
            '599.98992262 Ras Bugis, Etnis Bugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Bugis, orang Bugis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.98992262 Ras Bugis, Etnis Bugis"}]'::jsonb,
            20,
            'Manusia Bugis, orang Bugis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.98992264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.98992264',
            'Ras Makassar, Etnis Makassar',
            NULL,
            '599.98992264 Ras Makassar, Etnis Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.9899226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Makassar, orang Makassar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":21,"raw_title":"599.98992264 Ras Makassar, Etnis Makassar"}]'::jsonb,
            21,
            'Manusia Makassar, orang Makassar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.989922462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.989922462',
            'Ras Batak Toba, Etnis Batak Toba',
            NULL,
            '599.989922462 Ras Batak Toba, Etnis Batak Toba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Batak Toba, orang Batak Toba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.989922462 Ras Batak Toba, Etnis Batak Toba"}]'::jsonb,
            20,
            'Manusia Batak Toba, orang Batak Toba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '599.989922466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '599.989922466',
            'Ras Batak Dairi, Etnis Batak Dairi, Ras Pakpak, Etnis Pakpak',
            NULL,
            '599.989922466 Ras Batak Dairi, Etnis Batak Dairi, Ras Pakpak, Etnis Pakpak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '599.98992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Hewan, Zoologi"},{"type":"note","text":"Manusia Batak Dairi Pakpak, orang Batak Dairi Pakpak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 590-599.pdf","page":20,"raw_title":"599.989922466 Ras Batak Dairi, Etnis Batak Dairi, Ras Pakpak, Etnis Pakpak"}]'::jsonb,
            20,
            'Manusia Batak Dairi Pakpak, orang Batak Dairi Pakpak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 590–599 (Hewan / Zoologi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
