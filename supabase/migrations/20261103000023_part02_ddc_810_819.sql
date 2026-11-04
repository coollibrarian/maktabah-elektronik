-- ====================================================================
-- Maktabah Elektronik — DDC 810–819 (Kesusastraan Amerika dalam Bahasa Inggris) (Bagian 02 dari 11)
-- Total Entri: 35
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810',
            'Kesusastraan Amerika Berbahasa Inggris',
            NULL,
            '810 Kesusastraan Amerika Berbahasa Inggris',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '800' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810 sastra Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor dasar 810 dapat digunakan untuk sastra Indonesia selain nomor"},{"type":"note","text":"dasar 899.221 dan apabila nomor 810 digunakan untuk sastra Indonesia maka kelaskan sastra Amerika di nomor 820 bersama sastra"},{"type":"note","text":"Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.221 untuk sastra Indonesia dan 810 tetap untuk sastra Amerika berbahasa Inggris."},{"type":"note","text":"Sastra Amerika berbahasa Inggris masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indonesia; kelaskan di 499.221 atau nomor opsional 410 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk kesusastraan Melayu; kelaskan di 899.28 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":1,"raw_title":"810 Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            1,
            'Nomor opsional: 810 sastra Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor dasar 810 dapat digunakan untuk sastra Indonesia selain nomor
dasar 899.221 dan apabila nomor 810 digunakan untuk sastra Indonesia maka kelaskan sastra Amerika di nomor 820 bersama sastra
Inggris.
Lebih direkomendasikan menggunakan 899.221 untuk sastra Indonesia dan 810 tetap untuk sastra Amerika berbahasa Inggris.
Sastra Amerika berbahasa Inggris masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang bahasa dan sastra Indonesia; kelaskan di 499.221 atau nomor opsional 410 .
Jangan digunakan untuk kesusastraan Melayu; kelaskan di 899.28 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.1 - 810.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.1 - 810.9',
            'Subdivisi Standar dari Kesusastraan Amerika Berbahasa Inggris',
            NULL,
            '810.1 - 810.9 Subdivisi Standar dari Kesusastraan Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":1,"raw_title":"810.1 - 810.9 Subdivisi Standar dari Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.3',
            'Kamus Sastra Amerika Berbahasa Inggris, Ensiklopedia Sastra Amerika Berbahasa Inggris, Konkordans Sastra Amerika',
            NULL,
            '810.3 Kamus Sastra Amerika Berbahasa Inggris, Ensiklopedia Sastra Amerika Berbahasa Inggris, Konkordans Sastra Amerika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810.3 kamus sastra Indonesia, ensiklopedia sastra Indonesia, konkordans sastra Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.3 dapat digunakan untuk kamus sastra Indonesia, ensiklopedia"},{"type":"note","text":"sastra Indonesia, konkordans sastra Indonesia selain nomor 899.22103 dan apabila nomor 810.3 digunakan untuk kamus sastra"},{"type":"note","text":"Indonesia, ensiklopedia sastra Indonesia, konkordans sastra Indonesia maka kelaskan kamus sastra Amerika berbahasa Inggris,"},{"type":"note","text":"ensiklopedia sastra Amerika berbahasa Inggris, konkordans sastra Amerika berbahasa Inggris di nomor 820.3 bersama kamus sastra"},{"type":"note","text":"Inggris, ensiklopedia sastra Inggris, konkordans sastra Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.22103 untuk kamus sastra Indonesia, ensiklopedia sastra Indonesia, konkordans sastra"},{"type":"note","text":"Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":1,"raw_title":"810.3 Kamus Sastra Amerika Berbahasa Inggris, Ensiklopedia Sastra Amerika Berbahasa Inggris, Konkordans Sastra Amerika"}]'::jsonb,
            1,
            'Berbahasa Inggris
Nomor opsional: 810.3 kamus sastra Indonesia, ensiklopedia sastra Indonesia, konkordans sastra Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.3 dapat digunakan untuk kamus sastra Indonesia, ensiklopedia
sastra Indonesia, konkordans sastra Indonesia selain nomor 899.22103 dan apabila nomor 810.3 digunakan untuk kamus sastra
Indonesia, ensiklopedia sastra Indonesia, konkordans sastra Indonesia maka kelaskan kamus sastra Amerika berbahasa Inggris,
ensiklopedia sastra Amerika berbahasa Inggris, konkordans sastra Amerika berbahasa Inggris di nomor 820.3 bersama kamus sastra
Inggris, ensiklopedia sastra Inggris, konkordans sastra Inggris.
Lebih direkomendasikan menggunakan 899.22103 untuk kamus sastra Indonesia, ensiklopedia sastra Indonesia, konkordans sastra
Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.5',
            'Terbitan Berseri Sastra Amerika Berbahasa Inggris, Terbitan Berkala Sastra Amerika Berbahasa Inggris',
            NULL,
            '810.5 Terbitan Berseri Sastra Amerika Berbahasa Inggris, Terbitan Berkala Sastra Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810.5 majalah sastra Indonesia, jurnal sastra Indonesia, buletin sastra Indonesia."},{"type":"note","text":"Majalah sastra Amerika berbahasa Inggris, jurnal sastra Amerika berbahasa Inggris, buletin sastra Amerika berbahasa Inggris masuk ke"},{"type":"note","text":"kelas ini."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.5 dapat digunakan untuk majalah sastra Indonesia, jurnal sastra"},{"type":"note","text":"Indonesia, buletin sastra Indonesia selain nomor 899.22105 dan apabila nomor 810.5 digunakan untuk majalah sastra Indonesia, jurnal"},{"type":"note","text":"sastra Indonesia, buletin sastra Indonesia maka kelaskan majalah sastra Amerika berbahasa Inggris, jurnal sastra Amerika berbahasa"},{"type":"note","text":"Inggris, buletin sastra Amerika berbahasa Inggris di nomor 820.5 bersama majalah sastra Inggris, jurnal sastra Inggris, buletin sastra"},{"type":"note","text":"Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.22105 untuk majalah sastra Indonesia, jurnal sastra Indonesia, buletin sastra Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":2,"raw_title":"810.5 Terbitan Berseri Sastra Amerika Berbahasa Inggris, Terbitan Berkala Sastra Amerika Berbahasa Inggris"}]'::jsonb,
            2,
            'Nomor opsional: 810.5 majalah sastra Indonesia, jurnal sastra Indonesia, buletin sastra Indonesia.
Majalah sastra Amerika berbahasa Inggris, jurnal sastra Amerika berbahasa Inggris, buletin sastra Amerika berbahasa Inggris masuk ke
kelas ini.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.5 dapat digunakan untuk majalah sastra Indonesia, jurnal sastra
Indonesia, buletin sastra Indonesia selain nomor 899.22105 dan apabila nomor 810.5 digunakan untuk majalah sastra Indonesia, jurnal
sastra Indonesia, buletin sastra Indonesia maka kelaskan majalah sastra Amerika berbahasa Inggris, jurnal sastra Amerika berbahasa
Inggris, buletin sastra Amerika berbahasa Inggris di nomor 820.5 bersama majalah sastra Inggris, jurnal sastra Inggris, buletin sastra
Inggris.
Lebih direkomendasikan menggunakan 899.22105 untuk majalah sastra Indonesia, jurnal sastra Indonesia, buletin sastra Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.7',
            'Pendidikan Sastra Amerika Berbahasa Inggris, Pelatihan Sastra Amerika Berbahasa Inggris',
            NULL,
            '810.7 Pendidikan Sastra Amerika Berbahasa Inggris, Pelatihan Sastra Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810.7 pendidikan sastra Indonesia, pelatihan sastra Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.7 dapat digunakan untuk pendidikan sastra Indonesia selain"},{"type":"note","text":"nomor 899.22107 dan apabila nomor 810.7 digunakan untuk pendidikan sastra Indonesia maka kelaskan pendidikan sastra Amerika"},{"type":"note","text":"berbahasa Inggris di nomor 820.7 bersama pendidikan sastra Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.22107 untuk pendidikan sastra Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":2,"raw_title":"810.7 Pendidikan Sastra Amerika Berbahasa Inggris, Pelatihan Sastra Amerika Berbahasa Inggris"}]'::jsonb,
            2,
            'Nomor opsional: 810.7 pendidikan sastra Indonesia, pelatihan sastra Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.7 dapat digunakan untuk pendidikan sastra Indonesia selain
nomor 899.22107 dan apabila nomor 810.7 digunakan untuk pendidikan sastra Indonesia maka kelaskan pendidikan sastra Amerika
berbahasa Inggris di nomor 820.7 bersama pendidikan sastra Inggris.
Lebih direkomendasikan menggunakan 899.22107 untuk pendidikan sastra Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.9',
            'Sejarah Sastra Amerika Berbahasa Inggris',
            NULL,
            '810.9 Sejarah Sastra Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810.9 sejarah sastra Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.9 dapat digunakan untuk sejarah sastra Indonesia selain nomor"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"810.9 Sejarah Sastra Amerika Berbahasa Inggris"}]'::jsonb,
            3,
            'Nomor opsional: 810.9 sejarah sastra Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.9 dapat digunakan untuk sejarah sastra Indonesia selain nomor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '811',
            'Puisi Amerika Berbahasa Inggris',
            NULL,
            '811 Puisi Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 811 puisi Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 811 dapat digunakan untuk puisi Indonesia selain nomor 899.2211"},{"type":"note","text":"dan apabila nomor 811 digunakan untuk puisi Indonesia maka kelaskan puisi Amerika di nomor 821 bersama puisi Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2211 untuk puisi Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"811 Puisi Amerika Berbahasa Inggris"}]'::jsonb,
            3,
            'Nomor opsional: 811 puisi Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 811 dapat digunakan untuk puisi Indonesia selain nomor 899.2211
dan apabila nomor 811 digunakan untuk puisi Indonesia maka kelaskan puisi Amerika di nomor 821 bersama puisi Inggris.
Lebih direkomendasikan menggunakan 899.2211 untuk puisi Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '812',
            'Drama Amerika Berbahasa Inggris, Sandiwara Amerika Berbahasa Inggris',
            NULL,
            '812 Drama Amerika Berbahasa Inggris, Sandiwara Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 812 drama Indonesia, sandiwara Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 812 dapat digunakan untuk drama Indonesia selain nomor 899.2212"},{"type":"note","text":"dan apabila nomor 812 digunakan untuk drama Indonesia maka kelaskan drama Amerika di nomor 822 bersama drama Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2212 untuk drama Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"812 Drama Amerika Berbahasa Inggris, Sandiwara Amerika Berbahasa Inggris"}]'::jsonb,
            3,
            'Nomor opsional: 812 drama Indonesia, sandiwara Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 812 dapat digunakan untuk drama Indonesia selain nomor 899.2212
dan apabila nomor 812 digunakan untuk drama Indonesia maka kelaskan drama Amerika di nomor 822 bersama drama Inggris.
Lebih direkomendasikan menggunakan 899.2212 untuk drama Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '813',
            'Fiksi Amerika Berbahasa Inggris, Prosa Amerika Berbahasa Inggris',
            NULL,
            '813 Fiksi Amerika Berbahasa Inggris, Prosa Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 813 fiksi Indonesia, prosa Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 813 dapat digunakan untuk fiksi Indonesia selain nomor 899.2213"},{"type":"note","text":"dan apabila nomor 813 digunakan untuk fiksi Indonesia maka kelaskan fiksi Amerika di nomor 823 bersama fiksi Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2213 untuk fiksi Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"813 Fiksi Amerika Berbahasa Inggris, Prosa Amerika Berbahasa Inggris"}]'::jsonb,
            3,
            'Nomor opsional: 813 fiksi Indonesia, prosa Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 813 dapat digunakan untuk fiksi Indonesia selain nomor 899.2213
dan apabila nomor 813 digunakan untuk fiksi Indonesia maka kelaskan fiksi Amerika di nomor 823 bersama fiksi Inggris.
Lebih direkomendasikan menggunakan 899.2213 untuk fiksi Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '814',
            'Esai Amerika Berbahasa Inggris',
            NULL,
            '814 Esai Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 814 esai Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 814 dapat digunakan untuk esai Indonesia selain nomor 899.2214"},{"type":"note","text":"dan apabila nomor 814 digunakan untuk esai Indonesia maka kelaskan esai Amerika di nomor 824 bersama esai Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2214 untuk esai Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":3,"raw_title":"814 Esai Amerika Berbahasa Inggris"}]'::jsonb,
            3,
            'Nomor opsional: 814 esai Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 814 dapat digunakan untuk esai Indonesia selain nomor 899.2214
dan apabila nomor 814 digunakan untuk esai Indonesia maka kelaskan esai Amerika di nomor 824 bersama esai Inggris.
Lebih direkomendasikan menggunakan 899.2214 untuk esai Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '815',
            'Pidato Amerika Berbahasa Inggris, Wacana Amerika Berbahasa Inggris',
            NULL,
            '815 Pidato Amerika Berbahasa Inggris, Wacana Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 815 pidato Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 815 dapat digunakan untuk pidato Indonesia selain nomor 899.2215"},{"type":"note","text":"dan apabila nomor 815 digunakan untuk pidato Indonesia maka kelaskan pidato Amerika di nomor 825 bersama pidato Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2215 untuk pidato Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"815 Pidato Amerika Berbahasa Inggris, Wacana Amerika Berbahasa Inggris"}]'::jsonb,
            4,
            'Nomor opsional: 815 pidato Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 815 dapat digunakan untuk pidato Indonesia selain nomor 899.2215
dan apabila nomor 815 digunakan untuk pidato Indonesia maka kelaskan pidato Amerika di nomor 825 bersama pidato Inggris.
Lebih direkomendasikan menggunakan 899.2215 untuk pidato Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '816',
            'Surat-surat Amerika Berbahasa Inggris',
            NULL,
            '816 Surat-surat Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 816 surat-surat Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 816 dapat digunakan untuk surat-surat Indonesia selain nomor"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"816 Surat-surat Amerika Berbahasa Inggris"}]'::jsonb,
            4,
            'Nomor opsional: 816 surat-surat Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 816 dapat digunakan untuk surat-surat Indonesia selain nomor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '817',
            'Humor dan Satire Amerika Berbahasa Inggris',
            NULL,
            '817 Humor dan Satire Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 817 humor dan satire Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 817 dapat digunakan untuk humor dan satire Indonesia selain nomor"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"817 Humor dan Satire Amerika Berbahasa Inggris"}]'::jsonb,
            4,
            'Nomor opsional: 817 humor dan satire Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 817 dapat digunakan untuk humor dan satire Indonesia selain nomor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '818',
            'Aneka Ragam Karya Tulis Amerika Berbahasa Inggris',
            NULL,
            '818 Aneka Ragam Karya Tulis Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 818 aneka ragam karya tulis Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 818 dapat digunakan untuk aneka ragam karya tulis Indonesia selain"},{"type":"note","text":"nomor 899.2218 dan apabila nomor 818 digunakan untuk aneka ragam karya tulis Indonesia maka kelaskan aneka ragam karya tulis"},{"type":"note","text":"Amerika di nomor 828 bersama aneka ragam karya tulis Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.2218 untuk aneka ragam karya tulis Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":4,"raw_title":"818 Aneka Ragam Karya Tulis Amerika Berbahasa Inggris"}]'::jsonb,
            4,
            'Nomor opsional: 818 aneka ragam karya tulis Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 818 dapat digunakan untuk aneka ragam karya tulis Indonesia selain
nomor 899.2218 dan apabila nomor 818 digunakan untuk aneka ragam karya tulis Indonesia maka kelaskan aneka ragam karya tulis
Amerika di nomor 828 bersama aneka ragam karya tulis Inggris.
Lebih direkomendasikan menggunakan 899.2218 untuk aneka ragam karya tulis Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819',
            'Kesusastraan Daerah di Amerika Berbahasa Inggris',
            NULL,
            '819 Kesusastraan Daerah di Amerika Berbahasa Inggris',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 819 sastra daerah di Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 819 dapat digunakan untuk sastra daerah di Indonesia selain nomor"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":5,"raw_title":"819 Kesusastraan Daerah di Amerika Berbahasa Inggris"}]'::jsonb,
            5,
            'Nomor opsional: 819 sastra daerah di Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 819 dapat digunakan untuk sastra daerah di Indonesia selain nomor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '810.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '810.72',
            'Riset Penelitian Sastra Amerika Berbahasa Inggris',
            NULL,
            '810.72 Riset Penelitian Sastra Amerika Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '810.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Nomor opsional: 810.72 riset penelitian sastra Indonesia."},{"type":"note","text":"Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.72 dapat digunakan untuk riset penelitian sastra Indonesia selain"},{"type":"note","text":"nomor 899.221072 dan apabila nomor 810.72 digunakan untuk riset penelitian sastra Indonesia maka kelaskan riset penelitian sastra"},{"type":"note","text":"Amerika berbahasa Inggris di nomor 820.72 bersama riset penelitian sastra Inggris."},{"type":"note","text":"Lebih direkomendasikan menggunakan 899.221072 untuk riset penelitian sastra Indonesia."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":2,"raw_title":"810.72 Riset Penelitian Sastra Amerika Berbahasa Inggris"}]'::jsonb,
            2,
            'Nomor opsional: 810.72 riset penelitian sastra Indonesia.
Berdasarkan Jadwal DDC Edisi 23 Volume 3 halaman 794 nomor 810.72 dapat digunakan untuk riset penelitian sastra Indonesia selain
nomor 899.221072 dan apabila nomor 810.72 digunakan untuk riset penelitian sastra Indonesia maka kelaskan riset penelitian sastra
Amerika berbahasa Inggris di nomor 820.72 bersama riset penelitian sastra Inggris.
Lebih direkomendasikan menggunakan 899.221072 untuk riset penelitian sastra Indonesia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.1',
            'Kesusastraan Kanada Berbahasa Inggris',
            NULL,
            '819.1 Kesusastraan Kanada Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.1 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kanada 819.11 , drama Kanada 819.12 , fiksi Kanada 819.13 , esai Kanada 819.14 , pidato Kanada 819.15 , surat-surat"},{"type":"note","text":"Kanada 819.16 , humor dan satire Kanada 819.17 , aneka ragam karya tulis Kanada 819.18 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":5,"raw_title":"819.1 Kesusastraan Kanada Berbahasa Inggris"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 819.1 notasi dari Tabel 3 .
Contoh: puisi Kanada 819.11 , drama Kanada 819.12 , fiksi Kanada 819.13 , esai Kanada 819.14 , pidato Kanada 819.15 , surat-surat
Kanada 819.16 , humor dan satire Kanada 819.17 , aneka ragam karya tulis Kanada 819.18 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.3',
            'Kesusastraan Amerika Serikat Berbahasa Inggris',
            NULL,
            '819.3 Kesusastraan Amerika Serikat Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.3 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Amerika Serikat 819.31 , drama Amerika Serikat 819.32 , fiksi Amerika Serikat 819.33 , esai Amerika Serikat 819.34 , pidato"},{"type":"note","text":"Amerika Serikat 819.35 , surat-surat Amerika Serikat 819.36 , humor dan satire Amerika Serikat 819.37 , aneka ragam karya tulis Amerika"},{"type":"note","text":"Serikat 819.38 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":5,"raw_title":"819.3 Kesusastraan Amerika Serikat Berbahasa Inggris"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 819.3 notasi dari Tabel 3 .
Contoh: puisi Amerika Serikat 819.31 , drama Amerika Serikat 819.32 , fiksi Amerika Serikat 819.33 , esai Amerika Serikat 819.34 , pidato
Amerika Serikat 819.35 , surat-surat Amerika Serikat 819.36 , humor dan satire Amerika Serikat 819.37 , aneka ragam karya tulis Amerika
Serikat 819.38 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.5',
            'Kesusastraan Meksiko Berbahasa Inggris',
            NULL,
            '819.5 Kesusastraan Meksiko Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.5 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Meksiko 819.51 , drama Meksiko 819.52 , fiksi Meksiko 819.53 , esai Meksiko 819.54 , pidato Meksiko 819.55 , surat-surat"},{"type":"note","text":"Meksiko 819.56 , humor dan satire Meksiko 819.57 , aneka ragam karya tulis Meksiko 819.58 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":5,"raw_title":"819.5 Kesusastraan Meksiko Berbahasa Inggris"}]'::jsonb,
            5,
            'Tambahkan pada nomor dasar 819.5 notasi dari Tabel 3 .
Contoh: puisi Meksiko 819.51 , drama Meksiko 819.52 , fiksi Meksiko 819.53 , esai Meksiko 819.54 , pidato Meksiko 819.55 , surat-surat
Meksiko 819.56 , humor dan satire Meksiko 819.57 , aneka ragam karya tulis Meksiko 819.58 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.7',
            'Kesusastraan Amerika Tengah Berbahasa Inggris, Kesusastraan Amerika Latin Berbahasa Inggris',
            NULL,
            '819.7 Kesusastraan Amerika Tengah Berbahasa Inggris, Kesusastraan Amerika Latin Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.7 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Amerika Tengah 819.71 , drama Amerika Tengah 819.72 , fiksi Amerika Tengah 819.73 , esai Amerika Tengah 819.74 , pidato"},{"type":"note","text":"Amerika Tengah 819.75 , surat-surat Amerika Tengah 819.76 , humor dan satire Amerika Tengah 819.77 , aneka ragam karya tulis"},{"type":"note","text":"Amerika Tengah 819.78 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.7 Kesusastraan Amerika Tengah Berbahasa Inggris, Kesusastraan Amerika Latin Berbahasa Inggris"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 819.7 notasi dari Tabel 3 .
Contoh: puisi Amerika Tengah 819.71 , drama Amerika Tengah 819.72 , fiksi Amerika Tengah 819.73 , esai Amerika Tengah 819.74 , pidato
Amerika Tengah 819.75 , surat-surat Amerika Tengah 819.76 , humor dan satire Amerika Tengah 819.77 , aneka ragam karya tulis
Amerika Tengah 819.78 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.9',
            'Kesusastraan Amerika Selatan Berbahasa Inggris',
            NULL,
            '819.9 Kesusastraan Amerika Selatan Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.9 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Amerika Selatan 819.91 , drama Amerika Selatan 819.92 , fiksi Amerika Selatan 819.93 , esai Amerika Selatan 819.94 ,"},{"type":"note","text":"pidato Amerika Selatan 819.95 , surat-surat Amerika Selatan 819.96 , humor dan satire Amerika Selatan 819.97 , aneka ragam karya tulis"},{"type":"note","text":"Amerika Selatan 819.98 ."},{"type":"note","text":"*Keterangan: Lihat juga sastra Indonesia dengan nomor dasar 899.221 . Lebih direkomendasikan menggunakan sastra Indonesia"},{"type":"note","text":"dengan nomor dasar 899.221 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":8,"raw_title":"819.9 Kesusastraan Amerika Selatan Berbahasa Inggris"}]'::jsonb,
            8,
            'Tambahkan pada nomor dasar 819.9 notasi dari Tabel 3 .
Contoh: puisi Amerika Selatan 819.91 , drama Amerika Selatan 819.92 , fiksi Amerika Selatan 819.93 , esai Amerika Selatan 819.94 ,
pidato Amerika Selatan 819.95 , surat-surat Amerika Selatan 819.96 , humor dan satire Amerika Selatan 819.97 , aneka ragam karya tulis
Amerika Selatan 819.98 .
*Keterangan: Lihat juga sastra Indonesia dengan nomor dasar 899.221 . Lebih direkomendasikan menggunakan sastra Indonesia
dengan nomor dasar 899.221 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.81',
            'Kesusastraan Kuba Berbahasa Inggris',
            NULL,
            '819.81 Kesusastraan Kuba Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.81 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Kuba 819.811 , drama Kuba 819.812 , fiksi Kuba 819.813 , esai Kuba 819.814 , pidato Kuba 819.815 , surat-surat Kuba"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.81 Kesusastraan Kuba Berbahasa Inggris"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 819.81 notasi dari Tabel 3 .
Contoh: puisi Kuba 819.811 , drama Kuba 819.812 , fiksi Kuba 819.813 , esai Kuba 819.814 , pidato Kuba 819.815 , surat-surat Kuba'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.82',
            'Kesusastraan Jamaika Berbahasa Inggris',
            NULL,
            '819.82 Kesusastraan Jamaika Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.82 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: 819.821 puisi Jamaika, 819.822 drama Jamaika, 819.823 fiksi Jamaika, 819.824 esai Jamaika, 819.825 pidato Jamaika,"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.82 Kesusastraan Jamaika Berbahasa Inggris"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 819.82 notasi dari Tabel 3 .
Contoh: 819.821 puisi Jamaika, 819.822 drama Jamaika, 819.823 fiksi Jamaika, 819.824 esai Jamaika, 819.825 pidato Jamaika,'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.83',
            'Kesusastraan Republik Dominika Berbahasa Inggris',
            NULL,
            '819.83 Kesusastraan Republik Dominika Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.83 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Republik Dominika 819.831 , drama Republik Dominika 819.832 , fiksi Republik Dominika 819.833 , esai Republik Dominika"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.83 Kesusastraan Republik Dominika Berbahasa Inggris"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 819.83 notasi dari Tabel 3 .
Contoh: puisi Republik Dominika 819.831 , drama Republik Dominika 819.832 , fiksi Republik Dominika 819.833 , esai Republik Dominika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.84',
            'Kesusastraan Haiti Berbahasa Inggris',
            NULL,
            '819.84 Kesusastraan Haiti Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.84 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Haiti 819.841 , drama Haiti 819.842 , fiksi Haiti 819.843 , esai Haiti 819.844 , pidato Haiti 819.845 , surat-surat Haiti 819.846 ,"},{"type":"note","text":"humor dan satire Haiti 819.847 , aneka ragam karya tulis Haiti 819.848 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.84 Kesusastraan Haiti Berbahasa Inggris"}]'::jsonb,
            6,
            'Tambahkan pada nomor dasar 819.84 notasi dari Tabel 3 .
Contoh: puisi Haiti 819.841 , drama Haiti 819.842 , fiksi Haiti 819.843 , esai Haiti 819.844 , pidato Haiti 819.845 , surat-surat Haiti 819.846 ,
humor dan satire Haiti 819.847 , aneka ragam karya tulis Haiti 819.848 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.85'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.85',
            'Kesusastraan Puerto Riko Berbahasa Inggris',
            NULL,
            '819.85 Kesusastraan Puerto Riko Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.85 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Puerto Riko 819.851 , drama Puerto Riko 819.852 , fiksi Puerto Riko 819.853 , esai Puerto Riko 819.854 , pidato Puerto Riko"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.85 Kesusastraan Puerto Riko Berbahasa Inggris"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 819.85 notasi dari Tabel 3 .
Contoh: puisi Puerto Riko 819.851 , drama Puerto Riko 819.852 , fiksi Puerto Riko 819.853 , esai Puerto Riko 819.854 , pidato Puerto Riko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.86',
            'Kesusastraan Kepulauan Bahama Berbahasa Inggris',
            NULL,
            '819.86 Kesusastraan Kepulauan Bahama Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.86 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bahama 819.861 , drama Bahama 819.862 , fiksi Bahama 819.863 , esai Bahama 819.864 , pidato Bahama 819.865 , surat-"},{"type":"note","text":"surat Bahama 819.866 , humor dan satire Bahama 819.867 , aneka ragam karya tulis Bahama 819.868 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.86 Kesusastraan Kepulauan Bahama Berbahasa Inggris"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 819.86 notasi dari Tabel 3 .
Contoh: puisi Bahama 819.861 , drama Bahama 819.862 , fiksi Bahama 819.863 , esai Bahama 819.864 , pidato Bahama 819.865 , surat-
surat Bahama 819.866 , humor dan satire Bahama 819.867 , aneka ragam karya tulis Bahama 819.868 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.87',
            'Kesusastraan Kepulauan Leeward Berbahasa Inggris',
            NULL,
            '819.87 Kesusastraan Kepulauan Leeward Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.87 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Leeward 819.871 , drama Leeward 819.872 , fiksi Leeward 819.873 , esai Leeward 819.874 , pidato Leeward 819.875 ,"},{"type":"note","text":"surat-surat Leeward 819.876 , humor dan satire Leeward 819.877 , aneka ragam karya tulis Leeward 819.878 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.87 Kesusastraan Kepulauan Leeward Berbahasa Inggris"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 819.87 notasi dari Tabel 3 .
Contoh: puisi Leeward 819.871 , drama Leeward 819.872 , fiksi Leeward 819.873 , esai Leeward 819.874 , pidato Leeward 819.875 ,
surat-surat Leeward 819.876 , humor dan satire Leeward 819.877 , aneka ragam karya tulis Leeward 819.878 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.88',
            'Kesusastraan Kepulauan Windward dan Sekitarnya Berbahasa Inggris',
            NULL,
            '819.88 Kesusastraan Kepulauan Windward dan Sekitarnya Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.88 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Windward 819.881 , drama Windward 819.882 , fiksi Windward 819.883 , esai Windward 819.884 , pidato Windward"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.88 Kesusastraan Kepulauan Windward dan Sekitarnya Berbahasa Inggris"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 819.88 notasi dari Tabel 3 .
Contoh: puisi Windward 819.881 , drama Windward 819.882 , fiksi Windward 819.883 , esai Windward 819.884 , pidato Windward'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.89'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.89',
            'Kesusastraan Bermuda Berbahasa Inggris',
            NULL,
            '819.89 Kesusastraan Bermuda Berbahasa Inggris',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"Tambahkan pada nomor dasar 819.89 notasi dari Tabel 3 ."},{"type":"example","text":"Contoh: puisi Bermuda 819.891 , drama Bermuda 819.892 , fiksi Bermuda 819.893 , esai Bermuda 819.894 , pidato Bermuda 819.895 ,"},{"type":"note","text":"surat-surat Bermuda 819.896 , humor dan satire Bermuda 819.897 , aneka ragam karya tulis Bermuda 819.898 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.89 Kesusastraan Bermuda Berbahasa Inggris"}]'::jsonb,
            7,
            'Tambahkan pada nomor dasar 819.89 notasi dari Tabel 3 .
Contoh: puisi Bermuda 819.891 , drama Bermuda 819.892 , fiksi Bermuda 819.893 , esai Bermuda 819.894 , pidato Bermuda 819.895 ,
surat-surat Bermuda 819.896 , humor dan satire Bermuda 819.897 , aneka ragam karya tulis Bermuda 819.898 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.816',
            ', humor dan satire Kuba 819.817 , aneka ragam karya tulis Kuba 819.818 .',
            NULL,
            '819.816 , humor dan satire Kuba 819.817 , aneka ragam karya tulis Kuba 819.818 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.816 , humor dan satire Kuba 819.817 , aneka ragam karya tulis Kuba 819.818 ."}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.826',
            'surat-surat Jamaika, 819.827 humor dan satire Jamaika, 819.828 aneka ragam karya tulis Jamaika berbahasa Inggris.',
            NULL,
            '819.826 surat-surat Jamaika, 819.827 humor dan satire Jamaika, 819.828 aneka ragam karya tulis Jamaika berbahasa Inggris.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.826 surat-surat Jamaika, 819.827 humor dan satire Jamaika, 819.828 aneka ragam karya tulis Jamaika berbahasa Inggris."}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.834',
            ', pidato Republik Dominika 819.835 , surat-surat Republik Dominika 819.836 , humor dan satire Republik Dominika 819.837 ,',
            NULL,
            '819.834 , pidato Republik Dominika 819.835 , surat-surat Republik Dominika 819.836 , humor dan satire Republik Dominika 819.837 ,',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"},{"type":"note","text":"aneka ragam karya tulis Republik Dominika 819.838 ."}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":6,"raw_title":"819.834 , pidato Republik Dominika 819.835 , surat-surat Republik Dominika 819.836 , humor dan satire Republik Dominika 819.837 ,"}]'::jsonb,
            6,
            'aneka ragam karya tulis Republik Dominika 819.838 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.855'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.855',
            ', surat-surat Puerto Riko 819.856 , humor dan satire Puerto Riko 819.857 , aneka ragam karya tulis Puerto Riko 819.858 .',
            NULL,
            '819.855 , surat-surat Puerto Riko 819.856 , humor dan satire Puerto Riko 819.857 , aneka ragam karya tulis Puerto Riko 819.858 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.855 , surat-surat Puerto Riko 819.856 , humor dan satire Puerto Riko 819.857 , aneka ragam karya tulis Puerto Riko 819.858 ."}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '819.885'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '819.885',
            ', surat-surat Windward 819.886 , humor dan satire Windward 819.887 , aneka ragam karya tulis Windward 819.888 .',
            NULL,
            '819.885 , surat-surat Windward 819.886 , humor dan satire Windward 819.887 , aneka ragam karya tulis Windward 819.888 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '819.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kesusastraan Amerika Berbahasa Inggris"}]'::jsonb,
            '[{"file":"Kelas 810-819.pdf","page":7,"raw_title":"819.885 , surat-surat Windward 819.886 , humor dan satire Windward 819.887 , aneka ragam karya tulis Windward 819.888 ."}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 810–819 (Kesusastraan Amerika dalam Bahasa Inggris) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
