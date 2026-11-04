-- ====================================================================
-- Maktabah Elektronik — DDC 740–749 (Seni Grafika, Seni Dekoratif & Kerajinan) (Bagian 05 dari 13)
-- Total Entri: 131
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740',
            'Seni Grafika dan Seni Dekoratif',
            NULL,
            '740 Seni Grafika dan Seni Dekoratif',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '700' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni grafika dan seni dekoratif atau seni grafika saja masuk ke kelas ini."},{"type":"note","text":"Gambar digital, seni dua dimensi masuk ke kelas ini."},{"type":"note","text":"Begitu juga desain grafis, seni instalasi."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni rupa dan seni dekoratif; kelaskan di 701 - 709."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740 Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            1,
            'Seni grafika dan seni dekoratif atau seni grafika saja masuk ke kelas ini.
Gambar digital, seni dua dimensi masuk ke kelas ini.
Begitu juga desain grafis, seni instalasi.
Jangan digunakan untuk seni rupa dan seni dekoratif; kelaskan di 701 - 709.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.1',
            'Filsafat dan Teori Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.1 Filsafat dan Teori Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Filsafat dan teori desain grafis, filsafat dan teori seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740.1 Filsafat dan Teori Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            1,
            'Filsafat dan teori desain grafis, filsafat dan teori seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.1 - 740.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.1 - 740.9',
            'Subdivisi Standar dari Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.1 - 740.9 Subdivisi Standar dari Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740.1 - 740.9 Subdivisi Standar dari Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.3',
            'Kamus Seni Grafika dan Seni Dekoratif, Ensiklopedia Seni Grafika dan Seni Dekoratif, Konkordans Seni Grafika dan Seni',
            NULL,
            '740.3 Kamus Seni Grafika dan Seni Dekoratif, Ensiklopedia Seni Grafika dan Seni Dekoratif, Konkordans Seni Grafika dan Seni',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekoratif"},{"type":"note","text":"Kamus desain grafis, ensiklopedia desain grafis, konkordans desain grafis, kamus seni instalasi, ensiklopedia seni instalasi, konkordans"},{"type":"note","text":"seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740.3 Kamus Seni Grafika dan Seni Dekoratif, Ensiklopedia Seni Grafika dan Seni Dekoratif, Konkordans Seni Grafika dan Seni"}]'::jsonb,
            1,
            'Dekoratif
Kamus desain grafis, ensiklopedia desain grafis, konkordans desain grafis, kamus seni instalasi, ensiklopedia seni instalasi, konkordans
seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.4',
            'Ikonografi Dalam Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.4 Ikonografi Dalam Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Ikonografi dalam desain grafis, ikonografi dalam seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740.4 Ikonografi Dalam Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            1,
            'Ikonografi dalam desain grafis, ikonografi dalam seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.5',
            'Terbitan Berseri Seni Grafika dan Seni Dekoratif, Terbitan Berkala Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.5 Terbitan Berseri Seni Grafika dan Seni Dekoratif, Terbitan Berkala Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Majalah seni grafika dan seni dekoratif, jurnal seni grafika dan seni dekoratif, buletin seni grafika dan seni dekoratif masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah desain grafis, jurnal desain grafis, buletin desain grafis, majalah seni instalasi, jurnal seni instalasi, buletin seni"},{"type":"note","text":"instalasi."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"740.5 Terbitan Berseri Seni Grafika dan Seni Dekoratif, Terbitan Berkala Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            2,
            'Majalah seni grafika dan seni dekoratif, jurnal seni grafika dan seni dekoratif, buletin seni grafika dan seni dekoratif masuk ke kelas ini.
Begitu juga majalah desain grafis, jurnal desain grafis, buletin desain grafis, majalah seni instalasi, jurnal seni instalasi, buletin seni
instalasi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.7',
            'Pendidikan Seni Grafika dan Seni Dekoratif, Pelatihan Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.7 Pendidikan Seni Grafika dan Seni Dekoratif, Pelatihan Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Pendidikan desain grafis, pendidikan seni instalasi, pelatihan desain grafis, pelatihan seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"740.7 Pendidikan Seni Grafika dan Seni Dekoratif, Pelatihan Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            2,
            'Pendidikan desain grafis, pendidikan seni instalasi, pelatihan desain grafis, pelatihan seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.9',
            'Sejarah Seni Grafika dan Seni Dekoratif, Lokasi Geografis Tertentu Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.9 Sejarah Seni Grafika dan Seni Dekoratif, Lokasi Geografis Tertentu Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Sejarah desain grafis, sejarah seni instalasi, lokasi geografis tertentu desain grafis, lokasi geografis tertentu seni instalasi masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: seni grafika dan seni dekoratif di Indonesia 740.9598, sejarah desain grafis di Indonesia 740.9598, sejarah seni instalasi di"},{"type":"note","text":"Indonesia 740.9598."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"740.9 Sejarah Seni Grafika dan Seni Dekoratif, Lokasi Geografis Tertentu Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            2,
            'Sejarah desain grafis, sejarah seni instalasi, lokasi geografis tertentu desain grafis, lokasi geografis tertentu seni instalasi masuk ke
kelas ini.
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: seni grafika dan seni dekoratif di Indonesia 740.9598, sejarah desain grafis di Indonesia 740.9598, sejarah seni instalasi di
Indonesia 740.9598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.285',
            'Aplikasi Komputer untuk Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.285 Aplikasi Komputer untuk Seni Grafika dan Seni Dekoratif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Aplikasi komputer untuk desain grafis, aplikasi komputer untuk seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":1,"raw_title":"740.285 Aplikasi Komputer untuk Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            1,
            'Aplikasi komputer untuk desain grafis, aplikasi komputer untuk seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741',
            'Gambar dan Seni Menggambar',
            NULL,
            '741 Gambar dan Seni Menggambar',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni lukis; kelaskan di 750."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"741 Gambar dan Seni Menggambar"}]'::jsonb,
            2,
            'Jangan digunakan untuk seni lukis; kelaskan di 750.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '742'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '742',
            'Teknik Menggambar Perspektif, Gambar Perspektif',
            NULL,
            '742 Teknik Menggambar Perspektif, Gambar Perspektif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Teori, prinsip dan metode menggambar perspektif masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"742 Teknik Menggambar Perspektif, Gambar Perspektif"}]'::jsonb,
            7,
            'Teori, prinsip dan metode menggambar perspektif masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743',
            'Teknik Menggambar Subjek Tertentu',
            NULL,
            '743 Teknik Menggambar Subjek Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743 Teknik Menggambar Subjek Tertentu"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '744'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '744',
            'Tidak digunakan',
            NULL,
            '744 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"744 Tidak digunakan"}]'::jsonb,
            8,
            'Seni Dekoratif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745',
            'Seni Dekoratif, Seni Ornamen',
            NULL,
            '745 Seni Dekoratif, Seni Ornamen',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni dekorasi masuk ke kelas ini."},{"type":"note","text":"Begitu juga kesenian rakyat/seni rakyat."},{"type":"note","text":"Begitu juga kesenian kontemporer/seni kontemporer."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni dekoratif saja; kelaskan di 745."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745 Seni Dekoratif, Seni Ornamen"}]'::jsonb,
            8,
            'Seni dekorasi masuk ke kelas ini.
Begitu juga kesenian rakyat/seni rakyat.
Begitu juga kesenian kontemporer/seni kontemporer.
Jangan digunakan untuk seni dekoratif saja; kelaskan di 745.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746',
            'Seni Tekstil',
            NULL,
            '746 Seni Tekstil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan tekstil masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746 Seni Tekstil"}]'::jsonb,
            11,
            'Kerajinan tangan tekstil masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747',
            'Dekorasi Interior, Desain Interior',
            NULL,
            '747 Dekorasi Interior, Desain Interior',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekorasi interior, seni desain ruangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"747 Dekorasi Interior, Desain Interior"}]'::jsonb,
            12,
            'Dekorasi interior, seni desain ruangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748',
            'Seni Kaca',
            NULL,
            '748 Seni Kaca',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748 Seni Kaca"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '749'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '749',
            'Seni Furnitur',
            NULL,
            '749 Seni Furnitur',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"749 Seni Furnitur"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.72',
            'Riset Penelitian Seni Grafika dan Seni Dekoratif, Eksperimen Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.72 Riset Penelitian Seni Grafika dan Seni Dekoratif, Eksperimen Seni Grafika dan Seni Dekoratif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Riset penelitian desain grafis, eksperimen desain grafis, riset penelitian seni instalasi, eksperimen seni instalasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"740.72 Riset Penelitian Seni Grafika dan Seni Dekoratif, Eksperimen Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            2,
            'Riset penelitian desain grafis, eksperimen desain grafis, riset penelitian seni instalasi, eksperimen seni instalasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '740.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '740.92',
            'Ahli Seni Grafika dan Seni Dekoratif',
            NULL,
            '740.92 Ahli Seni Grafika dan Seni Dekoratif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '740.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Nomor opsional: 927.4 biografi ahli seni grafika dan seni dekoratif."},{"type":"note","text":"Ahli desain grafis, ahli seni instalasi masuk ke kelas ini."},{"type":"note","text":"Gambar dan Seni Menggambar"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":2,"raw_title":"740.92 Ahli Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            2,
            'Nomor opsional: 927.4 biografi ahli seni grafika dan seni dekoratif.
Ahli desain grafis, ahli seni instalasi masuk ke kelas ini.
Gambar dan Seni Menggambar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.01',
            'Filsafat dan Teori Seni Menggambar',
            NULL,
            '741.01 Filsafat dan Teori Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Estetika seni menggambar, kritik dan apresiasi seni menggambar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.01 Filsafat dan Teori Seni Menggambar"}]'::jsonb,
            3,
            'Estetika seni menggambar, kritik dan apresiasi seni menggambar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.01 - 741.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.01 - 741.09',
            'Subdivisi Standar dari Seni Menggambar',
            NULL,
            '741.01 - 741.09 Subdivisi Standar dari Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.01 - 741.09 Subdivisi Standar dari Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.2',
            'Teknik Seni Menggambar, Prosedur Seni Menggambar',
            NULL,
            '741.2 Teknik Seni Menggambar, Prosedur Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.2 Teknik Seni Menggambar, Prosedur Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.03',
            'Kamus Seni Menggambar, Ensiklopedia Seni Menggambar, Konkordans Seni Menggambar',
            NULL,
            '741.03 Kamus Seni Menggambar, Ensiklopedia Seni Menggambar, Konkordans Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.03 Kamus Seni Menggambar, Ensiklopedia Seni Menggambar, Konkordans Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.05',
            'Terbitan Berseri Seni Menggambar, Terbitan Berkala Seni Menggambar',
            NULL,
            '741.05 Terbitan Berseri Seni Menggambar, Terbitan Berkala Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Majalah seni menggambar, jurnal seni menggambar, buletin seni menggambar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.05 Terbitan Berseri Seni Menggambar, Terbitan Berkala Seni Menggambar"}]'::jsonb,
            3,
            'Majalah seni menggambar, jurnal seni menggambar, buletin seni menggambar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.5',
            'Buku Komik, Novel Grafis, Fotonovela',
            NULL,
            '741.5 Buku Komik, Novel Grafis, Fotonovela',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Komik cerita, buku cerita bergambar masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk novel dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813."},{"type":"exclusion_note","text":"Jangan digunakan untuk novel dalam kesusastraan Inggris; kelaskan di 823, dan lain-lain sesuai dengan bahasa kesusastraan masing-"},{"type":"note","text":"masing."},{"type":"note","text":"Menggambar Kartun, Teknik Menggambar Karikatur, Teknik Menggambar Komik Strip"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.5 Buku Komik, Novel Grafis, Fotonovela"},{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.5 Teknik Menggambar Buku Komik, Teknik Menggambar Novel Grafis, Teknik Menggambar Fotonovela, Teknik"}]'::jsonb,
            4,
            'Komik cerita, buku cerita bergambar masuk ke kelas ini.
Jangan digunakan untuk novel dalam kesusastraan Indonesia; kelaskan di 899.2213 atau nomor opsional 813.
Jangan digunakan untuk novel dalam kesusastraan Inggris; kelaskan di 823, dan lain-lain sesuai dengan bahasa kesusastraan masing-
masing.
Menggambar Kartun, Teknik Menggambar Karikatur, Teknik Menggambar Komik Strip'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.6',
            'Teknik Menggambar Desain Grafis, Menggambar Ilustrasi, Teknik Menggambar untuk Tujuan Komersial',
            NULL,
            '741.6 Teknik Menggambar Desain Grafis, Menggambar Ilustrasi, Teknik Menggambar untuk Tujuan Komersial',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni ilustrasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.6 Teknik Menggambar Desain Grafis, Menggambar Ilustrasi, Teknik Menggambar untuk Tujuan Komersial"}]'::jsonb,
            5,
            'Seni ilustrasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.07',
            'Pendidikan Seni Menggambar, Pelatihan Seni Menggambar',
            NULL,
            '741.07 Pendidikan Seni Menggambar, Pelatihan Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.07 Pendidikan Seni Menggambar, Pelatihan Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.7',
            'Menggambar Siluet',
            NULL,
            '741.7 Menggambar Siluet',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.7 Menggambar Siluet"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.9',
            'Sejarah Seni Menggambar, Lokasi Geografis Tertentu Seni Menggambar',
            NULL,
            '741.9 Sejarah Seni Menggambar, Lokasi Geografis Tertentu Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: seni menggambar di Indonesia 741.9598, sejarah seni menggambar di indonesia 741.9598."},{"type":"note","text":"Teknik dan Prosedur Seni Menggambar"},{"type":"note","text":"Koleksi gambar tidak terbatas lokasi asalnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.9 Sejarah Seni Menggambar, Lokasi Geografis Tertentu Seni Menggambar"},{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.9 Koleksi Gambar, Kumpulan Gambar"}]'::jsonb,
            3,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: seni menggambar di Indonesia 741.9598, sejarah seni menggambar di indonesia 741.9598.
Teknik dan Prosedur Seni Menggambar
Koleksi gambar tidak terbatas lokasi asalnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.025',
            'Direktori Seni Menggambar',
            NULL,
            '741.025 Direktori Seni Menggambar',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.025 Direktori Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.93 - 741.99'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.93 - 741.99',
            'Koleksi Gambar dari Lokasi Tertentu',
            NULL,
            '741.93 - 741.99 Koleksi Gambar dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan pada nomor dasar 741.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: koleksi gambar dari London 741.9421."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"741.93 - 741.99 Koleksi Gambar dari Lokasi Tertentu"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 741.9 notasi 3 - 9 dari Tabel 2 .
Contoh: koleksi gambar dari London 741.9421.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.593 - 741.599'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.593 - 741.599',
            'Buku Komik, Novel Grafis, Fotonovela, Kartun, Karikatur, Komik Strip dari Lokasi Tertentu',
            NULL,
            '741.593 - 741.599 Buku Komik, Novel Grafis, Fotonovela, Kartun, Karikatur, Komik Strip dari Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan pada nomor dasar 741.59 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: komik dari Belgia 741.594931, karikatur dari Amerika Serikat 741.5973."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.593 - 741.599 Buku Komik, Novel Grafis, Fotonovela, Kartun, Karikatur, Komik Strip dari Lokasi Tertentu"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 741.59 notasi 3 - 9 dari Tabel 2 .
Contoh: komik dari Belgia 741.594931, karikatur dari Amerika Serikat 741.5973.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743.4',
            'Gambar Bentuk Manusia, Menggambar Bentuk Manusia',
            NULL,
            '743.4 Gambar Bentuk Manusia, Menggambar Bentuk Manusia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Menggambar potret, menggambar telanjang, menggambar anatomi tubuh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743.4 Gambar Bentuk Manusia, Menggambar Bentuk Manusia"}]'::jsonb,
            7,
            'Menggambar potret, menggambar telanjang, menggambar anatomi tubuh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743.5',
            'Gambar Gorden dan Tirai, Menggambar Gorden dan Tirai',
            NULL,
            '743.5 Gambar Gorden dan Tirai, Menggambar Gorden dan Tirai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743.5 Gambar Gorden dan Tirai, Menggambar Gorden dan Tirai"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743.6',
            'Gambar Hewan, Menggambar Hewan',
            NULL,
            '743.6 Gambar Hewan, Menggambar Hewan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743.6 Gambar Hewan, Menggambar Hewan"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743.7',
            'Gambar Tumbuhan, Menggambar Tumbuhan',
            NULL,
            '743.7 Gambar Tumbuhan, Menggambar Tumbuhan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Menggambar bunga dan buah-buahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743.7 Gambar Tumbuhan, Menggambar Tumbuhan"}]'::jsonb,
            7,
            'Menggambar bunga dan buah-buahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '743.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '743.8',
            'Gambar Lanskap, Menggambar Lanskap',
            NULL,
            '743.8 Gambar Lanskap, Menggambar Lanskap',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '743' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Menggambar simbol dan bentuk-bentuk lainnya masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"743.8 Gambar Lanskap, Menggambar Lanskap"}]'::jsonb,
            7,
            'Menggambar simbol dan bentuk-bentuk lainnya masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.1',
            'Seni Dekorasi Barang-barang Antik',
            NULL,
            '745.1 Seni Dekorasi Barang-barang Antik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"exclusion_note","text":"Jangan digunakan untuk barang-barang antik; kelaskan di 749.1."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.1 Seni Dekorasi Barang-barang Antik"}]'::jsonb,
            8,
            'Jangan digunakan untuk barang-barang antik; kelaskan di 749.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.2',
            'Seni dan Desain Industri',
            NULL,
            '745.2 Seni dan Desain Industri',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.2 Seni dan Desain Industri"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.4',
            'Desain Dekorasi Murni dan Terapan',
            NULL,
            '745.4 Desain Dekorasi Murni dan Terapan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Buku sumber desain, desain dan dekorasi murni, desain dan dekorasi terapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.4 Desain Dekorasi Murni dan Terapan"}]'::jsonb,
            8,
            'Buku sumber desain, desain dan dekorasi murni, desain dan dekorasi terapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.5',
            'Kerajinan Tangan, Keterampilan Tangan, Prakarya, Seni Terampil, Seni Kreatif',
            NULL,
            '745.5 Kerajinan Tangan, Keterampilan Tangan, Prakarya, Seni Terampil, Seni Kreatif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Karya kreatif yang dikerjakan dengan tangan dengan bantuan alat dan mesin yang sederhana."},{"type":"note","text":"Karya komprehensif tentang kerajinan tangan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.5 Kerajinan Tangan, Keterampilan Tangan, Prakarya, Seni Terampil, Seni Kreatif"}]'::jsonb,
            8,
            'Karya kreatif yang dikerjakan dengan tangan dengan bantuan alat dan mesin yang sederhana.
Karya komprehensif tentang kerajinan tangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.6',
            'Seni Kaligrafi, Seni Desain Lambang, Seni Iluminasi',
            NULL,
            '745.6 Seni Kaligrafi, Seni Desain Lambang, Seni Iluminasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni kaligrafi saja; kelaskan di 745.61."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni desain lambang saja; kelaskan di 745.66."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni iluminasi saja; kelaskan di 745.67."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.6 Seni Kaligrafi, Seni Desain Lambang, Seni Iluminasi"}]'::jsonb,
            10,
            'Jangan digunakan untuk seni kaligrafi saja; kelaskan di 745.61.
Jangan digunakan untuk seni desain lambang saja; kelaskan di 745.66.
Jangan digunakan untuk seni iluminasi saja; kelaskan di 745.67.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.7',
            'Pewarnaan Dekoratif, Desain Pewarnaan',
            NULL,
            '745.7 Pewarnaan Dekoratif, Desain Pewarnaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.7 Pewarnaan Dekoratif, Desain Pewarnaan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.8',
            'Siklorama, Diorama, Panorama',
            NULL,
            '745.8 Siklorama, Diorama, Panorama',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.8 Siklorama, Diorama, Panorama"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.9',
            'Seni Dekoratif Lainnya',
            NULL,
            '745.9 Seni Dekoratif Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"745.9 Seni Dekoratif Lainnya"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.1',
            'Seni Tenun dan Seni Pintal, Seni Menenun dan Seni Memintal',
            NULL,
            '746.1 Seni Tenun dan Seni Pintal, Seni Menenun dan Seni Memintal',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni anyaman, seni menganyam masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni menjahit dengan tangan; kelaskan di 746.4."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.1 Seni Tenun dan Seni Pintal, Seni Menenun dan Seni Memintal"}]'::jsonb,
            11,
            'Seni anyaman, seni menganyam masuk ke kelas ini.
Jangan digunakan untuk seni menjahit dengan tangan; kelaskan di 746.4.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.3',
            'Seni Membuat Hiasan Dinding',
            NULL,
            '746.3 Seni Membuat Hiasan Dinding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"exclusion_note","text":"Jangan digunakan untuk seni membuat bingkai dan pigura; kelaskan di 749.7."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.3 Seni Membuat Hiasan Dinding"}]'::jsonb,
            11,
            'Jangan digunakan untuk seni membuat bingkai dan pigura; kelaskan di 749.7.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.4',
            'Seni Menjahit dengan Tangan',
            NULL,
            '746.4 Seni Menjahit dengan Tangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.4 Seni Menjahit dengan Tangan"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.5',
            'Seni Sulaman Manik-manik, Seni Menyulam Manik-manik, Meronce',
            NULL,
            '746.5 Seni Sulaman Manik-manik, Seni Menyulam Manik-manik, Meronce',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.5 Seni Sulaman Manik-manik, Seni Menyulam Manik-manik, Meronce"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.6',
            'Seni Cetakan Tekstil dan Seni Celupan',
            NULL,
            '746.6 Seni Cetakan Tekstil dan Seni Celupan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.6 Seni Cetakan Tekstil dan Seni Celupan"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.7',
            'Seni Membuat Permadani',
            NULL,
            '746.7 Seni Membuat Permadani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.7 Seni Membuat Permadani"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.9',
            'Seni Tekstil Lainnya',
            NULL,
            '746.9 Seni Tekstil Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Membuat seprai, membuat tapak meja, membuat handuk, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.9 Seni Tekstil Lainnya"}]'::jsonb,
            12,
            'Membuat seprai, membuat tapak meja, membuat handuk, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.22',
            'Seni Renda, Seni Merenda',
            NULL,
            '746.22 Seni Renda, Seni Merenda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni merajut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.22 Seni Renda, Seni Merenda"}]'::jsonb,
            11,
            'Seni merajut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.1',
            'Dekorasi dengan Batasan Tertentu',
            NULL,
            '747.1 Dekorasi dengan Batasan Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.1 Dekorasi dengan Batasan Tertentu"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.3',
            'Dekorasi Interior Langit-langit dan Dinding',
            NULL,
            '747.3 Dekorasi Interior Langit-langit dan Dinding',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekorasi interior pintu dan jendela masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.3 Dekorasi Interior Langit-langit dan Dinding"}]'::jsonb,
            13,
            'Dekorasi interior pintu dan jendela masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.4',
            'Dekorasi Interior Lantai',
            NULL,
            '747.4 Dekorasi Interior Lantai',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.4 Dekorasi Interior Lantai"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.7',
            'Dekorasi Interior Ruang Khusus Lainnya',
            NULL,
            '747.7 Dekorasi Interior Ruang Khusus Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekorasi interior ruang belajar, dekorasi interior ruang tamu, dekorasi interior ruang makan, dekorasi interior ruang keluarga, dekorasi"},{"type":"note","text":"interior kamar tidur, dekorasi interior kamar mandi, dan lain-lain masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.7 Dekorasi Interior Ruang Khusus Lainnya"}]'::jsonb,
            13,
            'Dekorasi interior ruang belajar, dekorasi interior ruang tamu, dekorasi interior ruang makan, dekorasi interior ruang keluarga, dekorasi
interior kamar tidur, dekorasi interior kamar mandi, dan lain-lain masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.8',
            'Dekorasi Interior Bangunan Khusus',
            NULL,
            '747.8 Dekorasi Interior Bangunan Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan pada nomor dasar 747.8 dengan mengikuti angka 72 dalam 725 - 727."},{"type":"example","text":"Contoh: dekorasi interior rumah sakit 747.85 (bukan 747.87255)."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.8 Dekorasi Interior Bangunan Khusus"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 747.8 dengan mengikuti angka 72 dalam 725 - 727.
Contoh: dekorasi interior rumah sakit 747.85 (bukan 747.87255).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.9',
            'Dekorasi Khusus',
            NULL,
            '747.9 Dekorasi Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.9 Dekorasi Khusus"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.2',
            'Barang-barang dari Kaca, Barang Pecah Belah',
            NULL,
            '748.2 Barang-barang dari Kaca, Barang Pecah Belah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.2 Barang-barang dari Kaca, Barang Pecah Belah"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.5',
            'Kaca Berwarna',
            NULL,
            '748.5 Kaca Berwarna',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.5 Kaca Berwarna"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.6',
            'Metode Seni Kaca',
            NULL,
            '748.6 Metode Seni Kaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Metode mengukir kaca dan metode menggores kaca masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.6 Metode Seni Kaca"}]'::jsonb,
            14,
            'Metode mengukir kaca dan metode menggores kaca masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.8',
            'Seni Kaca Khusus',
            NULL,
            '748.8 Seni Kaca Khusus',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni membuat cermin, seni membuat gelas artistik, seni membuat botol artistik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.8 Seni Kaca Khusus"}]'::jsonb,
            14,
            'Seni membuat cermin, seni membuat gelas artistik, seni membuat botol artistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.092',
            'Ahli Seni Kaca, Pembuat Seni Kaca',
            NULL,
            '748.092 Ahli Seni Kaca, Pembuat Seni Kaca',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.092 Ahli Seni Kaca, Pembuat Seni Kaca"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '749.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '749.1',
            'Barang-barang Antik, Perabotan Antik',
            NULL,
            '749.1 Barang-barang Antik, Perabotan Antik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '749' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"749.1 Barang-barang Antik, Perabotan Antik"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '749.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '749.3',
            'Furnitur Antik Tertentu',
            NULL,
            '749.3 Furnitur Antik Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '749' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tempat tidur antik, rak antik, meja dan kursi antik, lemari antik, dan lain-lain masuk ke kelas ini."},{"type":"note","text":"Begitu juga furnitur untuk dalam dan luar ruangan."},{"type":"exclusion_note","text":"Jangan digunakan untuk furnitur luar ruangan saja; kelaskan di 749.8."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"749.3 Furnitur Antik Tertentu"}]'::jsonb,
            14,
            'Tempat tidur antik, rak antik, meja dan kursi antik, lemari antik, dan lain-lain masuk ke kelas ini.
Begitu juga furnitur untuk dalam dan luar ruangan.
Jangan digunakan untuk furnitur luar ruangan saja; kelaskan di 749.8.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '749.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '749.7',
            'Seni Membuat Bingkai dan Pigura',
            NULL,
            '749.7 Seni Membuat Bingkai dan Pigura',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '749' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":15,"raw_title":"749.7 Seni Membuat Bingkai dan Pigura"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '749.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '749.8',
            'Furnitur Luar Ruangan',
            NULL,
            '749.8 Furnitur Luar Ruangan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '749' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":15,"raw_title":"749.8 Furnitur Luar Ruangan"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.21',
            'Teknik Reproduksi dan Konservasi Seni Menggambar',
            NULL,
            '741.21 Teknik Reproduksi dan Konservasi Seni Menggambar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.21 Teknik Reproduksi dan Konservasi Seni Menggambar"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.22',
            'Menggambar dengan Arang',
            NULL,
            '741.22 Menggambar dengan Arang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.22 Menggambar dengan Arang"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.23'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.23',
            'Menggambar dengan Kapur dan Krayon',
            NULL,
            '741.23 Menggambar dengan Kapur dan Krayon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.23 Menggambar dengan Kapur dan Krayon"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.24',
            'Menggambar dengan Pensil',
            NULL,
            '741.24 Menggambar dengan Pensil',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.24 Menggambar dengan Pensil"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.26',
            'Menggambar dengan Tinta',
            NULL,
            '741.26 Menggambar dengan Tinta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.26 Menggambar dengan Tinta"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.29',
            'Menggambar dengan Airbrush',
            NULL,
            '741.29 Menggambar dengan Airbrush',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Buku Komik, Novel Grafis, Fotonovela, Kartun, Karikatur, Komik Strip"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.29 Menggambar dengan Airbrush"}]'::jsonb,
            4,
            'Buku Komik, Novel Grafis, Fotonovela, Kartun, Karikatur, Komik Strip'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.56',
            'Kartun, Karikatur, Komik Strip',
            NULL,
            '741.56 Kartun, Karikatur, Komik Strip',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.56 Kartun, Karikatur, Komik Strip"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.58',
            'Teknik Menggambar Animasi dan Kartun',
            NULL,
            '741.58 Teknik Menggambar Animasi dan Kartun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.58 Teknik Menggambar Animasi dan Kartun"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.64',
            'Desain Grafis untuk Buku dan Sampul Buku',
            NULL,
            '741.64 Desain Grafis untuk Buku dan Sampul Buku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Teknik menggambar ilustrasi buku masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.64 Desain Grafis untuk Buku dan Sampul Buku"}]'::jsonb,
            5,
            'Teknik menggambar ilustrasi buku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.65',
            'Desain Grafis untuk Majalah dan Surat Kabar',
            NULL,
            '741.65 Desain Grafis untuk Majalah dan Surat Kabar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.65 Desain Grafis untuk Majalah dan Surat Kabar"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.66',
            'Desain Grafis untuk Sampul Album Rekaman',
            NULL,
            '741.66 Desain Grafis untuk Sampul Album Rekaman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.66 Desain Grafis untuk Sampul Album Rekaman"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.67',
            'Desain Grafis untuk Periklanan dan Poster',
            NULL,
            '741.67 Desain Grafis untuk Periklanan dan Poster',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.67 Desain Grafis untuk Periklanan dan Poster"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.69'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.69',
            'Desain Grafis untuk Label dan Sampul Korek Api',
            NULL,
            '741.69 Desain Grafis untuk Label dan Sampul Korek Api',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.69 Desain Grafis untuk Label dan Sampul Korek Api"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.072',
            'Riset Penelitian Seni Menggambar',
            NULL,
            '741.072 Riset Penelitian Seni Menggambar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Eksperimen seni menggambar masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":3,"raw_title":"741.072 Riset Penelitian Seni Menggambar"}]'::jsonb,
            3,
            'Eksperimen seni menggambar masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.235'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.235',
            'Menggambar dengan Pastel',
            NULL,
            '741.235 Menggambar dengan Pastel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.23' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":4,"raw_title":"741.235 Menggambar dengan Pastel"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.682',
            'Desain Grafis untuk Kalender',
            NULL,
            '741.682 Desain Grafis untuk Kalender',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.682 Desain Grafis untuk Kalender"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.683',
            'Desain Grafis untuk Kartu Pos',
            NULL,
            '741.683 Desain Grafis untuk Kartu Pos',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.683 Desain Grafis untuk Kartu Pos"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.684'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.684',
            'Desain Grafis untuk Kartu Ucapan Selamat',
            NULL,
            '741.684 Desain Grafis untuk Kartu Ucapan Selamat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.684 Desain Grafis untuk Kartu Ucapan Selamat"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.685'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.685',
            'Desain Grafis untuk Kartu Nama',
            NULL,
            '741.685 Desain Grafis untuk Kartu Nama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.685 Desain Grafis untuk Kartu Nama"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.921'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.921',
            'Koleksi Gambar Kuno sampai dengan Tahun 499',
            NULL,
            '741.921 Koleksi Gambar Kuno sampai dengan Tahun 499',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.921 Koleksi Gambar Kuno sampai dengan Tahun 499"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.922'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.922',
            'Koleksi Gambar Tahun 500 sampai dengan Tahun 1399',
            NULL,
            '741.922 Koleksi Gambar Tahun 500 sampai dengan Tahun 1399',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Koleksi gambar Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.922 Koleksi Gambar Tahun 500 sampai dengan Tahun 1399"}]'::jsonb,
            6,
            'Koleksi gambar Abad Pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.923'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.923',
            'Koleksi Gambar Tahun 1400 sampai dengan Tahun 1799',
            NULL,
            '741.923 Koleksi Gambar Tahun 1400 sampai dengan Tahun 1799',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Koleksi gambar zaman Renaissance masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.923 Koleksi Gambar Tahun 1400 sampai dengan Tahun 1799"}]'::jsonb,
            6,
            'Koleksi gambar zaman Renaissance masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.5952'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.5952',
            'Komik Jepang, Manga',
            NULL,
            '741.5952 Komik Jepang, Manga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Grafis, fotonovela, kartun, karikatur, komik strip Jepang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.5952 Komik Jepang, Manga"}]'::jsonb,
            5,
            'Grafis, fotonovela, kartun, karikatur, komik strip Jepang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.6092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.6092',
            'Ilustrator',
            NULL,
            '741.6092 Ilustrator',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Ahli ilustrasi, juru gambar masuk ke kelas ini."},{"type":"note","text":"Begitu juga komikus."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.6092 Ilustrator"}]'::jsonb,
            5,
            'Ahli ilustrasi, juru gambar masuk ke kelas ini.
Begitu juga komikus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.9241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.9241',
            'Koleksi Gambar Tahun 1800 sampai dengan Tahun 1899',
            NULL,
            '741.9241 Koleksi Gambar Tahun 1800 sampai dengan Tahun 1899',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.9241 Koleksi Gambar Tahun 1800 sampai dengan Tahun 1899"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.9242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.9242',
            'Koleksi Gambar Tahun 1800 sampai dengan Tahun 1999',
            NULL,
            '741.9242 Koleksi Gambar Tahun 1800 sampai dengan Tahun 1999',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.9242 Koleksi Gambar Tahun 1800 sampai dengan Tahun 1999"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.9243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.9243',
            'Koleksi Gambar Tahun 2000 sampai dengan Tahun 2099',
            NULL,
            '741.9243 Koleksi Gambar Tahun 2000 sampai dengan Tahun 2099',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":6,"raw_title":"741.9243 Koleksi Gambar Tahun 2000 sampai dengan Tahun 2099"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.9598',
            'Koleksi Gambar dari Indonesia',
            NULL,
            '741.9598 Koleksi Gambar dari Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan pada nomor dasar 741.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: koleksi gambar dari kota Denpasar 741.95986221."},{"type":"note","text":"Teknik Menggambar Perspektif, Gambar Perspektif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":7,"raw_title":"741.9598 Koleksi Gambar dari Indonesia"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 741.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: koleksi gambar dari kota Denpasar 741.95986221.
Teknik Menggambar Perspektif, Gambar Perspektif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '741.59598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '741.59598',
            'Komik Indonesia',
            NULL,
            '741.59598 Komik Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '741.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Grafis, fotonovela, kartun, karikatur, komik strip Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 741.59 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: karikatur dari Surabaya 741.595982861."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":5,"raw_title":"741.59598 Komik Indonesia"}]'::jsonb,
            5,
            'Grafis, fotonovela, kartun, karikatur, komik strip Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 741.59 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: karikatur dari Surabaya 741.595982861.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.51'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.51',
            'Kerajinan Tangan dari Kayu',
            NULL,
            '745.51 Kerajinan Tangan dari Kayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan kayu masuk ke kelas ini."},{"type":"note","text":"Begitu juga kerajinan tangan dari rotan, kerajinan tangan dari bambu."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.51 Kerajinan Tangan dari Kayu"}]'::jsonb,
            8,
            'Kerajinan tangan dengan bahan kayu masuk ke kelas ini.
Begitu juga kerajinan tangan dari rotan, kerajinan tangan dari bambu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.53',
            'Kerajinan Tangan dari Kulit dan Bulu',
            NULL,
            '745.53 Kerajinan Tangan dari Kulit dan Bulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan kulit dan bulu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.53 Kerajinan Tangan dari Kulit dan Bulu"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan kulit dan bulu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.54',
            'Kerajinan Tangan dari Kertas',
            NULL,
            '745.54 Kerajinan Tangan dari Kertas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan kertas masuk ke kelas ini."},{"type":"note","text":"Begitu juga kerajinan membungkus kado, kerajinan membungkus hadiah."},{"type":"exclusion_note","text":"Jangan digunakan untuk kerajinan tangan kapal kertas, pesawat kertas; kelaskan di 745.59."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.54 Kerajinan Tangan dari Kertas"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan kertas masuk ke kelas ini.
Begitu juga kerajinan membungkus kado, kerajinan membungkus hadiah.
Jangan digunakan untuk kerajinan tangan kapal kertas, pesawat kertas; kelaskan di 745.59.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.55',
            'Kerajinan Tangan dari Kerang',
            NULL,
            '745.55 Kerajinan Tangan dari Kerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan kerang masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.55 Kerajinan Tangan dari Kerang"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan kerang masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.56',
            'Kerajinan Tangan dari Logam',
            NULL,
            '745.56 Kerajinan Tangan dari Logam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan logam masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.56 Kerajinan Tangan dari Logam"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan logam masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.57',
            'Kerajinan Tangan dari Karet dan Plastik',
            NULL,
            '745.57 Kerajinan Tangan dari Karet dan Plastik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan karet dan plastik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.57 Kerajinan Tangan dari Karet dan Plastik"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan karet dan plastik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.58',
            'Kerajinan Tangan dari Manik-manik',
            NULL,
            '745.58 Kerajinan Tangan dari Manik-manik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan manik-manik masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk seni menyulam manik-manik; kelaskan di 746.5."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.58 Kerajinan Tangan dari Manik-manik"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan manik-manik masuk ke kelas ini.
Jangan digunakan untuk seni menyulam manik-manik; kelaskan di 746.5.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.59'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.59',
            'Kerajinan Tangan dari Bahan Khusus',
            NULL,
            '745.59 Kerajinan Tangan dari Bahan Khusus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kerajinan tangan dengan bahan komposit, kerajinan tangan dari bahan yang berguna, kerajinan tangan dari bahan dekoratif masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Begitu juga kapal kertas, pesawat kertas, kerajinan tangan dalam botol, kerajinan penutup lampu, kerajinan kartu ucapan."},{"type":"note","text":"Seni Kaligrafi, Seni Desain Lambang, Seni Iluminasi"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":9,"raw_title":"745.59 Kerajinan Tangan dari Bahan Khusus"}]'::jsonb,
            9,
            'Kerajinan tangan dengan bahan komposit, kerajinan tangan dari bahan yang berguna, kerajinan tangan dari bahan dekoratif masuk ke
kelas ini.
Begitu juga kapal kertas, pesawat kertas, kerajinan tangan dalam botol, kerajinan penutup lampu, kerajinan kartu ucapan.
Seni Kaligrafi, Seni Desain Lambang, Seni Iluminasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.61'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.61',
            'Seni Kaligrafi, Kerajinan Kaligrafi, Pembuatan Kaligrafi',
            NULL,
            '745.61 Seni Kaligrafi, Kerajinan Kaligrafi, Pembuatan Kaligrafi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni desain huruf, seni huruf artistik masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.61 Seni Kaligrafi, Kerajinan Kaligrafi, Pembuatan Kaligrafi"}]'::jsonb,
            10,
            'Seni desain huruf, seni huruf artistik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.66',
            'Seni Desain Lambang, Seni Desain Logo',
            NULL,
            '745.66 Seni Desain Lambang, Seni Desain Logo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.66 Seni Desain Lambang, Seni Desain Logo"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.67',
            'Seni Iluminasi, Seni Desain Iluminasi',
            NULL,
            '745.67 Seni Iluminasi, Seni Desain Iluminasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.67 Seni Iluminasi, Seni Desain Iluminasi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.92',
            'Seni Merangkai Bunga',
            NULL,
            '745.92 Seni Merangkai Bunga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Ikebana masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"745.92 Seni Merangkai Bunga"}]'::jsonb,
            11,
            'Ikebana masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.514',
            'Pirografi, Firografi',
            NULL,
            '745.514 Pirografi, Firografi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.51' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Pirografi: seni dekorasi dari kayu atau bahan lain dengan cara membuat gambar dari hasil pembakaran."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":8,"raw_title":"745.514 Pirografi, Firografi"}]'::jsonb,
            8,
            'Pirografi: seni dekorasi dari kayu atau bahan lain dengan cara membuat gambar dari hasil pembakaran.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.619'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.619',
            'Gaya Kaligrafi, Jenis Kaligrafi',
            NULL,
            '745.619 Gaya Kaligrafi, Jenis Kaligrafi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.61' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.619 Gaya Kaligrafi, Jenis Kaligrafi"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.924'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.924',
            'Seni Merangkai Buah dan Sayuran',
            NULL,
            '745.924 Seni Merangkai Buah dan Sayuran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.92' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni Tekstil"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"745.924 Seni Merangkai Buah dan Sayuran"}]'::jsonb,
            11,
            'Seni Tekstil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.6197'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.6197',
            'Kaligrafi Latin',
            NULL,
            '745.6197 Kaligrafi Latin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.619' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Kaligrafi Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.6197 Kaligrafi Latin"}]'::jsonb,
            10,
            'Kaligrafi Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.6198'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.6198',
            'Kaligrafi Yunani',
            NULL,
            '745.6198 Kaligrafi Yunani',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.619' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.6198 Kaligrafi Yunani"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '745.6199'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '745.6199',
            'Kaligrafi Lainnya',
            NULL,
            '745.6199 Kaligrafi Lainnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '745.619' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan nomor dasar 745.6199 dengan mengikuti angka 9 notasi 91 - 99 dari Tabel 6 ."},{"type":"example","text":"Contoh: kaligrafi Arab 745.619927 (bukan 745.6199927), kaligrafi Cina 745.619951 (bukan 745.6199951), kaligrafi Jepang 745.619956"},{"type":"note","text":"(bukan 745.6199956)."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":10,"raw_title":"745.6199 Kaligrafi Lainnya"}]'::jsonb,
            10,
            'Tambahkan nomor dasar 745.6199 dengan mengikuti angka 9 notasi 91 - 99 dari Tabel 6 .
Contoh: kaligrafi Arab 745.619927 (bukan 745.6199927), kaligrafi Cina 745.619951 (bukan 745.6199951), kaligrafi Jepang 745.619956
(bukan 745.6199956).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.44',
            'Seni Menyulam, Sulam, Seni Membordir, Bordir',
            NULL,
            '746.44 Seni Menyulam, Sulam, Seni Membordir, Bordir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":11,"raw_title":"746.44 Seni Menyulam, Sulam, Seni Membordir, Bordir"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.72',
            'Permadani Tenun',
            NULL,
            '746.72 Permadani Tenun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.72 Permadani Tenun"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.73',
            'Permadani Rajut',
            NULL,
            '746.73 Permadani Rajut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.73 Permadani Rajut"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.74',
            'Permadani Sulam',
            NULL,
            '746.74 Permadani Sulam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.74 Permadani Sulam"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.75',
            'Permadani Tumpuk',
            NULL,
            '746.75 Permadani Tumpuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.75 Permadani Tumpuk"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.92',
            'Desain Fashion, Desain Kostum',
            NULL,
            '746.92 Desain Fashion, Desain Kostum',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekorasi Interior"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.92 Desain Fashion, Desain Kostum"}]'::jsonb,
            12,
            'Dekorasi Interior'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.662',
            'Batik, Seni Batik, Seni Membatik',
            NULL,
            '746.662 Batik, Seni Batik, Seni Membatik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.662 Batik, Seni Batik, Seni Membatik"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.751'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.751',
            'Permadani Timur',
            NULL,
            '746.751 Permadani Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Permadani Cina, permadani Asia masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.751 Permadani Timur"}]'::jsonb,
            12,
            'Permadani Cina, permadani Asia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '746.759'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '746.759',
            'Permadani Kaukasia',
            NULL,
            '746.759 Permadani Kaukasia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '746.75' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":12,"raw_title":"746.759 Permadani Kaukasia"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.88',
            'Dekorasi Interior Bangunan Perumahan',
            NULL,
            '747.88 Dekorasi Interior Bangunan Perumahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Tambahkan pada nomor dasar 747.88 dengan mengikuti angka 728 dalam 728.1 - 728.9."},{"type":"example","text":"Contoh: dekorasi interior vila 747.888 (bukan 747.887288)."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.88 Dekorasi Interior Bangunan Perumahan"}]'::jsonb,
            13,
            'Tambahkan pada nomor dasar 747.88 dengan mengikuti angka 728 dalam 728.1 - 728.9.
Contoh: dekorasi interior vila 747.888 (bukan 747.887288).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.92',
            'Dekorasi Pencahayaan',
            NULL,
            '747.92 Dekorasi Pencahayaan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.92 Dekorasi Pencahayaan"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.93',
            'Dekorasi untuk Acara Tertentu',
            NULL,
            '747.93 Dekorasi untuk Acara Tertentu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Dekorasi untuk perayaan tertentu, dekorasi untuk pesta, dekorasi untuk pernikahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":13,"raw_title":"747.93 Dekorasi untuk Acara Tertentu"}]'::jsonb,
            13,
            'Dekorasi untuk perayaan tertentu, dekorasi untuk pesta, dekorasi untuk pernikahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.94',
            'Dekorasi dengan Warna',
            NULL,
            '747.94 Dekorasi dengan Warna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"747.94 Dekorasi dengan Warna"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '747.98'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '747.98',
            'Dekorasi dengan Tanaman Hias',
            NULL,
            '747.98 Dekorasi dengan Tanaman Hias',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '747.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Seni Kaca"}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"747.98 Dekorasi dengan Tanaman Hias"}]'::jsonb,
            14,
            'Seni Kaca'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '748.2028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '748.2028',
            'Teknik, Prosedur, Alat-alat dan Perlengkapan Seni Kaca',
            NULL,
            '748.2028 Teknik, Prosedur, Alat-alat dan Perlengkapan Seni Kaca',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '748.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Seni Grafika dan Seni Dekoratif"},{"type":"note","text":"Teknik membuat barang pecah belah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 740-749.pdf","page":14,"raw_title":"748.2028 Teknik, Prosedur, Alat-alat dan Perlengkapan Seni Kaca"}]'::jsonb,
            14,
            'Teknik membuat barang pecah belah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 740–749 (Seni Grafika, Seni Dekoratif & Kerajinan) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
