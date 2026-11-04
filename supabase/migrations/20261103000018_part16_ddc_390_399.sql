-- ====================================================================
-- Maktabah Elektronik — DDC 390–399 (Adat Istiadat, Etiket & Folklor) (Bagian 16 dari 16)
-- Total Entri: 88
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390',
            'Adat Istiadat, Etiket, Folklor',
            NULL,
            '390 Adat Istiadat, Etiket, Folklor',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang seremoni dan ritual, seremonial dan perayaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang adat dan kebiasaan."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390 Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            1,
            'Karya interdisipliner tentang seremoni dan ritual, seremonial dan perayaan masuk ke kelas ini.
Begitu juga karya komprehensif tentang adat dan kebiasaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.01',
            'Filsafat dan Teori Adat Istiadat, Etiket, Folklore',
            NULL,
            '390.01 Filsafat dan Teori Adat Istiadat, Etiket, Folklore',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.01 Filsafat dan Teori Adat Istiadat, Etiket, Folklore"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.1',
            'Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Status Ekonomi',
            NULL,
            '390.1 Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Status Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"390.1 Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Status Ekonomi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.01 - 390.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.01 - 390.09',
            'Subdivisi Standar dari Adat Istiadat, Etiket, Folklore',
            NULL,
            '390.01 - 390.09 Subdivisi Standar dari Adat Istiadat, Etiket, Folklore',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.01 - 390.09 Subdivisi Standar dari Adat Istiadat, Etiket, Folklore"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.2',
            'Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Kelas Sosial',
            NULL,
            '390.2 Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Kelas Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat istiadat kaum bangsawan, adat istiadat rakyat biasa masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"390.2 Adat Istiadat dan Kebiasaan Masyarakat Berdasarkan Kelas Sosial"}]'::jsonb,
            2,
            'Adat istiadat kaum bangsawan, adat istiadat rakyat biasa masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.03',
            'Kamus Adat Istiadat, Ensiklopedia Adat Istiadat, Konkordans Adat Istiadat, Kamus Etiket, Ensiklopedia Etiket,',
            NULL,
            '390.03 Kamus Adat Istiadat, Ensiklopedia Adat Istiadat, Konkordans Adat Istiadat, Kamus Etiket, Ensiklopedia Etiket,',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Konkordans Etiket, Kamus Folklor, Ensiklopedia Folklor, Konkordans Folklore"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.03 Kamus Adat Istiadat, Ensiklopedia Adat Istiadat, Konkordans Adat Istiadat, Kamus Etiket, Ensiklopedia Etiket,"}]'::jsonb,
            1,
            'Konkordans Etiket, Kamus Folklor, Ensiklopedia Folklor, Konkordans Folklore'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.05',
            'Terbitan Berseri Adat Istiadat, Terbitan Berkala Adat Istiadat',
            NULL,
            '390.05 Terbitan Berseri Adat Istiadat, Terbitan Berkala Adat Istiadat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Majalah adat istiadat, jurnal adat istiadat, buletin adat istiadat, majalah etiket, jurnal etiket, buletin etiket, majalah folklor, jurnal folklor,"},{"type":"note","text":"buletin folklor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.05 Terbitan Berseri Adat Istiadat, Terbitan Berkala Adat Istiadat"}]'::jsonb,
            1,
            'Majalah adat istiadat, jurnal adat istiadat, buletin adat istiadat, majalah etiket, jurnal etiket, buletin etiket, majalah folklor, jurnal folklor,
buletin folklor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.06',
            'Organisasi dan Manajemen Adat Istiadat',
            NULL,
            '390.06 Organisasi dan Manajemen Adat Istiadat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Organisasi dan manajemen etiket, organisasi dan manajemen folklor masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.06 Organisasi dan Manajemen Adat Istiadat"}]'::jsonb,
            1,
            'Organisasi dan manajemen etiket, organisasi dan manajemen folklor masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.07',
            'Pendidikan Adat Istiadat, Pendidikan Etiket, Pendidikan Folklor, Pelatihan Adat Istiadat, Pelatihan Etiket, Pelatihan',
            NULL,
            '390.07 Pendidikan Adat Istiadat, Pendidikan Etiket, Pendidikan Folklor, Pelatihan Adat Istiadat, Pelatihan Etiket, Pelatihan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":1,"raw_title":"390.07 Pendidikan Adat Istiadat, Pendidikan Etiket, Pendidikan Folklor, Pelatihan Adat Istiadat, Pelatihan Etiket, Pelatihan"}]'::jsonb,
            1,
            'Folklor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '390.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '390.09',
            'Sejarah Adat Istiadat, Sejarah Etiket, Sejarah Folklor, Lokasi Geografis Tertentu Adat Istiadat, Lokasi Geografis Tertentu',
            NULL,
            '390.09 Sejarah Adat Istiadat, Sejarah Etiket, Sejarah Folklor, Lokasi Geografis Tertentu Adat Istiadat, Lokasi Geografis Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Etiket, Lokasi Geografis Tertentu Folklor"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: adat istiadat, etiket, folklor di Indonesia 390.09598; sejarah adat istiadat, etiket, folklor di Indonesia 390.09598."},{"type":"note","text":"Adat Istiadat, Adat Resam"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"390.09 Sejarah Adat Istiadat, Sejarah Etiket, Sejarah Folklor, Lokasi Geografis Tertentu Adat Istiadat, Lokasi Geografis Tertentu"}]'::jsonb,
            2,
            'Etiket, Lokasi Geografis Tertentu Folklor
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: adat istiadat, etiket, folklor di Indonesia 390.09598; sejarah adat istiadat, etiket, folklor di Indonesia 390.09598.
Adat Istiadat, Adat Resam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391',
            'Adat Istiadat Berpakaian dan Penampilan Personal',
            NULL,
            '391 Adat Istiadat Berpakaian dan Penampilan Personal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Mode, kostum, baju, pakaian, pakaian adat, pakaian tradisional masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya interdisipliner tentang pakaian dan garmen."},{"type":"exclusion_note","text":"Jangan digunakan untuk penampilan personal saja; kelaskan di 391.6."},{"type":"exclusion_note","text":"Jangan digunakan untuk batik; kelaskan di 746.662."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"391 Adat Istiadat Berpakaian dan Penampilan Personal"}]'::jsonb,
            2,
            'Mode, kostum, baju, pakaian, pakaian adat, pakaian tradisional masuk ke kelas ini.
Begitu juga karya interdisipliner tentang pakaian dan garmen.
Jangan digunakan untuk penampilan personal saja; kelaskan di 391.6.
Jangan digunakan untuk batik; kelaskan di 746.662.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '392',
            'Adat Istiadat Siklus Kehidupan',
            NULL,
            '392 Adat Istiadat Siklus Kehidupan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"392 Adat Istiadat Siklus Kehidupan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393',
            'Adat Istiadat yang Berhubungan dengan Kematian',
            NULL,
            '393 Adat Istiadat yang Berhubungan dengan Kematian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"393 Adat Istiadat yang Berhubungan dengan Kematian"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394',
            'Adat Istiadat Umum',
            NULL,
            '394 Adat Istiadat Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"394 Adat Istiadat Umum"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '395'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '395',
            'Etiket, Sopan Santun',
            NULL,
            '395 Etiket, Sopan Santun',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya prespektif dan praktik tentang tingkah laku sosial, etiket bersosialisasi dan bermasyarakat, etiket surat-menyurat, etiket"},{"type":"note","text":"bertelepon masuk ke kelas ini."},{"type":"note","text":"Begitu juga sopan santun terhadap orang tua dan orang yang lebih tua."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"395 Etiket, Sopan Santun"}]'::jsonb,
            9,
            'Karya prespektif dan praktik tentang tingkah laku sosial, etiket bersosialisasi dan bermasyarakat, etiket surat-menyurat, etiket
bertelepon masuk ke kelas ini.
Begitu juga sopan santun terhadap orang tua dan orang yang lebih tua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '396'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '396',
            'Tidak digunakan',
            NULL,
            '396 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"396 Tidak digunakan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '397'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '397',
            'Tidak digunakan',
            NULL,
            '397 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"397 Tidak digunakan"}]'::jsonb,
            9,
            'Folklor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398',
            'Folklor',
            NULL,
            '398 Folklor',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"398 Folklor"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '399'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '399',
            'Adat Istiadat dalam Perang dan Diplomasi',
            NULL,
            '399 Adat Istiadat dalam Perang dan Diplomasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '390' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pipa perdamaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":12,"raw_title":"399 Adat Istiadat dalam Perang dan Diplomasi"}]'::jsonb,
            12,
            'Pipa perdamaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.1',
            'Pakaian Adat Laki-laki, Pakaian Adat Pria',
            NULL,
            '391.1 Pakaian Adat Laki-laki, Pakaian Adat Pria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"391.1 Pakaian Adat Laki-laki, Pakaian Adat Pria"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.2',
            'Pakaian Adat Perempuan, Pakaian Adat Wanita',
            NULL,
            '391.2 Pakaian Adat Perempuan, Pakaian Adat Wanita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.2 Pakaian Adat Perempuan, Pakaian Adat Wanita"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.3',
            'Pakaian Adat Anak-anak, Pakaian Adat Remaja',
            NULL,
            '391.3 Pakaian Adat Anak-anak, Pakaian Adat Remaja',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pakaian anak-anak dan remaja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.3 Pakaian Adat Anak-anak, Pakaian Adat Remaja"}]'::jsonb,
            3,
            'Pakaian anak-anak dan remaja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.4',
            'Jenis-jenis Garmen dan Aksesoris Pakaian',
            NULL,
            '391.4 Jenis-jenis Garmen dan Aksesoris Pakaian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang aksesoris pakaian masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.4 Jenis-jenis Garmen dan Aksesoris Pakaian"}]'::jsonb,
            3,
            'Karya interdisipliner tentang aksesoris pakaian masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.5',
            'Gaya Rambut',
            NULL,
            '391.5 Gaya Rambut',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Jenggot, kumis, cambang masuk ke kelas ini."},{"type":"note","text":"Begitu juga wig, rambut palsu."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.5 Gaya Rambut"}]'::jsonb,
            4,
            'Jenggot, kumis, cambang masuk ke kelas ini.
Begitu juga wig, rambut palsu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.6',
            'Penampilan Personal',
            NULL,
            '391.6 Penampilan Personal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Penampilan diri, penampilan pribadi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.6 Penampilan Personal"}]'::jsonb,
            4,
            'Penampilan diri, penampilan pribadi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.7',
            'Perhiasan',
            NULL,
            '391.7 Perhiasan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang perhiasan masuk ke kelas ini."},{"type":"note","text":"Begitu juga seni tindik dan menindik tubuh."},{"type":"note","text":"Begitu juga bros."},{"type":"note","text":"Adat Istiadat Siklus Kehidupan"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"391.7 Perhiasan"}]'::jsonb,
            5,
            'Karya interdisipliner tentang perhiasan masuk ke kelas ini.
Begitu juga seni tindik dan menindik tubuh.
Begitu juga bros.
Adat Istiadat Siklus Kehidupan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.09598',
            'Pakaian Adat Indonesia, Pakaian Tradisional Indonesia',
            NULL,
            '391.09598 Pakaian Adat Indonesia, Pakaian Tradisional Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pakaian nasional Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 391.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: pakaian adat Bali 391.0959862."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"391.09598 Pakaian Adat Indonesia, Pakaian Tradisional Indonesia"}]'::jsonb,
            2,
            'Pakaian nasional Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 391.09 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: pakaian adat Bali 391.0959862.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '392.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '392.1',
            'Adat Istiadat yang Berhubungan dengan Kelahiran',
            NULL,
            '392.1 Adat Istiadat yang Berhubungan dengan Kelahiran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat pemberian nama masuk ke kelas ini."},{"type":"note","text":"Begitu juga piton-piton."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"392.1 Adat Istiadat yang Berhubungan dengan Kelahiran"}]'::jsonb,
            5,
            'Adat pemberian nama masuk ke kelas ini.
Begitu juga piton-piton.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '392.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '392.3',
            'Adat Istiadat yang Berhubungan dengan Tempat Tinggal',
            NULL,
            '392.3 Adat Istiadat yang Berhubungan dengan Tempat Tinggal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"392.3 Adat Istiadat yang Berhubungan dengan Tempat Tinggal"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '392.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '392.4',
            'Adat Istiadat tentang Pacaran dan Pertunangan',
            NULL,
            '392.4 Adat Istiadat tentang Pacaran dan Pertunangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat berpacaran dan bertunangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"392.4 Adat Istiadat tentang Pacaran dan Pertunangan"}]'::jsonb,
            5,
            'Adat berpacaran dan bertunangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '392.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '392.5',
            'Adat Istiadat tentang Pernikahan dan Perkawinan',
            NULL,
            '392.5 Adat Istiadat tentang Pernikahan dan Perkawinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '392' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat gaun pengantin masuk ke kelas ini."},{"type":"note","text":"Begitu juga rias pengantin."},{"type":"note","text":"Adat Istiadat yang Berhubungan dengan Kematian"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":5,"raw_title":"392.5 Adat Istiadat tentang Pernikahan dan Perkawinan"}]'::jsonb,
            5,
            'Adat gaun pengantin masuk ke kelas ini.
Begitu juga rias pengantin.
Adat Istiadat yang Berhubungan dengan Kematian'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393.1',
            'Pemakaman dan Penguburan',
            NULL,
            '393.1 Pemakaman dan Penguburan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '393' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat istiadat tentang makam dan kuburan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"393.1 Pemakaman dan Penguburan"}]'::jsonb,
            6,
            'Adat istiadat tentang makam dan kuburan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393.2',
            'Kremasi',
            NULL,
            '393.2 Kremasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '393' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat istiadat pembakaran mayat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"393.2 Kremasi"}]'::jsonb,
            6,
            'Adat istiadat pembakaran mayat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393.3',
            'Pembalsaman, Mumifikasi, Mumi',
            NULL,
            '393.3 Pembalsaman, Mumifikasi, Mumi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '393' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pengawetan mayat, pembuatan mumi/mummi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"393.3 Pembalsaman, Mumifikasi, Mumi"}]'::jsonb,
            6,
            'Pengawetan mayat, pembuatan mumi/mummi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393.4',
            'Pembongkaran Makam',
            NULL,
            '393.4 Pembongkaran Makam',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '393' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"393.4 Pembongkaran Makam"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '393.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '393.9',
            'Berkabung',
            NULL,
            '393.9 Berkabung',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '393' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat istiadat belasungkawa, ungkapan dan kunjungan duka cita masuk ke kelas ini."},{"type":"note","text":"Adat Istiadat Umum"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"393.9 Berkabung"}]'::jsonb,
            6,
            'Adat istiadat belasungkawa, ungkapan dan kunjungan duka cita masuk ke kelas ini.
Adat Istiadat Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.1',
            'Adat Istiadat yang Berhubungan dengan Makanan dan Minuman',
            NULL,
            '394.1 Adat Istiadat yang Berhubungan dengan Makanan dan Minuman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Kenduri, nasi tumpeng, sesajen masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"394.1 Adat Istiadat yang Berhubungan dengan Makanan dan Minuman"}]'::jsonb,
            6,
            'Kenduri, nasi tumpeng, sesajen masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.2',
            'Peristiwa dan Acara Khusus',
            NULL,
            '394.2 Peristiwa dan Acara Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Peringatan-peringatan, festival masuk ke kelas ini."},{"type":"note","text":"Begitu juga peringatan hari ulang tahun."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.2 Peristiwa dan Acara Khusus"}]'::jsonb,
            7,
            'Peringatan-peringatan, festival masuk ke kelas ini.
Begitu juga peringatan hari ulang tahun.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.3',
            'Adat Istiadat yang Bersifat Hiburan',
            NULL,
            '394.3 Adat Istiadat yang Bersifat Hiburan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Permainan tradisional dan dolanan anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.3 Adat Istiadat yang Bersifat Hiburan"}]'::jsonb,
            8,
            'Permainan tradisional dan dolanan anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.4',
            'Upacara-upacara Resmi',
            NULL,
            '394.4 Upacara-upacara Resmi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Upacara kerajaan, inaugurasi/upacara pelantikan, upacara penyambutan tamu negara, upacara perayaan kemenangan masuk ke kelas"},{"type":"note","text":"ini."},{"type":"note","text":"Begitu juga upacara bendera."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.4 Upacara-upacara Resmi"}]'::jsonb,
            8,
            'Upacara kerajaan, inaugurasi/upacara pelantikan, upacara penyambutan tamu negara, upacara perayaan kemenangan masuk ke kelas
ini.
Begitu juga upacara bendera.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.5',
            'Pawai dan Arak-arakan, Prosesi, Parade',
            NULL,
            '394.5 Pawai dan Arak-arakan, Prosesi, Parade',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Flash mob masuk ke kelas ini."},{"type":"note","text":"Begitu juga ondel-ondel Betawi, reyog/reog Ponorogo, ogoh-ogoh Bali, barongsai."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.5 Pawai dan Arak-arakan, Prosesi, Parade"}]'::jsonb,
            8,
            'Flash mob masuk ke kelas ini.
Begitu juga ondel-ondel Betawi, reyog/reog Ponorogo, ogoh-ogoh Bali, barongsai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.6',
            'Pekan Raya',
            NULL,
            '394.6 Pekan Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya komprehensif tentang pekan raya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.6 Pekan Raya"}]'::jsonb,
            8,
            'Karya komprehensif tentang pekan raya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.7',
            'Adat istiadat dan Kebiasaan Ksatria',
            NULL,
            '394.7 Adat istiadat dan Kebiasaan Ksatria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.7 Adat istiadat dan Kebiasaan Ksatria"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.8',
            'Adat Istiadat Duel, Perkelahian dan Adat Istiadat Bunuh Diri',
            NULL,
            '394.8 Adat Istiadat Duel, Perkelahian dan Adat Istiadat Bunuh Diri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Carok, harakiri, seppuku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.8 Adat Istiadat Duel, Perkelahian dan Adat Istiadat Bunuh Diri"}]'::jsonb,
            8,
            'Carok, harakiri, seppuku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.9',
            'Adat Istiadat Kanibal, Kanibalisme',
            NULL,
            '394.9 Adat Istiadat Kanibal, Kanibalisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Etiket, Sopan Santun"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"394.9 Adat Istiadat Kanibal, Kanibalisme"}]'::jsonb,
            9,
            'Etiket, Sopan Santun'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.2691 - 394.2699'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.2691 - 394.2699',
            'Hari Libur di Lokasi Tertentu',
            NULL,
            '394.2691 - 394.2699 Hari Libur di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Tambahkan pada nomor dasar 394.269 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: hari libur di Meksiko 394.26972."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.2691 - 394.2699 Hari Libur di Lokasi Tertentu"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 394.269 notasi 1 - 9 dari Tabel 2 .
Contoh: hari libur di Meksiko 394.26972.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '395.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '395.54',
            'Etika di Meja Makan',
            NULL,
            '395.54 Etika di Meja Makan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '395' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"395.54 Etika di Meja Makan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.2',
            'Cerita Rakyat, Dongeng, Mitos, Mitologi',
            NULL,
            '398.2 Cerita Rakyat, Dongeng, Mitos, Mitologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Sosiologi folklor, sastra rakyat masuk ke kelas ini."},{"type":"note","text":"Begitu juga mendongeng, legenda, hewan-hewan mitologi."},{"type":"example","text":"Contoh: naga, unicorn, phoenix dan makhluk siluman lainnya."},{"type":"exclusion_note","text":"Jangan digunakan untuk mitos yang berhubungan dengan agama; kelaskan di 201."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"398.2 Cerita Rakyat, Dongeng, Mitos, Mitologi"}]'::jsonb,
            9,
            'Sosiologi folklor, sastra rakyat masuk ke kelas ini.
Begitu juga mendongeng, legenda, hewan-hewan mitologi.
Contoh: naga, unicorn, phoenix dan makhluk siluman lainnya.
Jangan digunakan untuk mitos yang berhubungan dengan agama; kelaskan di 201.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.6',
            'Teka-teki Tradisional, Tebak-tebakan',
            NULL,
            '398.6 Teka-teki Tradisional, Tebak-tebakan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang teka-teki ditinjau dari segi kesusastraan; kelaskan di 808.882."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.6 Teka-teki Tradisional, Tebak-tebakan"}]'::jsonb,
            11,
            'Jangan digunakan untuk karya interdisipliner tentang teka-teki ditinjau dari segi kesusastraan; kelaskan di 808.882.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.7',
            'Humor dan Gurauan',
            NULL,
            '398.7 Humor dan Gurauan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Lelucon, plesetan, kelirumologi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk retorik humor; kelaskan di 808.7."},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817."},{"type":"exclusion_note","text":"Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827, dan lain-lain sesuai dengan bahasa kesusastraan"},{"type":"note","text":"masing-masing."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.7 Humor dan Gurauan"}]'::jsonb,
            11,
            'Lelucon, plesetan, kelirumologi masuk ke kelas ini.
Jangan digunakan untuk retorik humor; kelaskan di 808.7.
Jangan digunakan untuk humor dalam kesusastraan Indonesia; kelaskan di 899.2217 atau nomor opsional 817.
Jangan digunakan untuk humor dalam kesusastraan Inggris; kelaskan di 827, dan lain-lain sesuai dengan bahasa kesusastraan
masing-masing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.8',
            'Rima, Pantun',
            NULL,
            '398.8 Rima, Pantun',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Gurindam, yel-yel masuk ke kelas ini."},{"type":"note","text":"Begitu juga lagu nina bobo."},{"type":"note","text":"Tambahkan pada nomor dasar 398.8 notasi 1 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: rima Jepang 398.856, pantun Melayu 398.89928."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.8 Rima, Pantun"}]'::jsonb,
            11,
            'Gurindam, yel-yel masuk ke kelas ini.
Begitu juga lagu nina bobo.
Tambahkan pada nomor dasar 398.8 notasi 1 - 9 dari Tabel 6 .
Contoh: rima Jepang 398.856, pantun Melayu 398.89928.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.9',
            'Peribahasa',
            NULL,
            '398.9 Peribahasa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pepatah, kata mutiara, majas masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.9 notasi 1 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: peribahasa Prancis 398.941, pepatah Arab 398.9927."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":12,"raw_title":"398.9 Peribahasa"}]'::jsonb,
            12,
            'Pepatah, kata mutiara, majas masuk ke kelas ini.
Tambahkan pada nomor dasar 398.9 notasi 1 - 9 dari Tabel 6 .
Contoh: peribahasa Prancis 398.941, pepatah Arab 398.9927.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.41',
            'Kutukan',
            NULL,
            '398.41 Kutukan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.41 Kutukan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.2093 - 398.2099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.2093 - 398.2099',
            'Cerita Rakyat dari Lokasi Tertentu',
            NULL,
            '398.2093 - 398.2099 Cerita Rakyat dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Dongeng, mitos, mitologi dari lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.209 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: cerita rakyat dari Prancis 398.20944."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":9,"raw_title":"398.2093 - 398.2099 Cerita Rakyat dari Lokasi Tertentu"}]'::jsonb,
            9,
            'Dongeng, mitos, mitologi dari lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 398.209 notasi 3 - 9 dari Tabel 2 .
Contoh: cerita rakyat dari Prancis 398.20944.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.24093 - 398.24099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.24093 - 398.24099',
            'Fabel dari Lokasi Tertentu',
            NULL,
            '398.24093 - 398.24099 Fabel dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita hewan dan tumbuhan dari lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.2409 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: fabel dari Italia 398.240945."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.24093 - 398.24099 Fabel dari Lokasi Tertentu"}]'::jsonb,
            10,
            'Cerita hewan dan tumbuhan dari lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 398.2409 notasi 3 - 9 dari Tabel 2 .
Contoh: fabel dari Italia 398.240945.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.25093 - 398.25099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.25093 - 398.25099',
            'Cerita Hantu, Cerita Horor dari Lokasi Tertentu',
            NULL,
            '398.25093 - 398.25099 Cerita Hantu, Cerita Horor dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita seram dari lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.2509 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: cerita hantu dari Rumania 398.2509498."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.25093 - 398.25099 Cerita Hantu, Cerita Horor dari Lokasi Tertentu"}]'::jsonb,
            10,
            'Cerita seram dari lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 398.2509 notasi 3 - 9 dari Tabel 2 .
Contoh: cerita hantu dari Rumania 398.2509498.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.41',
            'Dasi',
            NULL,
            '391.41 Dasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Bandana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.41 Dasi"}]'::jsonb,
            3,
            'Bandana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.43',
            'Penutup Kepala',
            NULL,
            '391.43 Penutup Kepala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang penutup kepala masuk ke kelas ini."},{"type":"note","text":"Begitu juga topi, helm, masker, topeng, kopiah, blankon, kerpus, kopiah, songkok, jilbab, kerudung."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.43 Penutup Kepala"}]'::jsonb,
            4,
            'Karya interdisipliner tentang penutup kepala masuk ke kelas ini.
Begitu juga topi, helm, masker, topeng, kopiah, blankon, kerpus, kopiah, songkok, jilbab, kerudung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.44',
            'Syal, Selendang, Saputangan, Sabuk',
            NULL,
            '391.44 Syal, Selendang, Saputangan, Sabuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Payung masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.44 Syal, Selendang, Saputangan, Sabuk"}]'::jsonb,
            4,
            'Payung masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.45',
            'Kancing',
            NULL,
            '391.45 Kancing',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang kancing masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.45 Kancing"}]'::jsonb,
            4,
            'Karya interdisipliner tentang kancing masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.48',
            'Seragam',
            NULL,
            '391.48 Seragam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Pakaian resmi, baju dinas, seragam sekolah, seragam kerja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk seragam militer; kelaskan di 355.14."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.48 Seragam"}]'::jsonb,
            4,
            'Pakaian resmi, baju dinas, seragam sekolah, seragam kerja masuk ke kelas ini.
Jangan digunakan untuk seragam militer; kelaskan di 355.14.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.64',
            'Kebersihan Pribadi',
            NULL,
            '391.64 Kebersihan Pribadi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat istiadat tentang mandi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.64 Kebersihan Pribadi"}]'::jsonb,
            4,
            'Adat istiadat tentang mandi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.65',
            'Tattoo dan Skarifikasi',
            NULL,
            '391.65 Tattoo dan Skarifikasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Seni merajah tubuh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.65 Tattoo dan Skarifikasi"}]'::jsonb,
            4,
            'Seni merajah tubuh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.412',
            'Sarung Tangan',
            NULL,
            '391.412 Sarung Tangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang sarung tangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.412 Sarung Tangan"}]'::jsonb,
            3,
            'Karya interdisipliner tentang sarung tangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.413',
            'Alas Kaki',
            NULL,
            '391.413 Alas Kaki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.41' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang alas kaki masuk ke kelas ini."},{"type":"note","text":"Begitu juga sepatu, sandal, boot."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.413 Alas Kaki"}]'::jsonb,
            3,
            'Karya interdisipliner tentang alas kaki masuk ke kelas ini.
Begitu juga sepatu, sandal, boot.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.423',
            'Pakaian Dalam',
            NULL,
            '391.423 Pakaian Dalam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang pakaian dalam masuk ke kelas ini."},{"type":"note","text":"Begitu juga cawat, koteka."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.423 Pakaian Dalam"}]'::jsonb,
            3,
            'Karya interdisipliner tentang pakaian dalam masuk ke kelas ini.
Begitu juga cawat, koteka.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.426',
            'Pakaian Tidur, Pakaian Malam',
            NULL,
            '391.426 Pakaian Tidur, Pakaian Malam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Karya interdisipliner tentang pakaian malam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":4,"raw_title":"391.426 Pakaian Tidur, Pakaian Malam"}]'::jsonb,
            4,
            'Karya interdisipliner tentang pakaian malam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.109598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.109598',
            'Pakaian Adat Indonesia untuk Laki-laki',
            NULL,
            '391.109598 Pakaian Adat Indonesia untuk Laki-laki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Tambahkan pada nomor dasar 391.109 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: sarung Samarinda 391.1095983831, koteka pakaian adat dari Papua 391.1095988."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":2,"raw_title":"391.109598 Pakaian Adat Indonesia untuk Laki-laki"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 391.109 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: sarung Samarinda 391.1095983831, koteka pakaian adat dari Papua 391.1095988.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '391.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '391.209598',
            'Pakaian Adat Indonesia untuk Perempuan',
            NULL,
            '391.209598 Pakaian Adat Indonesia untuk Perempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '391.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Tambahkan pada nomor dasar 391.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: kebaya pakaian adat wanita Jawa 391.2095982."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":3,"raw_title":"391.209598 Pakaian Adat Indonesia untuk Perempuan"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 391.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: kebaya pakaian adat wanita Jawa 391.2095982.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.14',
            'Adat Istiadat yang Berhubungan dengan Penggunaan Obat',
            NULL,
            '394.14 Adat Istiadat yang Berhubungan dengan Penggunaan Obat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Adat penggunaan tembakau masuk ke kelas ini."},{"type":"note","text":"Begitu juga adat penggunaan sirih menyirih, menginang."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"394.14 Adat Istiadat yang Berhubungan dengan Penggunaan Obat"}]'::jsonb,
            6,
            'Adat penggunaan tembakau masuk ke kelas ini.
Begitu juga adat penggunaan sirih menyirih, menginang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.15',
            'Upacara Minum Teh',
            NULL,
            '394.15 Upacara Minum Teh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Acara minum teh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":6,"raw_title":"394.15 Upacara Minum Teh"}]'::jsonb,
            6,
            'Acara minum teh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.25',
            'Karnaval',
            NULL,
            '394.25 Karnaval',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.25 Karnaval"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.26',
            'Hari Libur, Liburan',
            NULL,
            '394.26 Hari Libur, Liburan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Peringatan Tahun Baru, Kwanza, Hari Valentine, May Day, Oktoberfest, Halloween, Thanksgiving masuk ke kelas ini."},{"type":"note","text":"Begitu juga Imlek, Cap Go Meh."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.26 Hari Libur, Liburan"}]'::jsonb,
            7,
            'Peringatan Tahun Baru, Kwanza, Hari Valentine, May Day, Oktoberfest, Halloween, Thanksgiving masuk ke kelas ini.
Begitu juga Imlek, Cap Go Meh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.265',
            'Peringatan Hari Besar Keagamaan, Liburan Hari Besar Keagamaan',
            NULL,
            '394.265 Peringatan Hari Besar Keagamaan, Liburan Hari Besar Keagamaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.265 Peringatan Hari Besar Keagamaan, Liburan Hari Besar Keagamaan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.266',
            'Peringatan Hari Raya Agama Kristen, Liburan Hari Raya Agama Kristen',
            NULL,
            '394.266 Peringatan Hari Raya Agama Kristen, Liburan Hari Raya Agama Kristen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Libur Natal, libur Paskah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.266 Peringatan Hari Raya Agama Kristen, Liburan Hari Raya Agama Kristen"}]'::jsonb,
            7,
            'Libur Natal, libur Paskah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.2657'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.2657',
            'Peringatan Hari Raya Agama Islam, Liburan Hari Raya Agama Islam',
            NULL,
            '394.2657 Peringatan Hari Raya Agama Islam, Liburan Hari Raya Agama Islam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Libur lebaran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.2657 Peringatan Hari Raya Agama Islam, Liburan Hari Raya Agama Islam"}]'::jsonb,
            7,
            'Libur lebaran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.26543'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.26543',
            'Peringatan Hari Raya Agama Buddha, Liburan Hari Raya Agama Buddha',
            NULL,
            '394.26543 Peringatan Hari Raya Agama Buddha, Liburan Hari Raya Agama Buddha',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Waisak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.26543 Peringatan Hari Raya Agama Buddha, Liburan Hari Raya Agama Buddha"}]'::jsonb,
            7,
            'Waisak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.26545'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.26545',
            'Peringatan Hari Raya Agama Hindu, Liburan Hari Raya Agama Hindu',
            NULL,
            '394.26545 Peringatan Hari Raya Agama Hindu, Liburan Hari Raya Agama Hindu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Galungan, Kuningan, Nyepi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":7,"raw_title":"394.26545 Peringatan Hari Raya Agama Hindu, Liburan Hari Raya Agama Hindu"}]'::jsonb,
            7,
            'Galungan, Kuningan, Nyepi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '394.269598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '394.269598',
            'Hari Libur di Indonesia',
            NULL,
            '394.269598 Hari Libur di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '394.26' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Peringatan hari besar dan hari libur nasional di Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga peringatan Hari Kemerdekaan RI 17 Agustus 1945, peringatan Hari Pahlawan 10 November, peringatan hari besar RI"},{"type":"note","text":"lainnya."},{"type":"note","text":"Tambahkan pada nomor dasar 394.269 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: peringatan Hari Pahlawan 10 November di kota Surabaya 394.2695982861."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":8,"raw_title":"394.269598 Hari Libur di Indonesia"}]'::jsonb,
            8,
            'Peringatan hari besar dan hari libur nasional di Indonesia masuk ke kelas ini.
Begitu juga peringatan Hari Kemerdekaan RI 17 Agustus 1945, peringatan Hari Pahlawan 10 November, peringatan hari besar RI
lainnya.
Tambahkan pada nomor dasar 394.269 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: peringatan Hari Pahlawan 10 November di kota Surabaya 394.2695982861.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.24',
            'Fabel',
            NULL,
            '398.24 Fabel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita hewan dan tumbuhan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.24 Fabel"}]'::jsonb,
            10,
            'Cerita hewan dan tumbuhan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.25',
            'Cerita Hantu, Cerita Horor',
            NULL,
            '398.25 Cerita Hantu, Cerita Horor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita seram masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.25 Cerita Hantu, Cerita Horor"}]'::jsonb,
            10,
            'Cerita seram masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.26',
            'Dongeng antara Kisah Nyata dan Legenda',
            NULL,
            '398.26 Dongeng antara Kisah Nyata dan Legenda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.26 Dongeng antara Kisah Nyata dan Legenda"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.27',
            'Dongeng dan Kisah Kehidupan Manusia Sehari-hari',
            NULL,
            '398.27 Dongeng dan Kisah Kehidupan Manusia Sehari-hari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.27 Dongeng dan Kisah Kehidupan Manusia Sehari-hari"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.209598',
            'Cerita Rakyat dari Indonesia',
            NULL,
            '398.209598 Cerita Rakyat dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Dongeng, mitos, mitologi dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga cerita rakyat Nusantara, legenda Nusantara."},{"type":"note","text":"Tambahkan pada nomor dasar 398.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: cerita rakyat Sumatera Barat Malin Kundang 398.20959813, cerita rakyat Betawi Si Kabayan 398.20959822, dan lain-lain."},{"type":"exclusion_note","text":"Jangan digunakan untuk sastra daerah dari Indonesia; kelaskan di 819 atau mulai 899.222 - 899.2264."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.209598 Cerita Rakyat dari Indonesia"}]'::jsonb,
            10,
            'Dongeng, mitos, mitologi dari Indonesia masuk ke kelas ini.
Begitu juga cerita rakyat Nusantara, legenda Nusantara.
Tambahkan pada nomor dasar 398.209 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: cerita rakyat Sumatera Barat Malin Kundang 398.20959813, cerita rakyat Betawi Si Kabayan 398.20959822, dan lain-lain.
Jangan digunakan untuk sastra daerah dari Indonesia; kelaskan di 819 atau mulai 899.222 - 899.2264.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.899221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.899221',
            'Rima Indonesia, Pantun Indonesia',
            NULL,
            '398.899221 Rima Indonesia, Pantun Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Nomor opsional: 398.81 rima Indonesia, pantun Indonesia."},{"type":"note","text":"Gurindam Indonesia, yel-yel Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 398.899221 untuk peribahasa Indonesia."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":12,"raw_title":"398.899221 Rima Indonesia, Pantun Indonesia"}]'::jsonb,
            12,
            'Nomor opsional: 398.81 rima Indonesia, pantun Indonesia.
Gurindam Indonesia, yel-yel Indonesia masuk ke kelas ini.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 398.899221 untuk peribahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.999221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.999221',
            'Peribahasa Indonesia',
            NULL,
            '398.999221 Peribahasa Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Nomor opsional: 398.91 peribahasa Indonesia, kata mutiara Indonesia, majas Indonesia."},{"type":"note","text":"Pepatah Indonesia, kata mutiara Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 398.999221 untuk peribahasa Indonesia."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":12,"raw_title":"398.999221 Peribahasa Indonesia"}]'::jsonb,
            12,
            'Nomor opsional: 398.91 peribahasa Indonesia, kata mutiara Indonesia, majas Indonesia.
Pepatah Indonesia, kata mutiara Indonesia masuk ke kelas ini.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 398.999221 untuk peribahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.2409598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.2409598',
            'Fabel dari Indonesia',
            NULL,
            '398.2409598 Fabel dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.24' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita hewan dan tumbuhan dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.2409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: fabel dari Lombok 398.2409598651, fabel dari Sulawesi Barat 398.240959846, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":10,"raw_title":"398.2409598 Fabel dari Indonesia"}]'::jsonb,
            10,
            'Cerita hewan dan tumbuhan dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 398.2409 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: fabel dari Lombok 398.2409598651, fabel dari Sulawesi Barat 398.240959846, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '398.2509598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '398.2509598',
            'Cerita Hantu, Cerita Horor dari Indonesia',
            NULL,
            '398.2509598 Cerita Hantu, Cerita Horor dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '398.25' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Adat Istiadat, Etiket, Folklor"},{"type":"note","text":"Cerita seram dari Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 398.2509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: cerita hantu dari Pontianak 398.2509598323, cerita horor dari Banjarmasin 398.25095983611, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 390-399.pdf","page":11,"raw_title":"398.2509598 Cerita Hantu, Cerita Horor dari Indonesia"}]'::jsonb,
            11,
            'Cerita seram dari Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 398.2509 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: cerita hantu dari Pontianak 398.2509598323, cerita horor dari Banjarmasin 398.25095983611, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 390–399 (Adat Istiadat, Etiket & Folklor) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
