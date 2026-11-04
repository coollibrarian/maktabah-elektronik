-- ====================================================================
-- Maktabah Elektronik — DDC 300.1–309 (Sosiologi & Antropologi) (Bagian 01 dari 16)
-- Total Entri: 206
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.1',
            'Filsafat dan Teori Ilmu-ilmu Sosial',
            NULL,
            '300.1 Filsafat dan Teori Ilmu-ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Filsafat dan teori ilmu pengetahuan sosial, filsafat dan teori IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.1 Filsafat dan Teori Ilmu-ilmu Sosial"}]'::jsonb,
            1,
            'Filsafat dan teori ilmu pengetahuan sosial, filsafat dan teori IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.1 - 300.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.1 - 300.9',
            'Subdivisi Standar dari Ilmu-ilmu Sosial',
            NULL,
            '300.1 - 300.9 Subdivisi Standar dari Ilmu-ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.1 - 300.9 Subdivisi Standar dari Ilmu-ilmu Sosial"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.3',
            'Kamus Ilmu Sosial, Ensiklopedia Ilmu Sosial, Konkordans Ilmu Sosial',
            NULL,
            '300.3 Kamus Ilmu Sosial, Ensiklopedia Ilmu Sosial, Konkordans Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kamus ilmu pengetahuan sosial, ensiklopedia ilmu pengetahuan sosial, konkordans ilmu pengetahuan sosial, kamus IPS, ensiklopedia"},{"type":"note","text":"IPS, konkordans IPS masuk ke kelas ini."},{"type":"note","text":"Kamus ilmu budaya, ensiklopedia ilmu budaya, konkordans ilmu budaya, kamus kebudayaan, ensiklopedia kebudayaan, konkordans"},{"type":"note","text":"kebudayaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.3 Kamus Ilmu Sosial, Ensiklopedia Ilmu Sosial, Konkordans Ilmu Sosial"}]'::jsonb,
            1,
            'Kamus ilmu pengetahuan sosial, ensiklopedia ilmu pengetahuan sosial, konkordans ilmu pengetahuan sosial, kamus IPS, ensiklopedia
IPS, konkordans IPS masuk ke kelas ini.
Kamus ilmu budaya, ensiklopedia ilmu budaya, konkordans ilmu budaya, kamus kebudayaan, ensiklopedia kebudayaan, konkordans
kebudayaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.5',
            'Terbitan Berseri Ilmu Sosial, Terbitan Berkala Ilmu Sosial',
            NULL,
            '300.5 Terbitan Berseri Ilmu Sosial, Terbitan Berkala Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Majalah ilmu sosial, jurnal ilmu sosial, buletin ilmu sosial masuk ke kelas ini."},{"type":"note","text":"Majalah ilmu pengetahuan sosial, jurnal ilmu pengetahuan sosial, buletin ilmu pengetahuan sosial, majalah IPS, jurnal IPS, buletin IPS"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Majalah ilmu budaya, jurnal ilmu budaya, buletin ilmu budaya, majalah kebudayaan, jurnal kebudayaan, buletin kebudayaan masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.5 Terbitan Berseri Ilmu Sosial, Terbitan Berkala Ilmu Sosial"}]'::jsonb,
            2,
            'Majalah ilmu sosial, jurnal ilmu sosial, buletin ilmu sosial masuk ke kelas ini.
Majalah ilmu pengetahuan sosial, jurnal ilmu pengetahuan sosial, buletin ilmu pengetahuan sosial, majalah IPS, jurnal IPS, buletin IPS
masuk ke kelas ini.
Majalah ilmu budaya, jurnal ilmu budaya, buletin ilmu budaya, majalah kebudayaan, jurnal kebudayaan, buletin kebudayaan masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.6',
            'Organisasi dan Manajemen Ilmu Sosial',
            NULL,
            '300.6 Organisasi dan Manajemen Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Organisasi dan manajemen ilmu pengetahuan sosial, organisasi dan manajemen IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.6 Organisasi dan Manajemen Ilmu Sosial"}]'::jsonb,
            2,
            'Organisasi dan manajemen ilmu pengetahuan sosial, organisasi dan manajemen IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.7',
            'Pendidikan Ilmu Sosial, Pelatihan Ilmu Sosial',
            NULL,
            '300.7 Pendidikan Ilmu Sosial, Pelatihan Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pendidikan ilmu pengetahuan sosial, pendidikan IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.7 Pendidikan Ilmu Sosial, Pelatihan Ilmu Sosial"}]'::jsonb,
            2,
            'Pendidikan ilmu pengetahuan sosial, pendidikan IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.9',
            'Sejarah Ilmu Sosial, Lokasi Geografis Tertentu Ilmu Sosial',
            NULL,
            '300.9 Sejarah Ilmu Sosial, Lokasi Geografis Tertentu Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sejarah ilmu pengetahuan sosial, sejarah IPS masuk ke kelas ini."},{"type":"note","text":"Sejarah ilmu budaya, sejarah budaya, sejarah kebudayaan masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: ilmu sosial dan ilmu budaya di Indonesia 300.9598, sejarah ilmu sosial dan ilmu budaya di indonesia 300.9598."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.9 Sejarah Ilmu Sosial, Lokasi Geografis Tertentu Ilmu Sosial"}]'::jsonb,
            2,
            'Sejarah ilmu pengetahuan sosial, sejarah IPS masuk ke kelas ini.
Sejarah ilmu budaya, sejarah budaya, sejarah kebudayaan masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: ilmu sosial dan ilmu budaya di Indonesia 300.9598, sejarah ilmu sosial dan ilmu budaya di indonesia 300.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.21',
            'Statistik Ilmu Sosial',
            NULL,
            '300.21 Statistik Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Statistik ilmu pengetahuan sosial, statistik IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.21 Statistik Ilmu Sosial"}]'::jsonb,
            1,
            'Statistik ilmu pengetahuan sosial, statistik IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.25',
            'Direktori Ilmu Sosial',
            NULL,
            '300.25 Direktori Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Direktori ilmu pengetahuan sosial, direktori IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.25 Direktori Ilmu Sosial"}]'::jsonb,
            1,
            'Direktori ilmu pengetahuan sosial, direktori IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.285',
            'Analisis Data Ilmu Sosial',
            NULL,
            '300.285 Analisis Data Ilmu Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Analisis data ilmu pengetahuan sosial, analisis data IPS masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":1,"raw_title":"300.285 Analisis Data Ilmu Sosial"}]'::jsonb,
            1,
            'Analisis data ilmu pengetahuan sosial, analisis data IPS masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301',
            'Sosiologi dan Antropologi, Masyarakat',
            NULL,
            '301 Sosiologi dan Antropologi, Masyarakat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Untuk sosiologi saja, untuk antropologi saja, atau untuk sosiologi dan antropologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang manusia dan masyarakat."},{"type":"exclusion_note","text":"Jangan digunakan untuk kebudayaan; kelaskan di 306."},{"type":"exclusion_note","text":"Jangan digunakan untuk sosiologi kemasyarakatan; kelaskan di 307.12."},{"type":"exclusion_note","text":"Jangan digunakan untuk arkeologi; kelaskan di 930.1."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301 Sosiologi dan Antropologi, Masyarakat"}]'::jsonb,
            3,
            'Untuk sosiologi saja, untuk antropologi saja, atau untuk sosiologi dan antropologi masuk ke kelas ini.
Begitu juga karya komprehensif tentang manusia dan masyarakat.
Jangan digunakan untuk kebudayaan; kelaskan di 306.
Jangan digunakan untuk sosiologi kemasyarakatan; kelaskan di 307.12.
Jangan digunakan untuk arkeologi; kelaskan di 930.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302',
            'Interaksi Sosial, Hubungan Antarindividu, Hubungan Antarmanusia, Hubungan Antarpersonal, Psikologi Sosial',
            NULL,
            '302 Interaksi Sosial, Hubungan Antarindividu, Hubungan Antarmanusia, Hubungan Antarpersonal, Psikologi Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Prinsip psikologi sosiologi, perilaku sosial, perilaku masyarakat masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang psikologi sosial."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302 Interaksi Sosial, Hubungan Antarindividu, Hubungan Antarmanusia, Hubungan Antarpersonal, Psikologi Sosial"}]'::jsonb,
            4,
            'Prinsip psikologi sosiologi, perilaku sosial, perilaku masyarakat masuk ke kelas ini.
Begitu juga karya komprehensif tentang psikologi sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303',
            'Proses Sosial',
            NULL,
            '303 Proses Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"303 Proses Sosial"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304',
            'Faktor-faktor yang Memengaruhi Tingkah Laku Sosial',
            NULL,
            '304 Faktor-faktor yang Memengaruhi Tingkah Laku Sosial',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"304 Faktor-faktor yang Memengaruhi Tingkah Laku Sosial"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305',
            'Kelompok Orang, Kelompok-kelompok Sosial, Kelompok-kelompok Masyarakat',
            NULL,
            '305 Kelompok Orang, Kelompok-kelompok Sosial, Kelompok-kelompok Masyarakat',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kaum minoritas, kesamaan sosial, ketidaksamaan sosial, diskriminasi sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"305 Kelompok Orang, Kelompok-kelompok Sosial, Kelompok-kelompok Masyarakat"}]'::jsonb,
            12,
            'Kaum minoritas, kesamaan sosial, ketidaksamaan sosial, diskriminasi sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306',
            'Kebudayaan dan Institusi Budaya',
            NULL,
            '306 Kebudayaan dan Institusi Budaya',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kebudayaan dan pranata budaya, kultur, lembaga budaya, ilmu budaya, ilmu kebudayaan masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang antropologi sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga antropologi budaya dan sosial."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306 Kebudayaan dan Institusi Budaya"}]'::jsonb,
            18,
            'Kebudayaan dan pranata budaya, kultur, lembaga budaya, ilmu budaya, ilmu kebudayaan masuk ke kelas ini.
Karya interdisipliner tentang antropologi sosial masuk ke kelas ini.
Begitu juga antropologi budaya dan sosial.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307',
            'Komunitas',
            NULL,
            '307 Komunitas',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307 Komunitas"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '308'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '308',
            'Tidak digunakan',
            NULL,
            '308 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"308 Tidak digunakan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '309'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '309',
            'Tidak digunakan',
            NULL,
            '309 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"309 Tidak digunakan"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.72',
            'Riset Penelitian Ilmu Sosial',
            NULL,
            '300.72 Riset Penelitian Ilmu Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Riset penelitian ilmu pengetahuan sosial, eksperimen ilmu pengetahuan sosial, riset penelitian IPS, eksperimen IPS masuk ke kelas ini."},{"type":"note","text":"Riset penelitian ilmu budaya, eksperimen ilmu budaya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.72 Riset Penelitian Ilmu Sosial"}]'::jsonb,
            2,
            'Riset penelitian ilmu pengetahuan sosial, eksperimen ilmu pengetahuan sosial, riset penelitian IPS, eksperimen IPS masuk ke kelas ini.
Riset penelitian ilmu budaya, eksperimen ilmu budaya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '300.92',
            'Ahli Ilmu Sosial',
            NULL,
            '300.92 Ahli Ilmu Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '300.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Nomor opsional: 923 biografi ahli ilmu sosial."},{"type":"note","text":"Ahli ilmu budaya, budayawan masuk ke kelas ini."},{"type":"note","text":"Sosiologi dan Antropologi"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":2,"raw_title":"300.92 Ahli Ilmu Sosial"}]'::jsonb,
            2,
            'Nomor opsional: 923 biografi ahli ilmu sosial.
Ahli ilmu budaya, budayawan masuk ke kelas ini.
Sosiologi dan Antropologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.01 - 301.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.01 - 301.09',
            'Subdivisi Standar dari Sosiologi dan Antropologi',
            NULL,
            '301.01 - 301.09 Subdivisi Standar dari Sosiologi dan Antropologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.01 - 301.09 Subdivisi Standar dari Sosiologi dan Antropologi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.03',
            'Kamus Sosiologi dan Antropologi, Ensiklopedia Sosiologi dan Antropologi, Konkordans Sosiologi dan Antropologi',
            NULL,
            '301.03 Kamus Sosiologi dan Antropologi, Ensiklopedia Sosiologi dan Antropologi, Konkordans Sosiologi dan Antropologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kamus sosiologi, ensiklopedia sosiologi, konkordans sosiologi, kamus antropologi, ensiklopedia antropologi, konkordans antropologi"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.03 Kamus Sosiologi dan Antropologi, Ensiklopedia Sosiologi dan Antropologi, Konkordans Sosiologi dan Antropologi"}]'::jsonb,
            3,
            'Kamus sosiologi, ensiklopedia sosiologi, konkordans sosiologi, kamus antropologi, ensiklopedia antropologi, konkordans antropologi
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.05',
            'Terbitan Berseri Sosiologi dan Antropologi, Terbitan Berkala Sosiologi dan Antropologi',
            NULL,
            '301.05 Terbitan Berseri Sosiologi dan Antropologi, Terbitan Berkala Sosiologi dan Antropologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Majalah sosiologi, jurnal sosiologi, buletin sosiologi, majalah antropologi, jurnal antropologi, buletin antropologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.05 Terbitan Berseri Sosiologi dan Antropologi, Terbitan Berkala Sosiologi dan Antropologi"}]'::jsonb,
            3,
            'Majalah sosiologi, jurnal sosiologi, buletin sosiologi, majalah antropologi, jurnal antropologi, buletin antropologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.07',
            'Pendidikan Sosiologi dan Antropologi, Pelatihan Sosiologi dan Antropologi',
            NULL,
            '301.07 Pendidikan Sosiologi dan Antropologi, Pelatihan Sosiologi dan Antropologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pendidikan sosiologi, pendidikan antropologi, pelatihan sosiologi, pelatihan antropologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.07 Pendidikan Sosiologi dan Antropologi, Pelatihan Sosiologi dan Antropologi"}]'::jsonb,
            3,
            'Pendidikan sosiologi, pendidikan antropologi, pelatihan sosiologi, pelatihan antropologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.7',
            'Masyarakat Prasejarah, Masyarakat Praaksara',
            NULL,
            '301.7 Masyarakat Prasejarah, Masyarakat Praaksara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Interaksi Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"301.7 Masyarakat Prasejarah, Masyarakat Praaksara"}]'::jsonb,
            4,
            'Interaksi Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.09',
            'Sejarah Sosiologi dan Antropologi, Lokasi Geografis Tertentu Sosiologi dan Antropologi',
            NULL,
            '301.09 Sejarah Sosiologi dan Antropologi, Lokasi Geografis Tertentu Sosiologi dan Antropologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sejarah sosiologi, sejarah antropologi masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: sosiologi dan antropologi di Indonesia 301.9598, sejarah sosiologi dan antropologi di indonesia 301.9598."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.09 Sejarah Sosiologi dan Antropologi, Lokasi Geografis Tertentu Sosiologi dan Antropologi"}]'::jsonb,
            3,
            'Sejarah sosiologi, sejarah antropologi masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: sosiologi dan antropologi di Indonesia 301.9598, sejarah sosiologi dan antropologi di indonesia 301.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.01',
            'Filsafat dan Teori Interaksi Sosial',
            NULL,
            '302.01 Filsafat dan Teori Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Filsafat dan teori hubungan antarpersonal, filsafat dan teori psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302.01 Filsafat dan Teori Interaksi Sosial"}]'::jsonb,
            4,
            'Filsafat dan teori hubungan antarpersonal, filsafat dan teori psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.1',
            'Topik Umum tentang Interaksi Sosial',
            NULL,
            '302.1 Topik Umum tentang Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.1 Topik Umum tentang Interaksi Sosial"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.01 - 302.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.01 - 302.09',
            'Subdivisi Standar dari Interaksi Sosial',
            NULL,
            '302.01 - 302.09 Subdivisi Standar dari Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302.01 - 302.09 Subdivisi Standar dari Interaksi Sosial"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.2',
            'Komunikasi',
            NULL,
            '302.2 Komunikasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang komunikasi dan ilmu komunikasi, komunikasi massa masuk ke kelas ini."},{"type":"note","text":"Begitu juga kegagalan komunikasi."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.2 Komunikasi"}]'::jsonb,
            6,
            'Karya interdisipliner tentang komunikasi dan ilmu komunikasi, komunikasi massa masuk ke kelas ini.
Begitu juga kegagalan komunikasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.03',
            'Kamus Interaksi Sosial, Ensiklopedia Interaksi Sosial, Konkordans Interaksi Sosial',
            NULL,
            '302.03 Kamus Interaksi Sosial, Ensiklopedia Interaksi Sosial, Konkordans Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kamus hubungan antarpersonal, ensiklopedia hubungan antarpersonal, konkordans hubungan antarpersonal, kamus psikologi"},{"type":"note","text":"sosiologi, ensiklopedia psikologi sosiologi, konkordans psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302.03 Kamus Interaksi Sosial, Ensiklopedia Interaksi Sosial, Konkordans Interaksi Sosial"}]'::jsonb,
            4,
            'Kamus hubungan antarpersonal, ensiklopedia hubungan antarpersonal, konkordans hubungan antarpersonal, kamus psikologi
sosiologi, ensiklopedia psikologi sosiologi, konkordans psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.3',
            'Interaksi Sosial dalam Kelompok',
            NULL,
            '302.3 Interaksi Sosial dalam Kelompok',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Komunikasi sosial dalam kelompok, keputusan kelompok masuk ke kelas ini."},{"type":"note","text":"Begitu juga negosiasi."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.3 Interaksi Sosial dalam Kelompok"}]'::jsonb,
            7,
            'Komunikasi sosial dalam kelompok, keputusan kelompok masuk ke kelas ini.
Begitu juga negosiasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.4',
            'Interaksi Sosial Antarkelompok',
            NULL,
            '302.4 Interaksi Sosial Antarkelompok',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Komunikasi sosial antarkelompok masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.4 Interaksi Sosial Antarkelompok"}]'::jsonb,
            7,
            'Komunikasi sosial antarkelompok masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.05',
            'Terbitan Berseri Interaksi Sosial, Terbitan Berkala Interaksi Sosial',
            NULL,
            '302.05 Terbitan Berseri Interaksi Sosial, Terbitan Berkala Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Majalah interaksi sosial, jurnal interaksi sosial, buletin interaksi sosial, majalah hubungan antarpersonal, jurnal hubungan antarpersonal,"},{"type":"note","text":"buletin hubungan antarpersonal, majalah psikologi sosiologi, jurnal psikologi sosiologi, buletin psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.05 Terbitan Berseri Interaksi Sosial, Terbitan Berkala Interaksi Sosial"}]'::jsonb,
            5,
            'Majalah interaksi sosial, jurnal interaksi sosial, buletin interaksi sosial, majalah hubungan antarpersonal, jurnal hubungan antarpersonal,
buletin hubungan antarpersonal, majalah psikologi sosiologi, jurnal psikologi sosiologi, buletin psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.5',
            'Hubungan Antara Individu dan Masyarakat',
            NULL,
            '302.5 Hubungan Antara Individu dan Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Ambisi, deviasi, alienasi, isolasi, individualisme masuk ke kelas ini."},{"type":"note","text":"Proses Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.5 Hubungan Antara Individu dan Masyarakat"}]'::jsonb,
            7,
            'Ambisi, deviasi, alienasi, isolasi, individualisme masuk ke kelas ini.
Proses Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.06',
            'Organisasi dan Manajemen Interaksi Sosial',
            NULL,
            '302.06 Organisasi dan Manajemen Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Organisasi dan manajemen hubungan antarpersonal, organisasi dan manajemen psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.06 Organisasi dan Manajemen Interaksi Sosial"}]'::jsonb,
            5,
            'Organisasi dan manajemen hubungan antarpersonal, organisasi dan manajemen psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.07',
            'Pendidikan Interaksi Sosial',
            NULL,
            '302.07 Pendidikan Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pendidikan hubungan antarpersonal, pendidikan psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.07 Pendidikan Interaksi Sosial"}]'::jsonb,
            5,
            'Pendidikan hubungan antarpersonal, pendidikan psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.09',
            'Sejarah Interaksi Sosial, Lokasi Geografis Tertentu Interaksi Sosial',
            NULL,
            '302.09 Sejarah Interaksi Sosial, Lokasi Geografis Tertentu Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sejarah hubungan antarpersonal, sejarah psikologi sosiologi masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: interaksi sosial di Indonesia 302.09598, sejarah interaksi sosial di indonesia 302.09598."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.09 Sejarah Interaksi Sosial, Lokasi Geografis Tertentu Interaksi Sosial"}]'::jsonb,
            5,
            'Sejarah hubungan antarpersonal, sejarah psikologi sosiologi masuk ke kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: interaksi sosial di Indonesia 302.09598, sejarah interaksi sosial di indonesia 302.09598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.025',
            'Direktori Interaksi Sosial',
            NULL,
            '302.025 Direktori Interaksi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Direktori hubungan antarpersonal, direktori psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302.025 Direktori Interaksi Sosial"}]'::jsonb,
            4,
            'Direktori hubungan antarpersonal, direktori psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.3',
            'Koordinasi Sosial',
            NULL,
            '303.3 Koordinasi Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pengawasan sosial, pranata sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"303.3 Koordinasi Sosial"}]'::jsonb,
            7,
            'Pengawasan sosial, pranata sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.4',
            'Perubahan Sosial',
            NULL,
            '303.4 Perubahan Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.4 Perubahan Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.6',
            'Konflik Sosial',
            NULL,
            '303.6 Konflik Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang konflik sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga kerusuhan, perkelahian massal, tawuran, pengeroyokan, vandalisme, huru-hara."},{"type":"exclusion_note","text":"Jangan digunakan untuk penyelesaian konflik sosial; kelaskan di 303.69."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.6 Konflik Sosial"}]'::jsonb,
            9,
            'Karya interdisipliner tentang konflik sosial masuk ke kelas ini.
Begitu juga kerusuhan, perkelahian massal, tawuran, pengeroyokan, vandalisme, huru-hara.
Jangan digunakan untuk penyelesaian konflik sosial; kelaskan di 303.69.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.4821 - 303.4829'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.4821 - 303.4829',
            'Pertukaran Budaya di Lokasi Tertentu',
            NULL,
            '303.4821 - 303.4829 Pertukaran Budaya di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 303.482 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: pertukaran budaya dengan Cina 303.48251."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua kebudayaan."},{"type":"example","text":"Contoh: pertukaran kebudayaan Indonesia dan Jepang 303.482598052."},{"type":"note","text":"Tambahkan pada nomor dasar 303.482 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua kebudayaan."},{"type":"example","text":"Contoh: pertukaran kebudayaan Papua dan Australia 303.4825988094."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.4821 - 303.4829 Pertukaran Budaya di Lokasi Tertentu"}]'::jsonb,
            9,
            'Tambahkan pada nomor dasar 303.482 notasi 1 - 9 dari Tabel 2 .
Contoh: pertukaran budaya dengan Cina 303.48251.
Tambahkan "0" apabila melibatkan dua kebudayaan.
Contoh: pertukaran kebudayaan Indonesia dan Jepang 303.482598052.
Tambahkan pada nomor dasar 303.482 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Tambahkan "0" apabila melibatkan dua kebudayaan.
Contoh: pertukaran kebudayaan Papua dan Australia 303.4825988094.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.2',
            'Ekologi Manusia',
            NULL,
            '304.2 Ekologi Manusia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Antropologi ekologikal, antropogeografi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"304.2 Ekologi Manusia"}]'::jsonb,
            10,
            'Antropologi ekologikal, antropogeografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.5',
            'Faktor Genetika Tingkah Laku Sosial',
            NULL,
            '304.5 Faktor Genetika Tingkah Laku Sosial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiobiologi, biososiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"304.5 Faktor Genetika Tingkah Laku Sosial"}]'::jsonb,
            10,
            'Sosiobiologi, biososiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.6',
            'Demografi, Penduduk, Ilmu Kependudukan, Populasi',
            NULL,
            '304.6 Demografi, Penduduk, Ilmu Kependudukan, Populasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya komprehensif tentang kependudukan, karya komprehensif tentang populasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga komposisi penduduk."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"304.6 Demografi, Penduduk, Ilmu Kependudukan, Populasi"}]'::jsonb,
            10,
            'Karya komprehensif tentang kependudukan, karya komprehensif tentang populasi masuk ke kelas ini.
Begitu juga komposisi penduduk.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.8',
            'Perpindahan Penduduk',
            NULL,
            '304.8 Perpindahan Penduduk',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk transmigrasi; kelaskan di 307.2."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.8 Perpindahan Penduduk"}]'::jsonb,
            11,
            'Jangan digunakan untuk transmigrasi; kelaskan di 307.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.83 - 304.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.83 - 304.89',
            'Migrasi, Imigrasi',
            NULL,
            '304.83 - 304.89 Migrasi, Imigrasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Perpindahan penduduk antarnegara masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 304.8 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: migrasi ke Australia 304.894."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua negara."},{"type":"example","text":"Contoh: migrasi dari Amerika Serikat ke Australia 304.894073, migrasi dari Indonesia ke Amerika Serikat 304.8598073, migrasi dari"},{"type":"note","text":"Indonesia ke Australia 304.8598094."},{"type":"note","text":"Kelompok Orang, Kelompok-kelompok Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"304.83 - 304.89 Migrasi, Imigrasi"}]'::jsonb,
            12,
            'Perpindahan penduduk antarnegara masuk ke kelas ini.
Tambahkan pada nomor dasar 304.8 notasi 3 - 9 dari Tabel 2 .
Contoh: migrasi ke Australia 304.894.
Tambahkan "0" apabila melibatkan dua negara.
Contoh: migrasi dari Amerika Serikat ke Australia 304.894073, migrasi dari Indonesia ke Amerika Serikat 304.8598073, migrasi dari
Indonesia ke Australia 304.8598094.
Kelompok Orang, Kelompok-kelompok Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.6451 - 304.6459'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.6451 - 304.6459',
            'Harapan Hidup di Lokasi Tertentu',
            NULL,
            '304.6451 - 304.6459 Harapan Hidup di Lokasi Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 304.645 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: harapan hidup di Kanada 304.645171."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.6451 - 304.6459 Harapan Hidup di Lokasi Tertentu"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 304.645 notasi 1 - 9 dari Tabel 2 .
Contoh: harapan hidup di Kanada 304.645171.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.2',
            'Kelompok Masyarakat Berdasarkan Umur, Kesenjangan Generasi',
            NULL,
            '305.2 Kelompok Masyarakat Berdasarkan Umur, Kesenjangan Generasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya komprehensif tentang generasi, karya komprehensif tentang kelompok umur masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"305.2 Kelompok Masyarakat Berdasarkan Umur, Kesenjangan Generasi"}]'::jsonb,
            12,
            'Karya komprehensif tentang generasi, karya komprehensif tentang kelompok umur masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.3',
            'Kelompok Masyarakat Berdasarkan Jenis Kelamin',
            NULL,
            '305.3 Kelompok Masyarakat Berdasarkan Jenis Kelamin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang gender, identitas gender masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.3 Kelompok Masyarakat Berdasarkan Jenis Kelamin"}]'::jsonb,
            13,
            'Karya interdisipliner tentang gender, identitas gender masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.4',
            'Perempuan, Wanita',
            NULL,
            '305.4 Perempuan, Wanita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang perempuan, karya interdisipliner tentang wanita masuk ke kelas ini."},{"type":"note","text":"Begitu juga orang dewasa perempuan, orang dewasa wanita, perempuan dewasa, wanita dewasa, kaum hawa."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang ibu; kelaskan di 306.8743."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.4 Perempuan, Wanita"}]'::jsonb,
            14,
            'Karya interdisipliner tentang perempuan, karya interdisipliner tentang wanita masuk ke kelas ini.
Begitu juga orang dewasa perempuan, orang dewasa wanita, perempuan dewasa, wanita dewasa, kaum hawa.
Jangan digunakan untuk karya komprehensif tentang ibu; kelaskan di 306.8743.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.5',
            'Kelompok Masyarakat Berdasarkan pada Tingkat Sosial dan Ekonomi',
            NULL,
            '305.5 Kelompok Masyarakat Berdasarkan pada Tingkat Sosial dan Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kasta masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.5 Kelompok Masyarakat Berdasarkan pada Tingkat Sosial dan Ekonomi"}]'::jsonb,
            14,
            'Kasta masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.6',
            'Kelompok Masyarakat Berdasarkan Agama',
            NULL,
            '305.6 Kelompok Masyarakat Berdasarkan Agama',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 305.6 dengan mengikuti angka 2 dalam 230 - 299."},{"type":"example","text":"Contoh: kelompok Kristen 305.67, kelompok Muslim 305.697."},{"type":"note","text":"Nomor opsional: 297.27, 297.615, atau 2X6.15 untuk kelompok sosial dalam Islam."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.6 Kelompok Masyarakat Berdasarkan Agama"}]'::jsonb,
            14,
            'Tambahkan pada nomor dasar 305.6 dengan mengikuti angka 2 dalam 230 - 299.
Contoh: kelompok Kristen 305.67, kelompok Muslim 305.697.
Nomor opsional: 297.27, 297.615, atau 2X6.15 untuk kelompok sosial dalam Islam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.7',
            'Kelompok Masyarakat Berdasarkan Bahasa',
            NULL,
            '305.7 Kelompok Masyarakat Berdasarkan Bahasa',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 305.7 notasi 1 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: masyarakat yang menggunakan bahasa Inggris 305.721."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":15,"raw_title":"305.7 Kelompok Masyarakat Berdasarkan Bahasa"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 305.7 notasi 1 - 9 dari Tabel 6 .
Contoh: masyarakat yang menggunakan bahasa Inggris 305.721.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8',
            'Kelompok Masyarakat Berdasarkan Etnis, Etnografi, Etnologi',
            NULL,
            '305.8 Kelompok Masyarakat Berdasarkan Etnis, Etnografi, Etnologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Etnografi, etnologi: ilmu yang mempelajari tentang ras dan suku bangsa."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":15,"raw_title":"305.8 Kelompok Masyarakat Berdasarkan Etnis, Etnografi, Etnologi"}]'::jsonb,
            15,
            'Etnografi, etnologi: ilmu yang mempelajari tentang ras dan suku bangsa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.9',
            'Kelompok Masyarakat Berdasarkan Profesi, Pekerjaan dan Lain-lain',
            NULL,
            '305.9 Kelompok Masyarakat Berdasarkan Profesi, Pekerjaan dan Lain-lain',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.9 Kelompok Masyarakat Berdasarkan Profesi, Pekerjaan dan Lain-lain"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.81 - 305.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.81 - 305.89',
            'Kelompok-kelompok Berdasarkan Ras, Etnis, dan Negara',
            NULL,
            '305.81 - 305.89 Kelompok-kelompok Berdasarkan Ras, Etnis, dan Negara',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 305.8 notasi 1 - 9 dari Tabel 5 ."},{"type":"example","text":"Contoh: kelompok etnis Cina Tionghoa 305.8951, kelompok etnia Yahudi 305.8924."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua kebudayaan dan notasi 1 - 9 dari Tabel 5 dan dari Tabel 2 untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Cina Tionghoa di Amerika Serikat 305.8951073, Cina Tionghoa di Indonesia 305.89510598."},{"type":"note","text":"Tambahkan pada nomor dasar 305.8 notasi 1 - 9 dari Tabel 5 dan dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih"},{"type":"note","text":"rinci."},{"type":"note","text":"Tambahkan \"0\" apabila melibatkan dua kebudayaan."},{"type":"example","text":"Contoh: Cina Tionghoa di kota Semarang 305.895105982652."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":15,"raw_title":"305.81 - 305.89 Kelompok-kelompok Berdasarkan Ras, Etnis, dan Negara"}]'::jsonb,
            15,
            'Tambahkan pada nomor dasar 305.8 notasi 1 - 9 dari Tabel 5 .
Contoh: kelompok etnis Cina Tionghoa 305.8951, kelompok etnia Yahudi 305.8924.
Tambahkan "0" apabila melibatkan dua kebudayaan dan notasi 1 - 9 dari Tabel 5 dan dari Tabel 2 untuk lokasi yang lebih rinci.
Contoh: Cina Tionghoa di Amerika Serikat 305.8951073, Cina Tionghoa di Indonesia 305.89510598.
Tambahkan pada nomor dasar 305.8 notasi 1 - 9 dari Tabel 5 dan dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih
rinci.
Tambahkan "0" apabila melibatkan dua kebudayaan.
Contoh: Cina Tionghoa di kota Semarang 305.895105982652.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.1',
            'Subkultur',
            NULL,
            '306.1 Subkultur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Konterkultur, kebudayaan massa, budaya pop masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.1 Subkultur"}]'::jsonb,
            18,
            'Konterkultur, kebudayaan massa, budaya pop masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.2',
            'Institusi Politik',
            NULL,
            '306.2 Institusi Politik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiologi politik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.2 Institusi Politik"}]'::jsonb,
            18,
            'Sosiologi politik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.3',
            'Institusi Ekonomi',
            NULL,
            '306.3 Institusi Ekonomi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Antropologi ekonomi, sosiologi ekonomi, sosiologi ekonomi pembangunan, sosiologi konsumsi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.3 Institusi Ekonomi"}]'::jsonb,
            19,
            'Antropologi ekonomi, sosiologi ekonomi, sosiologi ekonomi pembangunan, sosiologi konsumsi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.4',
            'Aspek Spesifik tentang Budaya dan Kebudayaan',
            NULL,
            '306.4 Aspek Spesifik tentang Budaya dan Kebudayaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.4 Aspek Spesifik tentang Budaya dan Kebudayaan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.6',
            'Institusi Keagamaan',
            NULL,
            '306.6 Institusi Keagamaan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiologi agama masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.6 Institusi Keagamaan"}]'::jsonb,
            20,
            'Sosiologi agama masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.7',
            'Institusi yang Berhubungan dengan Seks',
            NULL,
            '306.7 Institusi yang Berhubungan dengan Seks',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang seks masuk ke kelas ini."},{"type":"note","text":"Sosiologi seks, sosiologi seksual, seksologi masuk ke kelas ini."},{"type":"note","text":"Begitu juga selibat/selibasi/tidak menikah."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.7 Institusi yang Berhubungan dengan Seks"}]'::jsonb,
            20,
            'Karya interdisipliner tentang seks masuk ke kelas ini.
Sosiologi seks, sosiologi seksual, seksologi masuk ke kelas ini.
Begitu juga selibat/selibasi/tidak menikah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.9',
            'Pranata yang Berkaitan dengan Kematian',
            NULL,
            '306.9 Pranata yang Berkaitan dengan Kematian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang kematian masuk ke kelas ini."},{"type":"note","text":"Komunitas"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.9 Pranata yang Berkaitan dengan Kematian"}]'::jsonb,
            22,
            'Karya interdisipliner tentang kematian masuk ke kelas ini.
Komunitas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.81',
            'Pernikahan, Perkawinan, Status Pernikahan, Status Perkawinan',
            NULL,
            '306.81 Pernikahan, Perkawinan, Status Pernikahan, Status Perkawinan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang pernikahan, sosiologi pernikahan, sosiologi perkawinan, sosiologi pernikahan dan perkawinan masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.81 Pernikahan, Perkawinan, Status Pernikahan, Status Perkawinan"}]'::jsonb,
            20,
            'Karya interdisipliner tentang pernikahan, sosiologi pernikahan, sosiologi perkawinan, sosiologi pernikahan dan perkawinan masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.82',
            'Pola Perjodohan',
            NULL,
            '306.82 Pola Perjodohan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Endogami, eksogami masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.82 Pola Perjodohan"}]'::jsonb,
            21,
            'Endogami, eksogami masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.83',
            'Bentuk Kekerabatan, Sistem Kekerabatan',
            NULL,
            '306.83 Bentuk Kekerabatan, Sistem Kekerabatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Matrilineal, patrilineal, sistem totemik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.83 Bentuk Kekerabatan, Sistem Kekerabatan"}]'::jsonb,
            21,
            'Matrilineal, patrilineal, sistem totemik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.84',
            'Bentuk Pernikahan, Jenis Perkawinan',
            NULL,
            '306.84 Bentuk Pernikahan, Jenis Perkawinan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.84 Bentuk Pernikahan, Jenis Perkawinan"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.85',
            'Keluarga',
            NULL,
            '306.85 Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang keluarga, sosiologi keluarga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.85 Keluarga"}]'::jsonb,
            21,
            'Karya interdisipliner tentang keluarga, sosiologi keluarga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.87',
            'Hubungan dalam Keluarga',
            NULL,
            '306.87 Hubungan dalam Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.87 Hubungan dalam Keluarga"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.88',
            'Perubahan Dalam Hubungan Keluarga',
            NULL,
            '306.88 Perubahan Dalam Hubungan Keluarga',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Duda, janda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.88 Perubahan Dalam Hubungan Keluarga"}]'::jsonb,
            22,
            'Duda, janda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.89',
            'Perpisahan dan Perceraian',
            NULL,
            '306.89 Perpisahan dan Perceraian',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pisah ranjang, pengasuhan bersama atas anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.89 Perpisahan dan Perceraian"}]'::jsonb,
            22,
            'Pisah ranjang, pengasuhan bersama atas anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.09598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.09598',
            'Kebudayaan Indonesia, Budaya Indonesia',
            NULL,
            '306.09598 Kebudayaan Indonesia, Budaya Indonesia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 306.09 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: budaya Sumatra 306.095981, budaya Jawa 306.095982, budaya Tana Toraja 306.095984731, budaya Asmat 306.095988181."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.09598 Kebudayaan Indonesia, Budaya Indonesia"}]'::jsonb,
            18,
            'Tambahkan pada nomor dasar 306.09 dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: budaya Sumatra 306.095981, budaya Jawa 306.095982, budaya Tana Toraja 306.095984731, budaya Asmat 306.095988181.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.1',
            'Perencanaan dan Pengembangan Komunitas',
            NULL,
            '307.1 Perencanaan dan Pengembangan Komunitas',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pemberdayaan masyarakat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.1 Perencanaan dan Pengembangan Komunitas"}]'::jsonb,
            23,
            'Pemberdayaan masyarakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.2',
            'Perpindahan dalam Masyarakat',
            NULL,
            '307.2 Perpindahan dalam Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.2 Perpindahan dalam Masyarakat"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.3',
            'Struktur Komunitas, Struktur Masyarakat',
            NULL,
            '307.3 Struktur Komunitas, Struktur Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Lingkungan masyarakat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.3 Struktur Komunitas, Struktur Masyarakat"}]'::jsonb,
            23,
            'Lingkungan masyarakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.7',
            'Bentuk Spesifik Suatu Masyarakat',
            NULL,
            '307.7 Bentuk Spesifik Suatu Masyarakat',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.7 Bentuk Spesifik Suatu Masyarakat"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.072',
            'Riset Penelitian Sosiologi dan Antropologi',
            NULL,
            '301.072 Riset Penelitian Sosiologi dan Antropologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Riset penelitian sosiologi, eksperimen sosiologi, riset antropologi, eksperimen antropologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":3,"raw_title":"301.072 Riset Penelitian Sosiologi dan Antropologi"}]'::jsonb,
            3,
            'Riset penelitian sosiologi, eksperimen sosiologi, riset antropologi, eksperimen antropologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '301.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '301.092',
            'Ahli Sosiologi dan Antropologi',
            NULL,
            '301.092 Ahli Sosiologi dan Antropologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '301.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Ahli sosiologi, sosiolog, ahli antropologi, antropolog masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"301.092 Ahli Sosiologi dan Antropologi"}]'::jsonb,
            4,
            'Ahli sosiologi, sosiolog, ahli antropologi, antropolog masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.14',
            'Partisipasi Sosial',
            NULL,
            '302.14 Partisipasi Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sukarelawan, gotong-royong, kerja bakti, bakti sosial, baksos, pengabdian masyarakat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.14 Partisipasi Sosial"}]'::jsonb,
            5,
            'Sukarelawan, gotong-royong, kerja bakti, bakti sosial, baksos, pengabdian masyarakat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.15',
            'Aturan Sosial, Peraturan Sosial',
            NULL,
            '302.15 Aturan Sosial, Peraturan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.15 Aturan Sosial, Peraturan Sosial"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.17',
            'Disfungsi Sosial, Psikoanalisa Sosial',
            NULL,
            '302.17 Disfungsi Sosial, Psikoanalisa Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Histeria massa, ketakutan massa, kepanikan sosial masuk ke kelas ini."},{"type":"note","text":"Begitu juga apatis, sikap putus asa, keputusasaan."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.17 Disfungsi Sosial, Psikoanalisa Sosial"}]'::jsonb,
            6,
            'Histeria massa, ketakutan massa, kepanikan sosial masuk ke kelas ini.
Begitu juga apatis, sikap putus asa, keputusasaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.22',
            'Bentuk Komunikasi, Jenis Komunikasi, Macam Komunikasi',
            NULL,
            '302.22 Bentuk Komunikasi, Jenis Komunikasi, Macam Komunikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.22 Bentuk Komunikasi, Jenis Komunikasi, Macam Komunikasi"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.23',
            'Media Komunikasi, Media Massa',
            NULL,
            '302.23 Media Komunikasi, Media Massa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya komprehensif tentang media massa dan media massa elektronik masuk ke kelas ini."},{"type":"note","text":"Begitu juga sinyal/tanda/papan nama, petunjuk/tanda/rambu-rambu secara umum."},{"type":"note","text":"Begitu juga sosiologi jurnalisme, sosiologi jurnalistik."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.23 Media Komunikasi, Media Massa"}]'::jsonb,
            6,
            'Karya komprehensif tentang media massa dan media massa elektronik masuk ke kelas ini.
Begitu juga sinyal/tanda/papan nama, petunjuk/tanda/rambu-rambu secara umum.
Begitu juga sosiologi jurnalisme, sosiologi jurnalistik.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.24',
            'Isi Komunikasi, Muatan Komunikasi',
            NULL,
            '302.24 Isi Komunikasi, Muatan Komunikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Gosip, rumor, isu, rumor, gunjing, pergunjingan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.24 Isi Komunikasi, Muatan Komunikasi"}]'::jsonb,
            7,
            'Gosip, rumor, isu, rumor, gunjing, pergunjingan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.33',
            'Kerumunan, Keramaian, Audiens',
            NULL,
            '302.33 Kerumunan, Keramaian, Audiens',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.33 Kerumunan, Keramaian, Audiens"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.34',
            'Persahabatan, Pertemanan',
            NULL,
            '302.34 Persahabatan, Pertemanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.34 Persahabatan, Pertemanan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.072',
            'Riset Penelitian Interaksi Sosial',
            NULL,
            '302.072 Riset Penelitian Interaksi Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Riset penelitian hubungan antarpersonal, riset penelitian psikologi sosiologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.072 Riset Penelitian Interaksi Sosial"}]'::jsonb,
            5,
            'Riset penelitian hubungan antarpersonal, riset penelitian psikologi sosiologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.092',
            'Ahli Interaksi Sosial',
            NULL,
            '302.092 Ahli Interaksi Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.09' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Ahli hubungan antarpersonal, ahli psikologi sosiologi masuk ke kelas ini."},{"type":"note","text":"Topik Umum tentang Interaksi Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":5,"raw_title":"302.092 Ahli Interaksi Sosial"}]'::jsonb,
            5,
            'Ahli hubungan antarpersonal, ahli psikologi sosiologi masuk ke kelas ini.
Topik Umum tentang Interaksi Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.015195'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.015195',
            'Sosiometri',
            NULL,
            '302.015195 Sosiometri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.01' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Statistik ilmu sosial masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":4,"raw_title":"302.015195 Sosiometri"}]'::jsonb,
            4,
            'Statistik ilmu sosial masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.32',
            'Sosialisasi',
            NULL,
            '303.32 Sosialisasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Bersosialisasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga konformisi."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.32 Sosialisasi"}]'::jsonb,
            8,
            'Bersosialisasi masuk ke kelas ini.
Begitu juga konformisi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.33',
            'Kontrol Sosial',
            NULL,
            '303.33 Kontrol Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.33 Kontrol Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.34',
            'Kepemimpinan',
            NULL,
            '303.34 Kepemimpinan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kooperatif, pengaruh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.34 Kepemimpinan"}]'::jsonb,
            8,
            'Kooperatif, pengaruh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.37',
            'Norma Sosial',
            NULL,
            '303.37 Norma Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.37 Norma Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.38',
            'Opini Publik',
            NULL,
            '303.38 Opini Publik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sikap/pendirian masuk ke kelas ini."},{"type":"note","text":"Begitu juga opini masyarakat."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.38 Opini Publik"}]'::jsonb,
            8,
            'Sikap/pendirian masuk ke kelas ini.
Begitu juga opini masyarakat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.44',
            'Pertumbuhan Sosial, Perkembangan Sosial',
            NULL,
            '303.44 Pertumbuhan Sosial, Perkembangan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.44 Pertumbuhan Sosial, Perkembangan Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.45',
            'Kemunduran Sosial, Pembusukan Sosial',
            NULL,
            '303.45 Kemunduran Sosial, Pembusukan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.45 Kemunduran Sosial, Pembusukan Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.48',
            'Sebab-Sebab Perubahan Sosial',
            NULL,
            '303.48 Sebab-Sebab Perubahan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.48 Sebab-Sebab Perubahan Sosial"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.49'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.49',
            'Ramalan Sosial, Perkiraan Sosial',
            NULL,
            '303.49 Ramalan Sosial, Perkiraan Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.49 Ramalan Sosial, Perkiraan Sosial"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.64',
            'Perang Sipil, Perang Saudara, dan Revolusi',
            NULL,
            '303.64 Perang Sipil, Perang Saudara, dan Revolusi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang revolusi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Revolusi Industri; kelaskan di 909.81."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"303.64 Perang Sipil, Perang Saudara, dan Revolusi"}]'::jsonb,
            10,
            'Karya interdisipliner tentang revolusi masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang perang; kelaskan di 355.02.
Jangan digunakan untuk sejarah Revolusi Industri; kelaskan di 909.81.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.66',
            'Perang dan Damai, Peperangan dan Perdamaian, Pertempuran dan Perdamaian',
            NULL,
            '303.66 Perang dan Damai, Peperangan dan Perdamaian, Pertempuran dan Perdamaian',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pasifisme, sosiologi perang/sosiologi peperangan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah perang secara spesifik; kelaskan di 940 - 999."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"303.66 Perang dan Damai, Peperangan dan Perdamaian, Pertempuran dan Perdamaian"}]'::jsonb,
            10,
            'Pasifisme, sosiologi perang/sosiologi peperangan masuk ke kelas ini.
Jangan digunakan untuk sejarah perang secara spesifik; kelaskan di 940 - 999.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.69',
            'Resolusi Konflik, Pemecahan Konflik, Penyelesaian Konflik',
            NULL,
            '303.69 Resolusi Konflik, Pemecahan Konflik, Penyelesaian Konflik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Faktor-faktor yang Memengaruhi Tingkah Laku Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"303.69 Resolusi Konflik, Pemecahan Konflik, Penyelesaian Konflik"}]'::jsonb,
            10,
            'Faktor-faktor yang Memengaruhi Tingkah Laku Sosial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.625'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.625',
            'Teror, Terorisme',
            NULL,
            '303.625 Teror, Terorisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"303.625 Teror, Terorisme"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.61',
            'Karakteristik Populasi, Karakteristik Penduduk',
            NULL,
            '304.61 Karakteristik Populasi, Karakteristik Penduduk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":10,"raw_title":"304.61 Karakteristik Populasi, Karakteristik Penduduk"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.63'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.63',
            'Kelahiran',
            NULL,
            '304.63 Kelahiran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Interval kelahiran masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.63 Kelahiran"}]'::jsonb,
            11,
            'Interval kelahiran masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.64',
            'Mortalitas',
            NULL,
            '304.64 Mortalitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.64 Mortalitas"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.81',
            'Sebab-sebab Perpindahan Penduduk',
            NULL,
            '304.81 Sebab-sebab Perpindahan Penduduk',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.81 Sebab-sebab Perpindahan Penduduk"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.666'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.666',
            'Efek Demografi',
            NULL,
            '304.666 Efek Demografi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.666 Efek Demografi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.809'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.809',
            'Emigrasi',
            NULL,
            '304.809 Emigrasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.809 Emigrasi"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.23',
            'Kaum Muda, Anak-anak',
            NULL,
            '305.23 Kaum Muda, Anak-anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kaum muda sampai umur 20 tahun masuk ke kelas ini."},{"type":"note","text":"Karya interdisipliner tentang anak-anak masuk ke kelas ini."},{"type":"note","text":"Begitu juga masa anak-anak."},{"type":"exclusion_note","text":"Jangan digunakan untuk remaja, pemuda, pemudi; kelaskan di 305.235."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"305.23 Kaum Muda, Anak-anak"}]'::jsonb,
            12,
            'Kaum muda sampai umur 20 tahun masuk ke kelas ini.
Karya interdisipliner tentang anak-anak masuk ke kelas ini.
Begitu juga masa anak-anak.
Jangan digunakan untuk remaja, pemuda, pemudi; kelaskan di 305.235.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.24',
            'Orang Dewasa, Kedewasaan',
            NULL,
            '305.24 Orang Dewasa, Kedewasaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"scope_note","text":"Kelaskan orang setengah baya."},{"type":"exclusion_note","text":"Jangan digunakan untuk orang dewasa laki-laki; kelaskan di 305.31."},{"type":"exclusion_note","text":"Jangan digunakan untuk orang dewasa perempuan; kelaskan di 305.4."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.24 Orang Dewasa, Kedewasaan"}]'::jsonb,
            13,
            'Kelaskan orang setengah baya.
Jangan digunakan untuk orang dewasa laki-laki; kelaskan di 305.31.
Jangan digunakan untuk orang dewasa perempuan; kelaskan di 305.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.26',
            'Orang Lanjut Usia',
            NULL,
            '305.26 Orang Lanjut Usia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Manusia usia lanjut/manula, orang tua laki-laki, orang tua pria, orang tua perempuan, orang tua wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.26 Orang Lanjut Usia"}]'::jsonb,
            13,
            'Manusia usia lanjut/manula, orang tua laki-laki, orang tua pria, orang tua perempuan, orang tua wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.31',
            'Laki-Laki, Pria',
            NULL,
            '305.31 Laki-Laki, Pria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang laki-laki, karya interdisipliner tentang pria masuk ke kelas ini."},{"type":"note","text":"Begitu juga orang dewasa laki-laki, orang dewasa pria, laki-laki dewasa, pria dewasa."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang ayah; kelaskan di 306.8742."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.31 Laki-Laki, Pria"}]'::jsonb,
            13,
            'Karya interdisipliner tentang laki-laki, karya interdisipliner tentang pria masuk ke kelas ini.
Begitu juga orang dewasa laki-laki, orang dewasa pria, laki-laki dewasa, pria dewasa.
Jangan digunakan untuk karya komprehensif tentang ayah; kelaskan di 306.8742.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.32',
            'Peranan Sosial Laki-laki, Peranan Sosial Pria',
            NULL,
            '305.32 Peranan Sosial Laki-laki, Peranan Sosial Pria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.32 Peranan Sosial Laki-laki, Peranan Sosial Pria"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.42',
            'Peranan Sosial Perempuan, Peranan Sosial Wanita',
            NULL,
            '305.42 Peranan Sosial Perempuan, Peranan Sosial Wanita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Feminisme, gerakan wanita masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.42 Peranan Sosial Perempuan, Peranan Sosial Wanita"}]'::jsonb,
            14,
            'Feminisme, gerakan wanita masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.51',
            'Prinsip Umum Kelas Sosial',
            NULL,
            '305.51 Prinsip Umum Kelas Sosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.51 Prinsip Umum Kelas Sosial"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.52',
            'Kelas Sosial Atas, Masyarakat Sosial Atas',
            NULL,
            '305.52 Kelas Sosial Atas, Masyarakat Sosial Atas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kaum elit, kaum bangsawan, orang kaya, kaum berada masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.52 Kelas Sosial Atas, Masyarakat Sosial Atas"}]'::jsonb,
            14,
            'Kaum elit, kaum bangsawan, orang kaya, kaum berada masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.55',
            'Kelas Sosial Menengah, Masyarakat Sosial Menengah, Kaum Borjuis',
            NULL,
            '305.55 Kelas Sosial Menengah, Masyarakat Sosial Menengah, Kaum Borjuis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kelas intelektual, kelas profesional masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.55 Kelas Sosial Menengah, Masyarakat Sosial Menengah, Kaum Borjuis"}]'::jsonb,
            14,
            'Kelas intelektual, kelas profesional masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.56',
            'Kelas Sosial Bawah, Masyarakat Sosial Bawah',
            NULL,
            '305.56 Kelas Sosial Bawah, Masyarakat Sosial Bawah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kelas pekerja, kaum buruh, orang miskin, orang telantar, gelandangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.56 Kelas Sosial Bawah, Masyarakat Sosial Bawah"}]'::jsonb,
            14,
            'Kelas pekerja, kaum buruh, orang miskin, orang telantar, gelandangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.908'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.908',
            'Kelompok Disabilitas, Kelompok Difabel',
            NULL,
            '305.908 Kelompok Disabilitas, Kelompok Difabel',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Penyandang cacat, cacat tubuh/tuna daksa, buta/tuna netra, tuli/tuna rungu, bisu/tuna wicara, tuna grahita masuk ke kelas ini."},{"type":"note","text":"Kebudayaan dan Institusi Budaya"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"305.908 Kelompok Disabilitas, Kelompok Difabel"}]'::jsonb,
            18,
            'Penyandang cacat, cacat tubuh/tuna daksa, buta/tuna netra, tuli/tuna rungu, bisu/tuna wicara, tuna grahita masuk ke kelas ini.
Kebudayaan dan Institusi Budaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.89912'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.89912',
            'Kelompok Suku Papua',
            NULL,
            '305.89912 Kelompok Suku Papua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":15,"raw_title":"305.89912 Kelompok Suku Papua"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.89922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.89922',
            'Kelompok Suku Bangsa di Indonesia',
            NULL,
            '305.89922 Kelompok Suku Bangsa di Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Nomor opsional: 305.81 kelompok suku bangsa di Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk"},{"type":"note","text":"etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras"},{"type":"note","text":"Amerika Utara."},{"type":"note","text":"Lebih direkomendasikan menggunakan 305.89922 untuk kelompok suku bangsa di Indonesia."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.89922 Kelompok Suku Bangsa di Indonesia"}]'::jsonb,
            16,
            'Nomor opsional: 305.81 kelompok suku bangsa di Indonesia.
Berdasarkan instruksi Tabel 5 DDC Edisi 23 Volume 1 halaman 694 notasi -1 dapat digunakan untuk etnis dan ras tertentu termasuk
etnis dan ras Indonesia dan apabila notasi -1 digunakan untuk etnis dan ras Indonesia maka gunakan notasi -2 untuk etnis dan ras
Amerika Utara.
Lebih direkomendasikan menggunakan 305.89922 untuk kelompok suku bangsa di Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.90691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.90691',
            'Orang Asing',
            NULL,
            '305.90691 Orang Asing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.90691 Orang Asing"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.90692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.90692',
            'Masyarakat Antisosial',
            NULL,
            '305.90692 Masyarakat Antisosial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.90692 Masyarakat Antisosial"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.90695'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.90695',
            'Masyarakat Korban Perang',
            NULL,
            '305.90695 Masyarakat Korban Perang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.90695 Masyarakat Korban Perang"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.90697'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.90697',
            'Masyarakat Veteran',
            NULL,
            '305.90697 Masyarakat Veteran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"305.90697 Masyarakat Veteran"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.799221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.799221',
            'Masyarakat yang Menggunakan Bahasa Indonesia',
            NULL,
            '305.799221 Masyarakat yang Menggunakan Bahasa Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Nomor opsional: 305.71 masyarakat yang berbahasa Indonesia."},{"type":"note","text":"Masyarakat Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 Volume 1 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk"},{"type":"note","text":"bahasa Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 305.799221 untuk masyarakat yang berbahasa Indonesia."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":15,"raw_title":"305.799221 Masyarakat yang Menggunakan Bahasa Indonesia"}]'::jsonb,
            15,
            'Nomor opsional: 305.71 masyarakat yang berbahasa Indonesia.
Masyarakat Indonesia masuk ke kelas ini.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 Volume 1 halaman 728 Opsi B notasi -1 dapat digunakan untuk bahasa tertentu termasuk
bahasa Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 305.799221 untuk masyarakat yang berbahasa Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.23',
            'Institusi Legislatif',
            NULL,
            '306.23 Institusi Legislatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.23 Institusi Legislatif"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.24',
            'Institusi Eksekutif',
            NULL,
            '306.24 Institusi Eksekutif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.24 Institusi Eksekutif"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.25',
            'Institusi Yudikatif',
            NULL,
            '306.25 Institusi Yudikatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":18,"raw_title":"306.25 Institusi Yudikatif"}]'::jsonb,
            18,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.27',
            'Institusi Militer',
            NULL,
            '306.27 Institusi Militer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiologi militer masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.27 Institusi Militer"}]'::jsonb,
            19,
            'Sosiologi militer masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.28'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.28',
            'Institusi Polisi',
            NULL,
            '306.28 Institusi Polisi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.28 Institusi Polisi"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.32',
            'Sistem Kepemilikan',
            NULL,
            '306.32 Sistem Kepemilikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.32 Sistem Kepemilikan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.34'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.34',
            'Sistem Produksi dan Sistem Pertukaran',
            NULL,
            '306.34 Sistem Produksi dan Sistem Pertukaran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.34 Sistem Produksi dan Sistem Pertukaran"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.36',
            'Sistem Perburuhan',
            NULL,
            '306.36 Sistem Perburuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiologi industri, sosiologi pekerjaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.36 Sistem Perburuhan"}]'::jsonb,
            19,
            'Sosiologi industri, sosiologi pekerjaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.42',
            'Sosiologi Pengetahuan',
            NULL,
            '306.42 Sosiologi Pengetahuan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.42 Sosiologi Pengetahuan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.43',
            'Sosiologi Pendidikan, Antropologi Pendidikan',
            NULL,
            '306.43 Sosiologi Pendidikan, Antropologi Pendidikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.43 Sosiologi Pendidikan, Antropologi Pendidikan"}]'::jsonb,
            19,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.44',
            'Antropologi Bahasa, Antropologi Linguistik',
            NULL,
            '306.44 Antropologi Bahasa, Antropologi Linguistik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiolinguistik/sosiologi bahasa, etnolinguistik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.44 Antropologi Bahasa, Antropologi Linguistik"}]'::jsonb,
            19,
            'Sosiolinguistik/sosiologi bahasa, etnolinguistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.74',
            'Prostitusi, Pelacuran',
            NULL,
            '306.74 Prostitusi, Pelacuran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pelacur, wanita tuna susila/WTS, pekerja seks komersial/PSK masuk ke kelas ini."},{"type":"note","text":"Begitu juga lokalisasi, tempat pelacuran, rumah bordil."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.74 Prostitusi, Pelacuran"}]'::jsonb,
            20,
            'Pelacur, wanita tuna susila/WTS, pekerja seks komersial/PSK masuk ke kelas ini.
Begitu juga lokalisasi, tempat pelacuran, rumah bordil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.76',
            'Orientasi Seksual, Transgender, Interseksualitas',
            NULL,
            '306.76 Orientasi Seksual, Transgender, Interseksualitas',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Aseksual, heteroseksual, biseksual, homoseksual, lesbian masuk ke kelas ini."},{"type":"note","text":"Begitu juga gay, lesbi, banci."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.76 Orientasi Seksual, Transgender, Interseksualitas"}]'::jsonb,
            20,
            'Aseksual, heteroseksual, biseksual, homoseksual, lesbian masuk ke kelas ini.
Begitu juga gay, lesbi, banci.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.77',
            'Praktik yang Berhubungan dengan Kegiatan Seksual',
            NULL,
            '306.77 Praktik yang Berhubungan dengan Kegiatan Seksual',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Masturbasi, onani, oral seks, sadisme, masosisme masuk ke kelas ini."},{"type":"note","text":"Pernikahan, Kemitraan, Perserikatan, Kekeluargaan"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.77 Praktik yang Berhubungan dengan Kegiatan Seksual"}]'::jsonb,
            20,
            'Masturbasi, onani, oral seks, sadisme, masosisme masuk ke kelas ini.
Pernikahan, Kemitraan, Perserikatan, Kekeluargaan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.843',
            'Pernikahan Antaragama, Perkawinan Antaragama',
            NULL,
            '306.843 Pernikahan Antaragama, Perkawinan Antaragama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pernikahan beda agama, perkawinan beda agama masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.843 Pernikahan Antaragama, Perkawinan Antaragama"}]'::jsonb,
            21,
            'Pernikahan beda agama, perkawinan beda agama masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.858'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.858',
            'Keluarga Patriarkal, Keluarga Patriarki',
            NULL,
            '306.858 Keluarga Patriarkal, Keluarga Patriarki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.858 Keluarga Patriarkal, Keluarga Patriarki"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.859'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.859',
            'Keluarga Matriarkal, Keluarga Matriarki',
            NULL,
            '306.859 Keluarga Matriarkal, Keluarga Matriarki',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.859 Keluarga Matriarkal, Keluarga Matriarki"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.872',
            'Hubungan Suami Istri',
            NULL,
            '306.872 Hubungan Suami Istri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Orang yang sudah menikah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.872 Hubungan Suami Istri"}]'::jsonb,
            21,
            'Orang yang sudah menikah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.874',
            'Hubungan Orangtua dengan Anak',
            NULL,
            '306.874 Hubungan Orangtua dengan Anak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Orangtua masuk ke kelas ini."},{"type":"note","text":"Begitu juga anak tiri, anak adopsi."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.874 Hubungan Orangtua dengan Anak"}]'::jsonb,
            22,
            'Orangtua masuk ke kelas ini.
Begitu juga anak tiri, anak adopsi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.875'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.875',
            'Hubungan Antarsaudara, Hubungan dengan Saudara',
            NULL,
            '306.875 Hubungan Antarsaudara, Hubungan dengan Saudara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.87' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.875 Hubungan Antarsaudara, Hubungan dengan Saudara"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.8422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.8422',
            'Monogami',
            NULL,
            '306.8422 Monogami',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.8422 Monogami"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.8423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.8423',
            'Poligami',
            NULL,
            '306.8423 Poligami',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Poliandri, poligini masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":21,"raw_title":"306.8423 Poligami"}]'::jsonb,
            21,
            'Poliandri, poligini masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.12',
            'Sosiologi Kemasyarakatan',
            NULL,
            '307.12 Sosiologi Kemasyarakatan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.12 Sosiologi Kemasyarakatan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.24',
            'Perpindahan Masyarakat dari Desa ke Kota',
            NULL,
            '307.24 Perpindahan Masyarakat dari Desa ke Kota',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Urbanisasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.24 Perpindahan Masyarakat dari Desa ke Kota"}]'::jsonb,
            23,
            'Urbanisasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.26',
            'Perpindahan Masyarakat dari Kota ke Desa',
            NULL,
            '307.26 Perpindahan Masyarakat dari Kota ke Desa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Transmigrasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.26 Perpindahan Masyarakat dari Kota ke Desa"}]'::jsonb,
            23,
            'Transmigrasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.72',
            'Masyarakat Desa, Masyarakat Pedesaan',
            NULL,
            '307.72 Masyarakat Desa, Masyarakat Pedesaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sosiologi pedesaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga desa, dusun, dukuh."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.72 Masyarakat Desa, Masyarakat Pedesaan"}]'::jsonb,
            23,
            'Sosiologi pedesaan masuk ke kelas ini.
Begitu juga desa, dusun, dukuh.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.74',
            'Masyarakat Pinggiran',
            NULL,
            '307.74 Masyarakat Pinggiran',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"307.74 Masyarakat Pinggiran"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.76',
            'Masyarakat Urban, Masyarakat Kota, Masyarakat Perkotaan',
            NULL,
            '307.76 Masyarakat Urban, Masyarakat Kota, Masyarakat Perkotaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya komprehensif tentang kota masuk ke kelas ini."},{"type":"note","text":"Begitu juga sosiologi perkotaan."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"307.76 Masyarakat Urban, Masyarakat Kota, Masyarakat Perkotaan"}]'::jsonb,
            24,
            'Karya komprehensif tentang kota masuk ke kelas ini.
Begitu juga sosiologi perkotaan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.77',
            'Masyarakat Mandiri',
            NULL,
            '307.77 Masyarakat Mandiri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Masyarakat madani, masyarakat anarkis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"307.77 Masyarakat Mandiri"}]'::jsonb,
            24,
            'Masyarakat madani, masyarakat anarkis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.336'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.336',
            'Sosiologi Perumahan',
            NULL,
            '307.336 Sosiologi Perumahan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.336 Sosiologi Perumahan"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.222',
            'Komunikasi Nonverbal',
            NULL,
            '302.222 Komunikasi Nonverbal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Sinyal asap, bahasa tubuh, gesture masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.222 Komunikasi Nonverbal"}]'::jsonb,
            6,
            'Sinyal asap, bahasa tubuh, gesture masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.224',
            'Komunikasi Verbal',
            NULL,
            '302.224 Komunikasi Verbal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.22' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Komunikasi oral, komunikasi percakapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.224 Komunikasi Verbal"}]'::jsonb,
            6,
            'Komunikasi oral, komunikasi percakapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.343',
            'Bully, Gangguan, Perundungan, Penindasan',
            NULL,
            '302.343 Bully, Gangguan, Perundungan, Penindasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.34' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":7,"raw_title":"302.343 Bully, Gangguan, Perundungan, Penindasan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.2223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.2223',
            'Simbol',
            NULL,
            '302.2223 Simbol',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.222' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang simbol dan simbolisme, komunikasi dengan simbol masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.2223 Simbol"}]'::jsonb,
            6,
            'Karya interdisipliner tentang simbol dan simbolisme, komunikasi dengan simbol masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '302.2244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '302.2244',
            'Komunikasi Tertulis, Literasi',
            NULL,
            '302.2244 Komunikasi Tertulis, Literasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '302.224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Komunikasi dengan tulisan, keterampilan literasi, karya komprehensif tentang literasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga buta huruf, tidak bisa membaca."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":6,"raw_title":"302.2244 Komunikasi Tertulis, Literasi"}]'::jsonb,
            6,
            'Komunikasi dengan tulisan, keterampilan literasi, karya komprehensif tentang literasi masuk ke kelas ini.
Begitu juga buta huruf, tidak bisa membaca.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.375'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.375',
            'Propaganda',
            NULL,
            '303.375 Propaganda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.37' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.375 Propaganda"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.385'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.385',
            'Praduga, Stereotip',
            NULL,
            '303.385 Praduga, Stereotip',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.38' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":8,"raw_title":"303.385 Praduga, Stereotip"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.482'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.482',
            'Kontak Antarbudaya, Pertemuan Antarbudaya, Pertukaran Budaya',
            NULL,
            '303.482 Kontak Antarbudaya, Pertemuan Antarbudaya, Pertukaran Budaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Akulturasi, asimilasi, pertukaran kebudayaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.482 Kontak Antarbudaya, Pertemuan Antarbudaya, Pertukaran Budaya"}]'::jsonb,
            9,
            'Akulturasi, asimilasi, pertukaran kebudayaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.483'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.483',
            'Perubahan Sosial Karena Perkembangan Ilmu Pengetahuan',
            NULL,
            '303.483 Perubahan Sosial Karena Perkembangan Ilmu Pengetahuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.483 Perubahan Sosial Karena Perkembangan Ilmu Pengetahuan"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.484'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.484',
            'Perubahan Sosial Karena Reformasi Sosial',
            NULL,
            '303.484 Perubahan Sosial Karena Reformasi Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Perbedaan pendapat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.484 Perubahan Sosial Karena Reformasi Sosial"}]'::jsonb,
            9,
            'Perbedaan pendapat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '303.485'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '303.485',
            'Perubahan Sosial Karena Bencana',
            NULL,
            '303.485 Perubahan Sosial Karena Bencana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '303.48' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Perubahan sosial karena gempa bumi, perubahan sosial karena pandemik masuk ke kelas ini."},{"type":"note","text":"Begitu juga perubahan sosial karena perang."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":9,"raw_title":"303.485 Perubahan Sosial Karena Bencana"}]'::jsonb,
            9,
            'Perubahan sosial karena gempa bumi, perubahan sosial karena pandemik masuk ke kelas ini.
Begitu juga perubahan sosial karena perang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.633',
            'Fertilitas',
            NULL,
            '304.633 Fertilitas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.63' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Infertilitas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.633 Fertilitas"}]'::jsonb,
            11,
            'Infertilitas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.645',
            'Harapan Hidup',
            NULL,
            '304.645 Harapan Hidup',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.64' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.645 Harapan Hidup"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '304.645598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '304.645598',
            'Harapan Hidup di Indonesia',
            NULL,
            '304.645598 Harapan Hidup di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '304.645' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Tambahkan pada nomor dasar 304.645 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: harapan hidup di Surabaya 304.6455982861."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":11,"raw_title":"304.645598 Harapan Hidup di Indonesia"}]'::jsonb,
            11,
            'Tambahkan pada nomor dasar 304.645 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: harapan hidup di Surabaya 304.6455982861.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.231',
            'Perkembangan Anak',
            NULL,
            '305.231 Perkembangan Anak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang perkembangan anak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.231 Perkembangan Anak"}]'::jsonb,
            13,
            'Karya interdisipliner tentang perkembangan anak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.232',
            'Bayi',
            NULL,
            '305.232 Bayi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Balita/bayi di bawah lima tahun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.232 Bayi"}]'::jsonb,
            13,
            'Balita/bayi di bawah lima tahun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.235',
            'Remaja, Pemuda, Pemudi',
            NULL,
            '305.235 Remaja, Pemuda, Pemudi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Anak baru gede/ABG, masa puber, pubertas masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.235 Remaja, Pemuda, Pemudi"}]'::jsonb,
            13,
            'Anak baru gede/ABG, masa puber, pubertas masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.512',
            'Prinsip Strata Sosial, Prinsip Stratifikasi Sosial',
            NULL,
            '305.512 Prinsip Strata Sosial, Prinsip Stratifikasi Sosial',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":14,"raw_title":"305.512 Prinsip Strata Sosial, Prinsip Stratifikasi Sosial"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.23082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.23082',
            'Anak Perempuan',
            NULL,
            '305.23082 Anak Perempuan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang perempuan; kelaskan di 305.4."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"305.23082 Anak Perempuan"}]'::jsonb,
            12,
            'Jangan digunakan untuk karya interdisipliner tentang perempuan; kelaskan di 305.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.230811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.230811',
            'Anak Laki-laki',
            NULL,
            '305.230811 Anak Laki-laki',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang laki-laki; kelaskan di 305.31."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":12,"raw_title":"305.230811 Anak Laki-laki"}]'::jsonb,
            12,
            'Jangan digunakan untuk karya interdisipliner tentang laki-laki; kelaskan di 305.31.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.899222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.899222',
            'Kelompok Suku Jawa, Kelompok Etnis Jawa',
            NULL,
            '305.899222 Kelompok Suku Jawa, Kelompok Etnis Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Begitu juga kelompok suku Betawi, kelompok etnis Betawi."},{"type":"note","text":"Begitu juga kelompok suku Osing, kelompok etnis Osing."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.899222 Kelompok Suku Jawa, Kelompok Etnis Jawa"}]'::jsonb,
            16,
            'Begitu juga kelompok suku Betawi, kelompok etnis Betawi.
Begitu juga kelompok suku Osing, kelompok etnis Osing.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.899224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.899224',
            'Kelompok Suku Sumatera, Kelompok Etnis Sumatera',
            NULL,
            '305.899224 Kelompok Suku Sumatera, Kelompok Etnis Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.899224 Kelompok Suku Sumatera, Kelompok Etnis Sumatera"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.899225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.899225',
            'Kelompok Suku Kalimantan, Kelompok Etnis Kalimantan',
            NULL,
            '305.899225 Kelompok Suku Kalimantan, Kelompok Etnis Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kelompok suku Dayak, kelompok etnis Dayak masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.899225 Kelompok Suku Kalimantan, Kelompok Etnis Kalimantan"}]'::jsonb,
            17,
            'Kelompok suku Dayak, kelompok etnis Dayak masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.899226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.899226',
            'Kelompok Suku Sulawesi, Kelompok Etnis Sulawesi',
            NULL,
            '305.899226 Kelompok Suku Sulawesi, Kelompok Etnis Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.899226 Kelompok Suku Sulawesi, Kelompok Etnis Sulawesi"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.906914'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.906914',
            'Orang Buangan, Pengungsi, Masyarakat Tanpa Kewarganegaraan',
            NULL,
            '305.906914 Orang Buangan, Pengungsi, Masyarakat Tanpa Kewarganegaraan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.90691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Pendatang gelap, imigran gelap, pengungsi perang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.906914 Orang Buangan, Pengungsi, Masyarakat Tanpa Kewarganegaraan"}]'::jsonb,
            17,
            'Pendatang gelap, imigran gelap, pengungsi perang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.906918'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.906918',
            'Masyarakat Nomaden',
            NULL,
            '305.906918 Masyarakat Nomaden',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.90691' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.906918 Masyarakat Nomaden"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992232',
            'Kelompok Suku Sunda, Kelompok Etnis Sunda',
            NULL,
            '305.8992232 Kelompok Suku Sunda, Kelompok Etnis Sunda',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Begitu juga kelompok suku Baduy, kelompok etnis Baduy."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992232 Kelompok Suku Sunda, Kelompok Etnis Sunda"}]'::jsonb,
            16,
            'Begitu juga kelompok suku Baduy, kelompok etnis Baduy.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992234'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992234',
            'Kelompok Suku Madura, Kelompok Etnis Madura',
            NULL,
            '305.8992234 Kelompok Suku Madura, Kelompok Etnis Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992234 Kelompok Suku Madura, Kelompok Etnis Madura"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992238'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992238',
            'Kelompok Suku Bali, Kelompok Etnis Bali',
            NULL,
            '305.8992238 Kelompok Suku Bali, Kelompok Etnis Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.89922' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Begitu juga kelompok suku Sasak, kelompok etnis Sasak."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992238 Kelompok Suku Bali, Kelompok Etnis Bali"}]'::jsonb,
            16,
            'Begitu juga kelompok suku Sasak, kelompok etnis Sasak.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992242',
            'Kelompok Suku Aceh, Kelompok Etnis Aceh',
            NULL,
            '305.8992242 Kelompok Suku Aceh, Kelompok Etnis Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992242 Kelompok Suku Aceh, Kelompok Etnis Aceh"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992244',
            'Kelompok Suku Minangkabau, Kelompok Etnis Minangkabau',
            NULL,
            '305.8992244 Kelompok Suku Minangkabau, Kelompok Etnis Minangkabau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992244 Kelompok Suku Minangkabau, Kelompok Etnis Minangkabau"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992246'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992246',
            'Kelompok Suku Batak, Kelompok Etnis Batak',
            NULL,
            '305.8992246 Kelompok Suku Batak, Kelompok Etnis Batak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.8992246 Kelompok Suku Batak, Kelompok Etnis Batak"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992248'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992248',
            'Kelompok Suku Lampung, Kelompok Etnis Lampung',
            NULL,
            '305.8992248 Kelompok Suku Lampung, Kelompok Etnis Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899224' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.8992248 Kelompok Suku Lampung, Kelompok Etnis Lampung"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992256'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992256',
            'Kelompok Suku Banjar, Kelompok Etnis Banjar',
            NULL,
            '305.8992256 Kelompok Suku Banjar, Kelompok Etnis Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899225' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.8992256 Kelompok Suku Banjar, Kelompok Etnis Banjar"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992262',
            'Kelompok Suku Bugis, Kelompok Etnis Bugis',
            NULL,
            '305.8992262 Kelompok Suku Bugis, Kelompok Etnis Bugis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.8992262 Kelompok Suku Bugis, Kelompok Etnis Bugis"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.8992264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.8992264',
            'Kelompok Suku Makassar, Kelompok Etnis Makassar',
            NULL,
            '305.8992264 Kelompok Suku Makassar, Kelompok Etnis Makassar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.899226' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.8992264 Kelompok Suku Makassar, Kelompok Etnis Makassar"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.23086945'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.23086945',
            'Anak Yatim Piatu',
            NULL,
            '305.23086945 Anak Yatim Piatu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":13,"raw_title":"305.23086945 Anak Yatim Piatu"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.89922462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.89922462',
            'Kelompok Suku Batak Toba, Kelompok Etnis Batak Toba',
            NULL,
            '305.89922462 Kelompok Suku Batak Toba, Kelompok Etnis Batak Toba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.8992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":16,"raw_title":"305.89922462 Kelompok Suku Batak Toba, Kelompok Etnis Batak Toba"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '305.89922466'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '305.89922466',
            'Kelompok Suku Batak Dairi, Kelompok Suku Pakpak, Kelompok Etnis Batak Dairi, Kelompok Etnis Pakpak',
            NULL,
            '305.89922466 Kelompok Suku Batak Dairi, Kelompok Suku Pakpak, Kelompok Etnis Batak Dairi, Kelompok Etnis Pakpak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '305.8992246' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":17,"raw_title":"305.89922466 Kelompok Suku Batak Dairi, Kelompok Suku Pakpak, Kelompok Etnis Batak Dairi, Kelompok Etnis Pakpak"}]'::jsonb,
            17,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.362',
            'Perbudakan',
            NULL,
            '306.362 Perbudakan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.36' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya interdisipliner tentang budak, perbudakan dan perdagangan budak masuk ke kelas ini."},{"type":"note","text":"Begitu juga perdagangan manusia."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":19,"raw_title":"306.362 Perbudakan"}]'::jsonb,
            19,
            'Karya interdisipliner tentang budak, perbudakan dan perdagangan budak masuk ke kelas ini.
Begitu juga perdagangan manusia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.446'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.446',
            'Bilingualisme dan Multilingualisme',
            NULL,
            '306.446 Bilingualisme dan Multilingualisme',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.44' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Dwikulturalisme, multikulturalisme masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":20,"raw_title":"306.446 Bilingualisme dan Multilingualisme"}]'::jsonb,
            20,
            'Dwikulturalisme, multikulturalisme masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.8742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.8742',
            'Hubungan Ayah dan Anak, Ayah, Sosiologi Kaum Ayah',
            NULL,
            '306.8742 Hubungan Ayah dan Anak, Ayah, Sosiologi Kaum Ayah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.874' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Hubungan bapak dan anak, sosiologi kaum bapak, karya komprehensif tentang ayah, karya komprehensif tentang bapak masuk ke"},{"type":"note","text":"kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.8742 Hubungan Ayah dan Anak, Ayah, Sosiologi Kaum Ayah"}]'::jsonb,
            22,
            'Hubungan bapak dan anak, sosiologi kaum bapak, karya komprehensif tentang ayah, karya komprehensif tentang bapak masuk ke
kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.8743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.8743',
            'Hubungan Ibu dan Anak, Ibu, Sosiologi Kaum Ibu',
            NULL,
            '306.8743 Hubungan Ibu dan Anak, Ibu, Sosiologi Kaum Ibu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.874' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Karya komprehensif tentang ibu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.8743 Hubungan Ibu dan Anak, Ibu, Sosiologi Kaum Ibu"}]'::jsonb,
            22,
            'Karya komprehensif tentang ibu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '306.87432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '306.87432',
            'Ibu yang Membesarkan Anaknya Sendirian',
            NULL,
            '306.87432 Ibu yang Membesarkan Anaknya Sendirian',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '306.8743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Orang tua tunggal masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":22,"raw_title":"306.87432 Ibu yang Membesarkan Anaknya Sendirian"}]'::jsonb,
            22,
            'Orang tua tunggal masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.772'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.772',
            'Masyarakat Tribal, Masyarakat Suku',
            NULL,
            '307.772 Masyarakat Tribal, Masyarakat Suku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.77' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Persukuan masuk ke kelas ini."},{"type":"note","text":"Begitu juga hubungan persukuan, hubungan antarsuku."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"307.772 Masyarakat Tribal, Masyarakat Suku"}]'::jsonb,
            24,
            'Persukuan masuk ke kelas ini.
Begitu juga hubungan persukuan, hubungan antarsuku.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.776'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.776',
            'Kibbutzim dan Moshavim',
            NULL,
            '307.776 Kibbutzim dan Moshavim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.77' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Perkampungan dan pemukiman orang Yahudi."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":24,"raw_title":"307.776 Kibbutzim dan Moshavim"}]'::jsonb,
            24,
            'Perkampungan dan pemukiman orang Yahudi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '307.3362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '307.3362',
            'Tetangga, Perkampungan, Pemukiman',
            NULL,
            '307.3362 Tetangga, Perkampungan, Pemukiman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '307.336' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu-ilmu Sosial"},{"type":"note","text":"Kampung masuk ke kelas ini."},{"type":"note","text":"Begitu juga hubungan bertetangga, hubungan antartetangga."}]'::jsonb,
            '[{"file":"Kelas 300-309.pdf","page":23,"raw_title":"307.3362 Tetangga, Perkampungan, Pemukiman"}]'::jsonb,
            23,
            'Kampung masuk ke kelas ini.
Begitu juga hubungan bertetangga, hubungan antartetangga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 300.1–309 (Sosiologi & Antropologi) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
