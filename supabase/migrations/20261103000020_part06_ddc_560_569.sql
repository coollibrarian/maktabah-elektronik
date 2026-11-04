-- ====================================================================
-- Maktabah Elektronik — DDC 560–569 (Paleontologi & Fosil) (Bagian 06 dari 09)
-- Total Entri: 69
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560',
            'Paleontologi, Paleozoologi, Paleologi',
            NULL,
            '560 Paleontologi, Paleozoologi, Paleologi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Paleontologi: Ilmu yang mempelajari fosil dan bentuk kehidupan pada zaman prasejarah."},{"type":"note","text":"Paleozoologi: cabang paleologi yang mempelajari fosil hewan."},{"type":"note","text":"Paleologi: ilmu yang mempelajari kepurbakalaan."},{"type":"note","text":"Karya komprehensif tentang fosil masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk arkeologi; kelaskan di 930.1."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560 Paleontologi, Paleozoologi, Paleologi"}]'::jsonb,
            1,
            'Paleontologi: Ilmu yang mempelajari fosil dan bentuk kehidupan pada zaman prasejarah.
Paleozoologi: cabang paleologi yang mempelajari fosil hewan.
Paleologi: ilmu yang mempelajari kepurbakalaan.
Karya komprehensif tentang fosil masuk ke kelas ini.
Jangan digunakan untuk arkeologi; kelaskan di 930.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.1',
            'Filsafat dan Teori Paleontologi',
            NULL,
            '560.1 Filsafat dan Teori Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Filsafat dan teori paleozoologi, filsafat dan teori paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560.1 Filsafat dan Teori Paleontologi"}]'::jsonb,
            1,
            'Filsafat dan teori paleozoologi, filsafat dan teori paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.1 - 560.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.1 - 560.9',
            'Subdivisi Standar dari Paleontologi',
            NULL,
            '560.1 - 560.9 Subdivisi Standar dari Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560.1 - 560.9 Subdivisi Standar dari Paleontologi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.3',
            'Kamus Paleontologi, Ensiklopedia Paleontologi, Konkordans Paleontologi',
            NULL,
            '560.3 Kamus Paleontologi, Ensiklopedia Paleontologi, Konkordans Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Kamus paleozoologi, ensiklopedia paleozoologi, konkordans paleozoologi, kamus paleologi, ensiklopedia paleologi, konkordans"},{"type":"note","text":"paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.3 Kamus Paleontologi, Ensiklopedia Paleontologi, Konkordans Paleontologi"}]'::jsonb,
            2,
            'Kamus paleozoologi, ensiklopedia paleozoologi, konkordans paleozoologi, kamus paleologi, ensiklopedia paleologi, konkordans
paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.5',
            'Terbitan Berseri Paleontologi, Terbitan Berkala Paleontologi',
            NULL,
            '560.5 Terbitan Berseri Paleontologi, Terbitan Berkala Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Majalah paleontologi, jurnal paleontologi, buletin paleontologi, majalah paleozoologi, jurnal paleozoologi, buletin paleozoologi, majalah"},{"type":"note","text":"paleologi, jurnal paleologi, buletin paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.5 Terbitan Berseri Paleontologi, Terbitan Berkala Paleontologi"}]'::jsonb,
            2,
            'Majalah paleontologi, jurnal paleontologi, buletin paleontologi, majalah paleozoologi, jurnal paleozoologi, buletin paleozoologi, majalah
paleologi, jurnal paleologi, buletin paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.6',
            'Organisasi dan Manajemen Paleontologi',
            NULL,
            '560.6 Organisasi dan Manajemen Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Organisasi dan manajemen paleozoologi, organisasi dan manajemen paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.6 Organisasi dan Manajemen Paleontologi"}]'::jsonb,
            2,
            'Organisasi dan manajemen paleozoologi, organisasi dan manajemen paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.7',
            'Pendidikan Paleontologi, Paleozoologi, Paleologi',
            NULL,
            '560.7 Pendidikan Paleontologi, Paleozoologi, Paleologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Pendidikan paleozoologi, pendidikan paleologi, pelatihan paleozoologi, pelatihan paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.7 Pendidikan Paleontologi, Paleozoologi, Paleologi"}]'::jsonb,
            2,
            'Pendidikan paleozoologi, pendidikan paleologi, pelatihan paleozoologi, pelatihan paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.9',
            'Sejarah Paleontologi, Paleozoologi, Paleologi; Lokasi Geografis Tertentu Paleontologi, Paleozoologi, Paleologi',
            NULL,
            '560.9 Sejarah Paleontologi, Paleozoologi, Paleologi; Lokasi Geografis Tertentu Paleontologi, Paleozoologi, Paleologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: paleontologi, paleozologi, paleologi di Indonesia 560.9598; sejarah paleontologi, paleozologi, paleologi di Indonesia 560.9598."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.9 Sejarah Paleontologi, Paleozoologi, Paleologi; Lokasi Geografis Tertentu Paleontologi, Paleozoologi, Paleologi"}]'::jsonb,
            2,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: paleontologi, paleozologi, paleologi di Indonesia 560.9598; sejarah paleontologi, paleozologi, paleologi di Indonesia 560.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.25',
            'Direktori Paleontologi',
            NULL,
            '560.25 Direktori Paleontologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Direktori paleozoologi, direktori paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560.25 Direktori Paleontologi"}]'::jsonb,
            1,
            'Direktori paleozoologi, direktori paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.45',
            'Paleoekologi dan Fosil dari Lingkungan Tertentu',
            NULL,
            '560.45 Paleoekologi dan Fosil dari Lingkungan Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Paleoekologi lautan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.45 Paleoekologi dan Fosil dari Lingkungan Tertentu"}]'::jsonb,
            2,
            'Paleoekologi lautan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.285',
            'Pengolahan dan Analisa Data Paleontologi, Paleozologi, Paleologi',
            NULL,
            '560.285 Pengolahan dan Analisa Data Paleontologi, Paleozologi, Paleologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Proses komputerisasi paleontologi, paleozoologi, paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560.285 Pengolahan dan Analisa Data Paleontologi, Paleozologi, Paleologi"}]'::jsonb,
            1,
            'Proses komputerisasi paleontologi, paleozoologi, paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561',
            'Paleobotani, Mikroorganisme Fosil',
            NULL,
            '561 Paleobotani, Mikroorganisme Fosil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Paleobotani: cabang paleontologi yang mempelajari fosil tumbuh-tumbuhan."},{"type":"note","text":"Fosil spermathophyta, fosil angiospermae, fosil mikroornganisme masuk ke kelas ini."},{"type":"note","text":"Begitu juga fosil pollen/tepung sari, fosil spora, fosil buah-buahan, fosil benih, fosil biji-bijian, fosil daun, fosil pohon, fosil kayu."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561 Paleobotani, Mikroorganisme Fosil"}]'::jsonb,
            3,
            'Paleobotani: cabang paleontologi yang mempelajari fosil tumbuh-tumbuhan.
Fosil spermathophyta, fosil angiospermae, fosil mikroornganisme masuk ke kelas ini.
Begitu juga fosil pollen/tepung sari, fosil spora, fosil buah-buahan, fosil benih, fosil biji-bijian, fosil daun, fosil pohon, fosil kayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '562'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '562',
            'Fosil Invertebrata',
            NULL,
            '562 Fosil Invertebrata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil hewan tidak bertulang belakang."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"562 Fosil Invertebrata"}]'::jsonb,
            4,
            'Fosil hewan tidak bertulang belakang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563',
            'Aneka Ragam Fosil Makhluk Laut dan Fosil Invertebrata Pantai',
            NULL,
            '563 Aneka Ragam Fosil Makhluk Laut dan Fosil Invertebrata Pantai',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"563 Aneka Ragam Fosil Makhluk Laut dan Fosil Invertebrata Pantai"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '564'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '564',
            'Fosil Moluska',
            NULL,
            '564 Fosil Moluska',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil bivalvia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"564 Fosil Moluska"}]'::jsonb,
            5,
            'Fosil bivalvia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '565'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '565',
            'Fosil Arthropoda',
            NULL,
            '565 Fosil Arthropoda',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"565 Fosil Arthropoda"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '566'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '566',
            'Fosil Chordata, Fosil Vertebrata',
            NULL,
            '566 Fosil Chordata, Fosil Vertebrata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil hewan bertulang belakang."},{"type":"note","text":"Fosil cephalochordata, urochordata, tunicata, craniata, tetrapoda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"566 Fosil Chordata, Fosil Vertebrata"}]'::jsonb,
            6,
            'Fosil hewan bertulang belakang.
Fosil cephalochordata, urochordata, tunicata, craniata, tetrapoda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '567'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '567',
            'Fosil Vertebrata Berdarah Dingin',
            NULL,
            '567 Fosil Vertebrata Berdarah Dingin',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"567 Fosil Vertebrata Berdarah Dingin"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568',
            'Fosil Burung',
            NULL,
            '568 Fosil Burung',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Neornithes masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"568 Fosil Burung"}]'::jsonb,
            6,
            'Neornithes masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569',
            'Fosil Mamalia',
            NULL,
            '569 Fosil Mamalia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"569 Fosil Mamalia"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.17',
            'Stratigrafik Paleontologi',
            NULL,
            '560.17 Stratigrafik Paleontologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Stratigrafik paleozoologi, stratigrafik paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":1,"raw_title":"560.17 Stratigrafik Paleontologi"}]'::jsonb,
            1,
            'Stratigrafik paleozoologi, stratigrafik paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.72',
            'Metode Riset Penelitian dan Statistik Paleontologi, Paleozoologi, Paleologi',
            NULL,
            '560.72 Metode Riset Penelitian dan Statistik Paleontologi, Paleozoologi, Paleologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Eksperimen paleontologi, paleozologi, paleologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.72 Metode Riset Penelitian dan Statistik Paleontologi, Paleozoologi, Paleologi"}]'::jsonb,
            2,
            'Eksperimen paleontologi, paleozologi, paleologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '560.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '560.92',
            'Paleontologis, Ahli Paleontologi, Paleozoologis, Ahli Paleozoologi, Paleologis, Ahli Paleologi',
            NULL,
            '560.92 Paleontologis, Ahli Paleontologi, Paleozoologis, Ahli Paleozoologi, Paleologis, Ahli Paleologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '560.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Nomor opsional: 925.6 biografi ahli paleontologi, biografi ahli paleozoologi, biografi ahli paleologi."},{"type":"note","text":"Paleobotani, Mikroorganisme Fosil"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":2,"raw_title":"560.92 Paleontologis, Ahli Paleontologi, Paleozoologis, Ahli Paleozoologi, Paleologis, Ahli Paleologi"}]'::jsonb,
            2,
            'Nomor opsional: 925.6 biografi ahli paleontologi, biografi ahli paleozoologi, biografi ahli paleologi.
Paleobotani, Mikroorganisme Fosil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.1',
            'Topik Umum tentang Paleobotani',
            NULL,
            '561.1 Topik Umum tentang Paleobotani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Paleoekologi botani, stratigrafik paleobotani masuk ke kelas ini."},{"type":"note","text":"Begitu juga fosil pollen/tepung sari, fosil spora, fosil buah-buahan, fosil benih, fosil biji-bijian, fosil daun, fosil pohon, fosil kayu."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.1 Topik Umum tentang Paleobotani"}]'::jsonb,
            3,
            'Paleoekologi botani, stratigrafik paleobotani masuk ke kelas ini.
Begitu juga fosil pollen/tepung sari, fosil spora, fosil buah-buahan, fosil benih, fosil biji-bijian, fosil daun, fosil pohon, fosil kayu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.3',
            'Fosil Magnoliospida, Fosil Dikotil',
            NULL,
            '561.3 Fosil Magnoliospida, Fosil Dikotil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.3 Fosil Magnoliospida, Fosil Dikotil"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.4',
            'Fosil Liliopsida, Fosil Monokotil',
            NULL,
            '561.4 Fosil Liliopsida, Fosil Monokotil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil arecidae, arecaceae, palma/palma, poales, graminales/keluarga rumput-rumputan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.4 Fosil Liliopsida, Fosil Monokotil"}]'::jsonb,
            3,
            'Fosil arecidae, arecaceae, palma/palma, poales, graminales/keluarga rumput-rumputan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.5',
            'Fosil Pinophyta, Fosil Gymnosperm dan Fosil Pakis',
            NULL,
            '561.5 Fosil Pinophyta, Fosil Gymnosperm dan Fosil Pakis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil coniferales, taxales, ginkgoales, gneticae, cycadales, cycadeoidales, pteridospermae, cordaitales masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.5 Fosil Pinophyta, Fosil Gymnosperm dan Fosil Pakis"}]'::jsonb,
            3,
            'Fosil coniferales, taxales, ginkgoales, gneticae, cycadales, cycadeoidales, pteridospermae, cordaitales masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.6',
            'Fosil Cryptogamia',
            NULL,
            '561.6 Fosil Cryptogamia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.6 Fosil Cryptogamia"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.7',
            'Fosil Pteridophyta',
            NULL,
            '561.7 Fosil Pteridophyta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil sphenopsida, polypodiopsida, psilopsida, lycopsida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"561.7 Fosil Pteridophyta"}]'::jsonb,
            4,
            'Fosil sphenopsida, polypodiopsida, psilopsida, lycopsida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.8',
            'Fosil Bryophyta',
            NULL,
            '561.8 Fosil Bryophyta',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"561.8 Fosil Bryophyta"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.9',
            'Fosil Mikroorganisme',
            NULL,
            '561.9 Fosil Mikroorganisme',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil prokaryotes, fosil bacteria, fosil fungi/fosil jamur, fosil algae/fosil ganggang, fosil rumput laut, fosil protozoa, fosil"},{"type":"note","text":"zoomastigophorea, fosil foraminifera, fosil radiolaria masuk ke kelas ini."},{"type":"note","text":"Fosil Invertebrata"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"561.9 Fosil Mikroorganisme"}]'::jsonb,
            4,
            'Fosil prokaryotes, fosil bacteria, fosil fungi/fosil jamur, fosil algae/fosil ganggang, fosil rumput laut, fosil protozoa, fosil
zoomastigophorea, fosil foraminifera, fosil radiolaria masuk ke kelas ini.
Fosil Invertebrata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '562.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '562.2',
            'Fosil Konodon',
            NULL,
            '562.2 Fosil Konodon',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '562' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"562.2 Fosil Konodon"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '562.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '562.3',
            'Fosil Cacing dan Fosil Hewan yang Berkaitan',
            NULL,
            '562.3 Fosil Cacing dan Fosil Hewan yang Berkaitan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '562' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"562.3 Fosil Cacing dan Fosil Hewan yang Berkaitan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563.4',
            'Fosil Porifera, Fosil Spons dan Fosil Archaeocyatha',
            NULL,
            '563.4 Fosil Porifera, Fosil Spons dan Fosil Archaeocyatha',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '563' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil parazoa, archaeocyatha masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"563.4 Fosil Porifera, Fosil Spons dan Fosil Archaeocyatha"}]'::jsonb,
            4,
            'Fosil parazoa, archaeocyatha masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563.5',
            'Fosil Cnidara, Fosil Coelenterata',
            NULL,
            '563.5 Fosil Cnidara, Fosil Coelenterata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '563' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil scyphozoa, hydrozoa, graptolitoidea, stromatoporoidea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"563.5 Fosil Cnidara, Fosil Coelenterata"}]'::jsonb,
            4,
            'Fosil scyphozoa, hydrozoa, graptolitoidea, stromatoporoidea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563.6',
            'Fosil Anthozoa',
            NULL,
            '563.6 Fosil Anthozoa',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '563' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil coral masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":4,"raw_title":"563.6 Fosil Anthozoa"}]'::jsonb,
            4,
            'Fosil coral masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563.8',
            'Fosil Ctenophora',
            NULL,
            '563.8 Fosil Ctenophora',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '563' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"563.8 Fosil Ctenophora"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '563.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '563.9',
            'Fosil Echinodermata dan Fosil Hemichordata',
            NULL,
            '563.9 Fosil Echinodermata dan Fosil Hemichordata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '563' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil crinozoa, blastozoa, homalozoa, asterozoa, bintang laut, ophiuroidea, echinozoa, holothurioidea, hemichordata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"563.9 Fosil Echinodermata dan Fosil Hemichordata"}]'::jsonb,
            5,
            'Fosil crinozoa, blastozoa, homalozoa, asterozoa, bintang laut, ophiuroidea, echinozoa, holothurioidea, hemichordata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '564.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '564.5',
            'Fosil Cephalopoda',
            NULL,
            '564.5 Fosil Cephalopoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '564' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil nautiloidea, ammonoidea, octopoda, decapoda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"564.5 Fosil Cephalopoda"}]'::jsonb,
            5,
            'Fosil nautiloidea, ammonoidea, octopoda, decapoda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '564.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '564.6',
            'Fosil Molluscoidea',
            NULL,
            '564.6 Fosil Molluscoidea',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '564' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil entoprocta, bryozoa, brachiopoda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"564.6 Fosil Molluscoidea"}]'::jsonb,
            5,
            'Fosil entoprocta, bryozoa, brachiopoda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '565.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '565.3',
            'Fosil Crustacea dan Fosil Trilobita',
            NULL,
            '565.3 Fosil Crustacea dan Fosil Trilobita',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '565' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil bradoriida, fosil phosphatocopida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"565.3 Fosil Crustacea dan Fosil Trilobita"}]'::jsonb,
            5,
            'Fosil bradoriida, fosil phosphatocopida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '565.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '565.4',
            'Fosil Chelicerata, Fosil Arachnida',
            NULL,
            '565.4 Fosil Chelicerata, Fosil Arachnida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '565' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil architarbi, merostomata, pycnogonida, xiphosura/horseshoe crabs, eurypterida masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"565.4 Fosil Chelicerata, Fosil Arachnida"}]'::jsonb,
            5,
            'Fosil architarbi, merostomata, pycnogonida, xiphosura/horseshoe crabs, eurypterida masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '565.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '565.6',
            'Fosil Myriapoda',
            NULL,
            '565.6 Fosil Myriapoda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '565' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"565.6 Fosil Myriapoda"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '565.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '565.7',
            'Fosil Insekta, Fosil Serangga',
            NULL,
            '565.7 Fosil Insekta, Fosil Serangga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '565' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil uniramia, hexapoda, pterygota, coleoptera masuk ke kelas ini."},{"type":"note","text":"Fosil Vertebrata"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":5,"raw_title":"565.7 Fosil Insekta, Fosil Serangga"}]'::jsonb,
            5,
            'Fosil uniramia, hexapoda, pterygota, coleoptera masuk ke kelas ini.
Fosil Vertebrata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '567.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '567.2',
            'Fosil Ikan',
            NULL,
            '567.2 Fosil Ikan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '567' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil agnatha, fosil acanthodii, fosil placodermi, fosil chondrichthyes, fosil sarcopterygii, fosil hiu, fosil osteichthyes, fosil teleostei,"},{"type":"note","text":"salmoniformes/fosil salmon masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"567.2 Fosil Ikan"}]'::jsonb,
            6,
            'Fosil agnatha, fosil acanthodii, fosil placodermi, fosil chondrichthyes, fosil sarcopterygii, fosil hiu, fosil osteichthyes, fosil teleostei,
salmoniformes/fosil salmon masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '567.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '567.8',
            'Fosil Amfibi',
            NULL,
            '567.8 Fosil Amfibi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '567' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil anura, gymnophiona, labyrinthodontia, lepospondyli, urodela masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"567.8 Fosil Amfibi"}]'::jsonb,
            6,
            'Fosil anura, gymnophiona, labyrinthodontia, lepospondyli, urodela masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '567.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '567.9',
            'Fosil Reptil',
            NULL,
            '567.9 Fosil Reptil',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '567' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil archosauria, fosil diapsida, fosil dinosaurus masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang dinosaurus masuk ke kelas ini."},{"type":"note","text":"Begitu juga allosaurus, oviraptor, tryrannosaurus, diplodocus, brontosaurus, iguanodon, stegosaurus, triceratop, mesosaurus, crocodilla."},{"type":"note","text":"Fosil Burung"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"567.9 Fosil Reptil"}]'::jsonb,
            6,
            'Fosil archosauria, fosil diapsida, fosil dinosaurus masuk ke kelas ini.
Karya komprehensif tentang dinosaurus masuk ke kelas ini.
Begitu juga allosaurus, oviraptor, tryrannosaurus, diplodocus, brontosaurus, iguanodon, stegosaurus, triceratop, mesosaurus, crocodilla.
Fosil Burung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.2',
            'Fosil Archaeornithes, Fosil Hesperornith, Fosil Ichthyornithiformes',
            NULL,
            '568.2 Fosil Archaeornithes, Fosil Hesperornith, Fosil Ichthyornithiformes',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":6,"raw_title":"568.2 Fosil Archaeornithes, Fosil Hesperornith, Fosil Ichthyornithiformes"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.3',
            'Fosil Charadriiformes, Ciconiiformes, Fosil Diatrymiformes, Gruiformes, Fosil Phoenicopteriformes',
            NULL,
            '568.3 Fosil Charadriiformes, Ciconiiformes, Fosil Diatrymiformes, Gruiformes, Fosil Phoenicopteriformes',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.3 Fosil Charadriiformes, Ciconiiformes, Fosil Diatrymiformes, Gruiformes, Fosil Phoenicopteriformes"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.4',
            'Fosil Burung yang Hidup di Perairan',
            NULL,
            '568.4 Fosil Burung yang Hidup di Perairan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Anseriformes, gaviiformes, pelecaniformes, podicipediformes, procellariiformes, sphenisciformes masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.4 Fosil Burung yang Hidup di Perairan"}]'::jsonb,
            7,
            'Anseriformes, gaviiformes, pelecaniformes, podicipediformes, procellariiformes, sphenisciformes masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.5',
            'Fosil Paleognathae',
            NULL,
            '568.5 Fosil Paleognathae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Aepyornithiformes, apterygiformes, caenagnathiformes, casuariiformes, tinamiformes, ratites masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.5 Fosil Paleognathae"}]'::jsonb,
            7,
            'Aepyornithiformes, apterygiformes, caenagnathiformes, casuariiformes, tinamiformes, ratites masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.6',
            'Fosil Galliformes dan Fosil Columbiformes',
            NULL,
            '568.6 Fosil Galliformes dan Fosil Columbiformes',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.6 Fosil Galliformes dan Fosil Columbiformes"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.7',
            'Fosil Aneka Ragam Burung Darat',
            NULL,
            '568.7 Fosil Aneka Ragam Burung Darat',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Apodiformes, coliiformes, psittaciformes, trogoniformes masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.7 Fosil Aneka Ragam Burung Darat"}]'::jsonb,
            7,
            'Apodiformes, coliiformes, psittaciformes, trogoniformes masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.8',
            'Fosil Passeriformes, Fosil Burung Petengger',
            NULL,
            '568.8 Fosil Passeriformes, Fosil Burung Petengger',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.8 Fosil Passeriformes, Fosil Burung Petengger"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '568.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '568.9',
            'Fosil Falconiformes, Fosil Caprimulgiformes, Fosil Strigiformes',
            NULL,
            '568.9 Fosil Falconiformes, Fosil Caprimulgiformes, Fosil Strigiformes',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '568' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil burung rajawali, fosil burung elang masuk ke kelas ini."},{"type":"note","text":"Fosil Mamalia"}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"568.9 Fosil Falconiformes, Fosil Caprimulgiformes, Fosil Strigiformes"}]'::jsonb,
            7,
            'Fosil burung rajawali, fosil burung elang masuk ke kelas ini.
Fosil Mamalia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.2',
            'Fosil Metatheria dan Fosil Prototheria',
            NULL,
            '569.2 Fosil Metatheria dan Fosil Prototheria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil trituberculata, fosil marsupialia, fosil alloitheria, fosil eotheria, fosil monotremata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"569.2 Fosil Metatheria dan Fosil Prototheria"}]'::jsonb,
            7,
            'Fosil trituberculata, fosil marsupialia, fosil alloitheria, fosil eotheria, fosil monotremata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.3',
            'Fosil Eutheria',
            NULL,
            '569.3 Fosil Eutheria',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil edentata, fosil palaeanodonta, fosil pholidota, fosil taeniodontia, fosil tillodontia, fosil tubulidentata masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":7,"raw_title":"569.3 Fosil Eutheria"}]'::jsonb,
            7,
            'Fosil edentata, fosil palaeanodonta, fosil pholidota, fosil taeniodontia, fosil tillodontia, fosil tubulidentata masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.4',
            'Fosil Kelelawar',
            NULL,
            '569.4 Fosil Kelelawar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil megachiroptera, fosil microchiroptera masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.4 Fosil Kelelawar"}]'::jsonb,
            8,
            'Fosil megachiroptera, fosil microchiroptera masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.5',
            'Fosil Cetacea, Fosil Desmostylia, Fosil Sirenia',
            NULL,
            '569.5 Fosil Cetacea, Fosil Desmostylia, Fosil Sirenia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil mysticeti, fosil odonticeti, fosil mamalia laut masuk ke kelas ini."},{"type":"note","text":"Begitu juga fosil paus, fosil lumba-lumba."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.5 Fosil Cetacea, Fosil Desmostylia, Fosil Sirenia"}]'::jsonb,
            8,
            'Fosil mysticeti, fosil odonticeti, fosil mamalia laut masuk ke kelas ini.
Begitu juga fosil paus, fosil lumba-lumba.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.6',
            'Fosil Ungulates, Fosil Mamalia Berkuku',
            NULL,
            '569.6 Fosil Ungulates, Fosil Mamalia Berkuku',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil astrapotheria, fosil condylarthra, fosil dinocerata, fosil litopterna, fosil xenungulata, fosil proboscidea masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.6 Fosil Ungulates, Fosil Mamalia Berkuku"}]'::jsonb,
            8,
            'Fosil astrapotheria, fosil condylarthra, fosil dinocerata, fosil litopterna, fosil xenungulata, fosil proboscidea masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.7',
            'Fosil Karnivora',
            NULL,
            '569.7 Fosil Karnivora',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil hewan pemakan daging."},{"type":"note","text":"Fosil creodonta, fosil fissipedia, fosil pinnipedia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.7 Fosil Karnivora"}]'::jsonb,
            8,
            'Fosil hewan pemakan daging.
Fosil creodonta, fosil fissipedia, fosil pinnipedia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.8',
            'Fosil Primata',
            NULL,
            '569.8 Fosil Primata',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil anthropoidea, fosil pongidae, fosil monyet masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.8 Fosil Primata"}]'::jsonb,
            8,
            'Fosil anthropoidea, fosil pongidae, fosil monyet masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.9',
            'Fosil Hominidae, Fosil Manusia Purba dan Fosil Beruang',
            NULL,
            '569.9 Fosil Hominidae, Fosil Manusia Purba dan Fosil Beruang',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil manusia prasejarah masuk ke kelas ini."},{"type":"note","text":"Begitu juga ras manusia yang sudah punah."},{"type":"exclusion_note","text":"Jangan digunakan untuk manusia; kelaskan di 599.9."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.9 Fosil Hominidae, Fosil Manusia Purba dan Fosil Beruang"}]'::jsonb,
            8,
            'Fosil manusia prasejarah masuk ke kelas ini.
Begitu juga ras manusia yang sudah punah.
Jangan digunakan untuk manusia; kelaskan di 599.9.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.19',
            'Fosil Tumbuhan di Lokasi Tertentu',
            NULL,
            '561.19 Fosil Tumbuhan di Lokasi Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 561.19 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: fosil tumbuhan di Bermuda 561.19729."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.19 Fosil Tumbuhan di Lokasi Tertentu"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 561.19 notasi 1 - 9 dari Tabel 2 .
Contoh: fosil tumbuhan di Bermuda 561.19729.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '561.19598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '561.19598',
            'Fosil Tumbuhan di Indonesia',
            NULL,
            '561.19598 Fosil Tumbuhan di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '561.19' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Tambahkan pada nomor dasar 561.19 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: fosil tumbuhan di Sangiran Kabupaten Sragen 561.195982681."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":3,"raw_title":"561.19598 Fosil Tumbuhan di Indonesia"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 561.19 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: fosil tumbuhan di Sangiran Kabupaten Sragen 561.195982681.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.93',
            'Australopithecus',
            NULL,
            '569.93 Australopithecus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil australopithecines, fosil paranthropus, fosil plesinthropus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.93 Australopithecus"}]'::jsonb,
            8,
            'Fosil australopithecines, fosil paranthropus, fosil plesinthropus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.97'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.97',
            'Homo Erectus',
            NULL,
            '569.97 Homo Erectus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil manusia Heidelberg, fosil manusia Peking purba, fosil manusia Jawa purba masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":8,"raw_title":"569.97 Homo Erectus"}]'::jsonb,
            8,
            'Fosil manusia Heidelberg, fosil manusia Peking purba, fosil manusia Jawa purba masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.98',
            'Homo Sapiens',
            NULL,
            '569.98 Homo Sapiens',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil manusia Cro-Magnon, fosil manusia Rhodesia, fosil Kabwe masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":9,"raw_title":"569.98 Homo Sapiens"}]'::jsonb,
            9,
            'Fosil manusia Cro-Magnon, fosil manusia Rhodesia, fosil Kabwe masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '569.986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '569.986',
            'Homo Sapiens Neanderthals',
            NULL,
            '569.986 Homo Sapiens Neanderthals',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '569.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Paleontologi, Paleozoologi"},{"type":"note","text":"Fosil manusia modern masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 560-569.pdf","page":9,"raw_title":"569.986 Homo Sapiens Neanderthals"}]'::jsonb,
            9,
            'Fosil manusia modern masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 560–569 (Paleontologi & Fosil) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
