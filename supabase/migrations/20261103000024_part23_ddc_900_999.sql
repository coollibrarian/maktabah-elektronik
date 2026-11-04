-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [959.815 … 959.8422] (Bagian 23 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.815',
            'Jambi, Sejarah Jambi',
            NULL,
            '959.815 Jambi, Sejarah Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jambi periode sekarang 959.815042 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.815 Jambi, Sejarah Jambi"}]'::jsonb,
            26,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Jambi periode sekarang 959.815042 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.816',
            'Sumatera Selatan dan Kepulauan Bangka Belitung, Sejarah Sumatera Selatan dan Kepulauan Bangka Belitung',
            NULL,
            '959.816 Sumatera Selatan dan Kepulauan Bangka Belitung, Sejarah Sumatera Selatan dan Kepulauan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Keterangan: dalam DDC 23 notasi -59816 hanya digunakan untuk Sumatera Selatan sedangkan Kepulauan Bangka Belitung"},{"type":"note","text":"mendapatkan notasi -598196 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.816 Sumatera Selatan dan Kepulauan Bangka Belitung, Sejarah Sumatera Selatan dan Kepulauan Bangka Belitung"}]'::jsonb,
            29,
            'Keterangan: dalam DDC 23 notasi -59816 hanya digunakan untuk Sumatera Selatan sedangkan Kepulauan Bangka Belitung
mendapatkan notasi -598196 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.817',
            'Bengkulu, Sejarah Bengkulu',
            NULL,
            '959.817 Bengkulu, Sejarah Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Bengkulu era 1980-an 959.817037 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":34,"raw_title":"959.817 Bengkulu, Sejarah Bengkulu"}]'::jsonb,
            34,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Bengkulu era 1980-an 959.817037 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.818',
            'Lampung, Sejarah Lampung',
            NULL,
            '959.818 Lampung, Sejarah Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.81' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Lampung zaman sekarang 959.818042 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":37,"raw_title":"959.818 Lampung, Sejarah Lampung"}]'::jsonb,
            37,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Lampung zaman sekarang 959.818042 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.822',
            'Jakarta. Sejarah Jakarta Sejarah Daerah Khusus Ibu Kota Jakarta, sejarah kawasan Jabodetabek (Jakarta, Bogor, Depok,',
            NULL,
            '959.822 Jakarta. Sejarah Jakarta Sejarah Daerah Khusus Ibu Kota Jakarta, sejarah kawasan Jabodetabek (Jakarta, Bogor, Depok,',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tangerang, Bekasi) masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Batavia 959.82202 , sejarah Jakarta periode awal kemerdekaan 959.82203 , Tragedi Trisakti 959.82204 , sejarah"},{"type":"note","text":"Peristiwa Malari/Malapetaka 11 Januari 959.822037 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kabupaten Bogor; kelaskan di 959.82411 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Bogor; kelaskan di 959.82412 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Depok; kelaskan di 959.82413 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kabupaten Tangerang; kelaskan di 959.82321 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Tangerang; kelaskan di 959.82322 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kabupaten Bekasi; kelaskan di 959.82421 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Bekasi; kelaskan di 959.82422 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":40,"raw_title":"959.822 Jakarta. Sejarah Jakarta Sejarah Daerah Khusus Ibu Kota Jakarta, sejarah kawasan Jabodetabek (Jakarta, Bogor, Depok,"}]'::jsonb,
            40,
            'Tangerang, Bekasi) masuk ke kelas ini.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Batavia 959.82202 , sejarah Jakarta periode awal kemerdekaan 959.82203 , Tragedi Trisakti 959.82204 , sejarah
Peristiwa Malari/Malapetaka 11 Januari 959.822037 .
Jangan digunakan untuk sejarah Kabupaten Bogor; kelaskan di 959.82411 .
Jangan digunakan untuk sejarah Kota Bogor; kelaskan di 959.82412 .
Jangan digunakan untuk sejarah Kota Depok; kelaskan di 959.82413 .
Jangan digunakan untuk sejarah Kabupaten Tangerang; kelaskan di 959.82321 .
Jangan digunakan untuk sejarah Kota Tangerang; kelaskan di 959.82322 .
Jangan digunakan untuk sejarah Kabupaten Bekasi; kelaskan di 959.82421 .
Jangan digunakan untuk sejarah Kota Bekasi; kelaskan di 959.82422 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.823',
            'Banten, Sejarah Banten',
            NULL,
            '959.823 Banten, Sejarah Banten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Banten periode Deandels 959.8230222 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.823 Banten, Sejarah Banten"}]'::jsonb,
            42,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Banten periode Deandels 959.8230222 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.824',
            'Jawa Barat, Sejarah Jawa Barat',
            NULL,
            '959.824 Jawa Barat, Sejarah Jawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jawa Barat periode Raffles 959.8240223."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.824 Jawa Barat, Sejarah Jawa Barat"}]'::jsonb,
            44,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Jawa Barat periode Raffles 959.8240223.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.826',
            'Jawa Tengah, Sejarah Jawa Tengah',
            NULL,
            '959.826 Jawa Tengah, Sejarah Jawa Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jawa Tengah zaman kemerdekaan 912.5982603."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":50,"raw_title":"959.826 Jawa Tengah, Sejarah Jawa Tengah"}]'::jsonb,
            50,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Jawa Tengah zaman kemerdekaan 912.5982603.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.827',
            'Yogyakarta, Sejarah Yogyakarta',
            NULL,
            '959.827 Yogyakarta, Sejarah Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Sejarah Daerah Istimewa Yogyakarta masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Yogyakarta zaman Mataram Hindu 959.827012, sejarah Yogyakarta zaman Mataram Islam 959.827015."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Yogyakarta; kelaskan di 959.8275."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":58,"raw_title":"959.827 Yogyakarta, Sejarah Yogyakarta"}]'::jsonb,
            58,
            'Sejarah Daerah Istimewa Yogyakarta masuk ke kelas ini.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Yogyakarta zaman Mataram Hindu 959.827012, sejarah Yogyakarta zaman Mataram Islam 959.827015.
Jangan digunakan untuk sejarah Kota Yogyakarta; kelaskan di 959.8275.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.828',
            'Jawa Timur, Sejarah Jawa Timur',
            NULL,
            '959.828 Jawa Timur, Sejarah Jawa Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.82' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Jawa Timur zaman Majapahit 959.828012."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":59,"raw_title":"959.828 Jawa Timur, Sejarah Jawa Timur"}]'::jsonb,
            59,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Jawa Timur zaman Majapahit 959.828012.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.832',
            'Kalimantan Barat, Sejarah Kalimantan Barat',
            NULL,
            '959.832 Kalimantan Barat, Sejarah Kalimantan Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan Barat zaman sekarang 959.832042."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.832 Kalimantan Barat, Sejarah Kalimantan Barat"}]'::jsonb,
            68,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan Barat zaman sekarang 959.832042.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.834',
            'Kalimantan Tengah, Sejarah Kalimantan Tengah',
            NULL,
            '959.834 Kalimantan Tengah, Sejarah Kalimantan Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan Tengah zaman sekarang 959.834042."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.834 Kalimantan Tengah, Sejarah Kalimantan Tengah"}]'::jsonb,
            71,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan Tengah zaman sekarang 959.834042.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.836',
            'Kalimantan Selatan, Sejarah Kalimantan Selatan',
            NULL,
            '959.836 Kalimantan Selatan, Sejarah Kalimantan Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan Selatan era Orde Baru 959.836037."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.836 Kalimantan Selatan, Sejarah Kalimantan Selatan"}]'::jsonb,
            74,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan Selatan era Orde Baru 959.836037.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.838'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.838',
            'Sejarah Kalimantan Timur',
            NULL,
            '959.838 Sejarah Kalimantan Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan Timur pra kemerdekaan 959.83802."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.838 Sejarah Kalimantan Timur"}]'::jsonb,
            78,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan Timur pra kemerdekaan 959.83802.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.839',
            'Sejarah Kalimantan Utara',
            NULL,
            '959.839 Sejarah Kalimantan Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.83' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kalimantan Utara zaman Reformasi 959.83904."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":80,"raw_title":"959.839 Sejarah Kalimantan Utara"}]'::jsonb,
            80,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kalimantan Utara zaman Reformasi 959.83904.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.842',
            'Sejarah Sulawesi Utara',
            NULL,
            '959.842 Sejarah Sulawesi Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi Utara era Orde Baru 959.842037."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.842 Sejarah Sulawesi Utara"}]'::jsonb,
            81,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi Utara era Orde Baru 959.842037.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.843',
            'Sejarah Gorontalo',
            NULL,
            '959.843 Sejarah Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Gorontalo era sekarang 959.843042."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":85,"raw_title":"959.843 Sejarah Gorontalo"}]'::jsonb,
            85,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Gorontalo era sekarang 959.843042.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.844',
            'Sejarah Sulawesi Tengah',
            NULL,
            '959.844 Sejarah Sulawesi Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi Tengah masa perang kemerdekaan 959.8444203."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":86,"raw_title":"959.844 Sejarah Sulawesi Tengah"}]'::jsonb,
            86,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi Tengah masa perang kemerdekaan 959.8444203.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.846'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.846',
            'Sejarah Sulawesi Barat',
            NULL,
            '959.846 Sejarah Sulawesi Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi Barat zaman penjajahan Belanda 959.846022."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":89,"raw_title":"959.846 Sejarah Sulawesi Barat"}]'::jsonb,
            89,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi Barat zaman penjajahan Belanda 959.846022.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.847'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.847',
            'Sejarah Sulawesi Selatan',
            NULL,
            '959.847 Sejarah Sulawesi Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi Selatan zaman prasejarah 959.84701."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":91,"raw_title":"959.847 Sejarah Sulawesi Selatan"}]'::jsonb,
            91,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi Selatan zaman prasejarah 959.84701.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.848'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.848',
            'Sejarah Sulawesi Tenggara',
            NULL,
            '959.848 Sejarah Sulawesi Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.84' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sulawesi Tenggara era sekarang 959.848042."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":96,"raw_title":"959.848 Sejarah Sulawesi Tenggara"}]'::jsonb,
            96,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sulawesi Tenggara era sekarang 959.848042.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.852',
            'Sejarah Maluku',
            NULL,
            '959.852 Sejarah Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Perang Pattimura 959.852023, sejarah pemberontakan Republik Maluku Selatan/RMS 959.852035."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":100,"raw_title":"959.852 Sejarah Maluku"}]'::jsonb,
            100,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Perang Pattimura 959.852023, sejarah pemberontakan Republik Maluku Selatan/RMS 959.852035.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.854',
            'Sejarah Maluku Utara',
            NULL,
            '959.854 Sejarah Maluku Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.85' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Maluku Utara zaman kerajaan Islam 959.854015."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":102,"raw_title":"959.854 Sejarah Maluku Utara"}]'::jsonb,
            102,
            'Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Maluku Utara zaman kerajaan Islam 959.854015.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.862',
            'Sejarah Bali',
            NULL,
            '959.862 Sejarah Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: Perang Puputan Margarana 959.86203."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":105,"raw_title":"959.862 Sejarah Bali"}]'::jsonb,
            105,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: Perang Puputan Margarana 959.86203.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.865',
            'Sejarah Nusa Tenggara Barat',
            NULL,
            '959.865 Sejarah Nusa Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Nusa Tenggara Barat zaman kerajaan Islam 959.865015."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":107,"raw_title":"959.865 Sejarah Nusa Tenggara Barat"}]'::jsonb,
            107,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Nusa Tenggara Barat zaman kerajaan Islam 959.865015.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.868'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.868',
            'Sejarah Nusa Tenggara Timur',
            NULL,
            '959.868 Sejarah Nusa Tenggara Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.86' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Nusa Tenggara Timur periode penjajahan Portugis 959.86802."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":110,"raw_title":"959.868 Sejarah Nusa Tenggara Timur"}]'::jsonb,
            110,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Nusa Tenggara Timur periode penjajahan Portugis 959.86802.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.881',
            'Sejarah Provinsi Papua',
            NULL,
            '959.881 Sejarah Provinsi Papua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Papua era kolonial Belanda 959.881022."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":115,"raw_title":"959.881 Sejarah Provinsi Papua"}]'::jsonb,
            115,
            'Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Papua era kolonial Belanda 959.881022.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.883'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.883',
            'Sejarah Papua Barat',
            NULL,
            '959.883 Sejarah Papua Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.88' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512. sejarah kawasan Kepala Burung masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Papua Barat zaman sekarang 959.883042."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":121,"raw_title":"959.883 Sejarah Papua Barat"}]'::jsonb,
            121,
            'Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512. sejarah kawasan Kepala Burung masuk ke kelas ini.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Papua Barat zaman sekarang 959.883042.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.901'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.901',
            'Sejarah Awal Filipina sampai Tahun 1564',
            NULL,
            '959.901 Sejarah Awal Filipina sampai Tahun 1564',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.901 Sejarah Awal Filipina sampai Tahun 1564"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.902'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.902',
            'Sejarah Filipina Periode Penjajahan Spanyol Tahun 1564 - 1898',
            NULL,
            '959.902 Sejarah Filipina Periode Penjajahan Spanyol Tahun 1564 - 1898',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.902 Sejarah Filipina Periode Penjajahan Spanyol Tahun 1564 - 1898"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.903'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.903',
            'Sejarah Filipina Periode Penjajahan Amerika Serikat Tahun 1898 - 1946',
            NULL,
            '959.903 Sejarah Filipina Periode Penjajahan Amerika Serikat Tahun 1898 - 1946',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Filipina abad 20 masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.903 Sejarah Filipina Periode Penjajahan Amerika Serikat Tahun 1898 - 1946"}]'::jsonb,
            28,
            'sejarah Filipina abad 20 masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.904'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.904',
            'Periode Republik Filipina mulai Tahun 1946',
            NULL,
            '959.904 Periode Republik Filipina mulai Tahun 1946',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":28,"raw_title":"959.904 Periode Republik Filipina mulai Tahun 1946"}]'::jsonb,
            28,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.905'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.905',
            'Periode Republik Filipina mulai Tahun 2001',
            NULL,
            '959.905 Periode Republik Filipina mulai Tahun 2001',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Filipina periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":29,"raw_title":"959.905 Periode Republik Filipina mulai Tahun 2001"}]'::jsonb,
            29,
            'sejarah Filipina periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.4042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.4042',
            'Periode Republik Rakyat Demokratik Laos mulai Tahun 1975',
            NULL,
            '959.4042 Periode Republik Rakyat Demokratik Laos mulai Tahun 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.404' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Laos periode sekarang masuk ke kelas ini"},{"type":"note","text":"Malaysia, Brunei, Singapura"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":24,"raw_title":"959.4042 Periode Republik Rakyat Demokratik Laos mulai Tahun 1975"}]'::jsonb,
            24,
            'sejarah Laos periode sekarang masuk ke kelas ini
Malaysia, Brunei, Singapura'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5503'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5503',
            'Sejarah Awal Brunei sampai Tahun 1888',
            NULL,
            '959.5503 Sejarah Awal Brunei sampai Tahun 1888',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5503 Sejarah Awal Brunei sampai Tahun 1888"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5504'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5504',
            'Sejarah Brunei Periode Protektorat Inggris Tahun 1888 - 1983',
            NULL,
            '959.5504 Sejarah Brunei Periode Protektorat Inggris Tahun 1888 - 1983',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5504 Sejarah Brunei Periode Protektorat Inggris Tahun 1888 - 1983"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5505'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5505',
            'Sejarah Brunei mulai Tahun 1984',
            NULL,
            '959.5505 Sejarah Brunei mulai Tahun 1984',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.55' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Brunei periode sekarang masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5505 Sejarah Brunei mulai Tahun 1984"}]'::jsonb,
            25,
            'sejarah Brunei periode sekarang masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5703'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5703',
            'Sejarah Awal Singapura sampai Tahun 1946',
            NULL,
            '959.5703 Sejarah Awal Singapura sampai Tahun 1946',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5703 Sejarah Awal Singapura sampai Tahun 1946"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5704',
            'Sejarah Singapura Tahun 1946 - 1963',
            NULL,
            '959.5704 Sejarah Singapura Tahun 1946 - 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5704 Sejarah Singapura Tahun 1946 - 1963"}]'::jsonb,
            25,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.5705'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.5705',
            'Sejarah Singapura mulai Tahun 1963',
            NULL,
            '959.5705 Sejarah Singapura mulai Tahun 1963',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.57' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Singapura abad 20, sejarah Singapura periode Federasi Malaysia tahun 1963 - 1965, periode berdirinya negara Singapura"},{"type":"note","text":"tahun 1965 masuk ke kelas ini"},{"type":"note","text":"Begitu juga sejarah Singapura periode sekarang"},{"type":"note","text":"Kamboja"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":25,"raw_title":"959.5705 Sejarah Singapura mulai Tahun 1963"}]'::jsonb,
            25,
            'sejarah Singapura abad 20, sejarah Singapura periode Federasi Malaysia tahun 1963 - 1965, periode berdirinya negara Singapura
tahun 1965 masuk ke kelas ini
Begitu juga sejarah Singapura periode sekarang
Kamboja'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.6043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.6043',
            'Periode Kampuchea mulai Tahun 1993',
            NULL,
            '959.6043 Periode Kampuchea mulai Tahun 1993',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.604' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Kamboja periode sekarang masuk ke kelas ini"},{"type":"note","text":"Vietnam"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":26,"raw_title":"959.6043 Periode Kampuchea mulai Tahun 1993"}]'::jsonb,
            26,
            'sejarah Kamboja periode sekarang masuk ke kelas ini
Vietnam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.7041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.7041',
            'Perang Indochina Tahun 1946 - 1954',
            NULL,
            '959.7041 Perang Indochina Tahun 1946 - 1954',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.7041 Perang Indochina Tahun 1946 - 1954"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.7043'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.7043',
            'Perang Vietnam Tahun 1961 - 1975',
            NULL,
            '959.7043 Perang Vietnam Tahun 1961 - 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.7043 Perang Vietnam Tahun 1961 - 1975"}]'::jsonb,
            27,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.7044'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.7044',
            'Sejarah Vietnam mulai Tahun 1975',
            NULL,
            '959.7044 Sejarah Vietnam mulai Tahun 1975',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.704' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"note","text":"sejarah Vietnam periode sekarang masuk ke kelas ini"},{"type":"note","text":"Indonesia dan Timor Timur"}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":27,"raw_title":"959.7044 Sejarah Vietnam mulai Tahun 1975"}]'::jsonb,
            27,
            'sejarah Vietnam periode sekarang masuk ke kelas ini
Indonesia dan Timor Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8001'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8001',
            'Filsafat dan Teori Sejarah Indonesia',
            NULL,
            '959.8001 Filsafat dan Teori Sejarah Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":1,"raw_title":"959.8001 Filsafat dan Teori Sejarah Indonesia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8002',
            'Aneka Ragam Sejarah Indonesia',
            NULL,
            '959.8002 Aneka Ragam Sejarah Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":1,"raw_title":"959.8002 Aneka Ragam Sejarah Indonesia"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8003',
            'Kamus Sejarah Indonesia, Ensiklopedia Sejarah Indonesia, Konkordans Sejarah Indonesia',
            NULL,
            '959.8003 Kamus Sejarah Indonesia, Ensiklopedia Sejarah Indonesia, Konkordans Sejarah Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23"},{"type":"note","text":"Schedule Volume 3 halaman 889."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":1,"raw_title":"959.8003 Kamus Sejarah Indonesia, Ensiklopedia Sejarah Indonesia, Konkordans Sejarah Indonesia"}]'::jsonb,
            1,
            'Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23
Schedule Volume 3 halaman 889.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8005',
            'Terbitan Berseri Sejarah Indonesia, Terbitan Berkala Sejarah Indonesia Majalah sejarah Indonesia, jurnal sejarah',
            NULL,
            '959.8005 Terbitan Berseri Sejarah Indonesia, Terbitan Berkala Sejarah Indonesia Majalah sejarah Indonesia, jurnal sejarah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Indonesia, buletin sejarah Indonesia masuk ke kelas ini."},{"type":"note","text":"Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23"},{"type":"note","text":"Schedule Volume 3 halaman 889."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.8005 Terbitan Berseri Sejarah Indonesia, Terbitan Berkala Sejarah Indonesia Majalah sejarah Indonesia, jurnal sejarah"}]'::jsonb,
            2,
            'Indonesia, buletin sejarah Indonesia masuk ke kelas ini.
Penambahan Tabel 1 Subdivisi Standar untuk nomor dasar sejarah Indonesia 959.8 adalah berdasarkan instruksi DDC Edisi 23
Schedule Volume 3 halaman 889.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8007',
            'Pendidikan Sejarah Indonesia, Pelatihan Sejarah Indonesia',
            NULL,
            '959.8007 Pendidikan Sejarah Indonesia, Pelatihan Sejarah Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.8007 Pendidikan Sejarah Indonesia, Pelatihan Sejarah Indonesia"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8011',
            'Sejarah Awal Indonesia sampai Tahun 358',
            NULL,
            '959.8011 Sejarah Awal Indonesia sampai Tahun 358',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.8011 Sejarah Awal Indonesia sampai Tahun 358"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8012',
            'Sejarah Indonesia Periode Kerajaan Hindu Tahun 358 - 1478 Sejarah umum kerajaan-kerajaan Hindu dan Buddha di',
            NULL,
            '959.8012 Sejarah Indonesia Periode Kerajaan Hindu Tahun 358 - 1478 Sejarah umum kerajaan-kerajaan Hindu dan Buddha di',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Indonesia (Kerajaan Kutai Kertanegara, Kerajaan Tarumanegara, Kerajaan Sriwijaya, Kerajaan Majapahit, Kerajaan Mataram Hindu,"},{"type":"note","text":"dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.8012 Sejarah Indonesia Periode Kerajaan Hindu Tahun 358 - 1478 Sejarah umum kerajaan-kerajaan Hindu dan Buddha di"}]'::jsonb,
            2,
            'Indonesia (Kerajaan Kutai Kertanegara, Kerajaan Tarumanegara, Kerajaan Sriwijaya, Kerajaan Majapahit, Kerajaan Mataram Hindu,
dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8015',
            'Sejarah Indonesia Periode Pemerintahan Muslim Tahun 1478 - 1602 Sejarah umum kerajaan-kerajaan Islam di Indonesia',
            NULL,
            '959.8015 Sejarah Indonesia Periode Pemerintahan Muslim Tahun 1478 - 1602 Sejarah umum kerajaan-kerajaan Islam di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.801' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"(Kerajaan Samudra Pasai, Kerajaan Demak, Kerajaan Mataram Islam, dan lain-lain) masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":2,"raw_title":"959.8015 Sejarah Indonesia Periode Pemerintahan Muslim Tahun 1478 - 1602 Sejarah umum kerajaan-kerajaan Islam di Indonesia"}]'::jsonb,
            2,
            '(Kerajaan Samudra Pasai, Kerajaan Demak, Kerajaan Mataram Islam, dan lain-lain) masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8021',
            'Sejarah Indonesia Periode Perusahaan Dagang Hindia Timur Tahun 1602 - 1800 Karya komprehensif tentang sejarah',
            NULL,
            '959.8021 Sejarah Indonesia Periode Perusahaan Dagang Hindia Timur Tahun 1602 - 1800 Karya komprehensif tentang sejarah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.802' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Indonesia periode VOC/Vereenigde Oostindische Compagnie masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah umum peperangan di Indonesia melawan Belanda."},{"type":"exclusion_note","text":"Jangan digunakan untuk Perang Diponegoro; kelaskan di 959.80223 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.8021 Sejarah Indonesia Periode Perusahaan Dagang Hindia Timur Tahun 1602 - 1800 Karya komprehensif tentang sejarah"}]'::jsonb,
            3,
            'Indonesia periode VOC/Vereenigde Oostindische Compagnie masuk ke kelas ini.
Begitu juga sejarah umum peperangan di Indonesia melawan Belanda.
Jangan digunakan untuk Perang Diponegoro; kelaskan di 959.80223 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8022',
            'untuk sejarah penjajahan Belanda di Indonesia',
            NULL,
            '959.8022 untuk sejarah penjajahan Belanda di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.802' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Asia"},{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Indonesia periode Hindia Belanda, karya komprehensif tentang sejarah Indonesia periode penjajahan Belanda masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 950-959.pdf","page":2,"raw_title":"959.8022 untuk sejarah penjajahan Belanda di Indonesia"},{"file":"Kelas 959.8.pdf","page":3,"raw_title":"959.8022 Sejarah Indonesia Periode Pemerintahan Inggris dan Belanda Tahun 1800 - 1945 Karya komprehensif tentang sejarah"}]'::jsonb,
            2,
            'Indonesia periode Hindia Belanda, karya komprehensif tentang sejarah Indonesia periode penjajahan Belanda masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8035'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8035',
            'Sejarah Indonesia Periode Pemerintahan Soekarno Tahun 1945 - 1967 Pemerintahan Sukarno masuk ke kelas ini.',
            NULL,
            '959.8035 Sejarah Indonesia Periode Pemerintahan Soekarno Tahun 1945 - 1967 Pemerintahan Sukarno masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.803' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Sejarah Indonesia periode tahun 1960 - 1967, sejarah Indonesia periode Orde Lama masuk ke kelas ini."},{"type":"note","text":"Begitu juga periode Republik Indonesia Serikat/RIS, sejarah DI/TII, sejarah PRRI/Permesta, sejarah pemberontakan G30S/PKI."},{"type":"note","text":"Begitu juga sejarah Surat Perintah Sebelas Maret/Supersemar."},{"type":"exclusion_note","text":"Jangan digunakan untuk biografi Soekarno dan biografi Presiden-presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau"},{"type":"note","text":"nomor opsional 92Soekarno ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":4,"raw_title":"959.8035 Sejarah Indonesia Periode Pemerintahan Soekarno Tahun 1945 - 1967 Pemerintahan Sukarno masuk ke kelas ini."}]'::jsonb,
            4,
            'Sejarah Indonesia periode tahun 1960 - 1967, sejarah Indonesia periode Orde Lama masuk ke kelas ini.
Begitu juga periode Republik Indonesia Serikat/RIS, sejarah DI/TII, sejarah PRRI/Permesta, sejarah pemberontakan G30S/PKI.
Begitu juga sejarah Surat Perintah Sebelas Maret/Supersemar.
Jangan digunakan untuk biografi Soekarno dan biografi Presiden-presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau
nomor opsional 92Soekarno .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8037'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8037',
            'Sejarah Indonesia Periode Pemerintahan Soeharto Tahun 1967 - 1998 Pemerintahan Suharto masuk ke kelas ini.',
            NULL,
            '959.8037 Sejarah Indonesia Periode Pemerintahan Soeharto Tahun 1967 - 1998 Pemerintahan Suharto masuk ke kelas ini.',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.803' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Sejarah Indonesia periode Orde Baru masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk biografi Soeharto dan biografi Presiden-presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau nomor"},{"type":"note","text":"opsional 92Soeharto ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":4,"raw_title":"959.8037 Sejarah Indonesia Periode Pemerintahan Soeharto Tahun 1967 - 1998 Pemerintahan Suharto masuk ke kelas ini."}]'::jsonb,
            4,
            'Sejarah Indonesia periode Orde Baru masuk ke kelas ini.
Jangan digunakan untuk biografi Soeharto dan biografi Presiden-presiden Republik Indonesia lainnya; kelaskan di 923.1598 atau nomor
opsional 92Soeharto .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8041'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8041',
            'Sejarah Indonesia Tahun 1998 - 2004 Sejarah Indonesia periode pemerintahan BJ Habibie tahun 1998 - 1999, periode',
            NULL,
            '959.8041 Sejarah Indonesia Tahun 1998 - 2004 Sejarah Indonesia periode pemerintahan BJ Habibie tahun 1998 - 1999, periode',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.804' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"pemerintahan Gus Dur/Abdurrahman Wahid tahun 1999 - 2001, periode pemerintahan Megawati Soekarnoputri tahun 2001 - 2004"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":4,"raw_title":"959.8041 Sejarah Indonesia Tahun 1998 - 2004 Sejarah Indonesia periode pemerintahan BJ Habibie tahun 1998 - 1999, periode"}]'::jsonb,
            4,
            'pemerintahan Gus Dur/Abdurrahman Wahid tahun 1999 - 2001, periode pemerintahan Megawati Soekarnoputri tahun 2001 - 2004
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8042'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8042',
            'SBY 2004 -',
            'Sejarah Indonesia mulai Tahun 2004 Sejarah Indonesia periode pemerintahan Susilo Bambang Yudhoyono',
            '959.8042 Sejarah Indonesia mulai Tahun 2004 Sejarah Indonesia periode pemerintahan Susilo Bambang Yudhoyono/SBY 2004 -',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.804' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"2014, periode pemerintahan Joko Widodo/Jokowi 2014 - 2024 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Indonesia periode sekarang."},{"type":"note","text":"Sejarah Sumatera"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":4,"raw_title":"959.8042 Sejarah Indonesia mulai Tahun 2004 Sejarah Indonesia periode pemerintahan Susilo Bambang Yudhoyono/SBY 2004 -"}]'::jsonb,
            4,
            '2014, periode pemerintahan Joko Widodo/Jokowi 2014 - 2024 masuk ke kelas ini.
Begitu juga sejarah Indonesia periode sekarang.
Sejarah Sumatera'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8111',
            'Sejarah Aceh Besar dan sekitarnya',
            NULL,
            '959.8111 Sejarah Aceh Besar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banda Aceh, Sabang, Pidie dan Pidie Jaya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":5,"raw_title":"959.8111 Sejarah Aceh Besar dan sekitarnya"}]'::jsonb,
            5,
            'Begitu juga sejarah Banda Aceh, Sabang, Pidie dan Pidie Jaya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8112',
            'Sejarah Aceh Barat dan sekitarnya',
            NULL,
            '959.8112 Sejarah Aceh Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aceh Jaya, Simeuleu, dan Nagan Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":6,"raw_title":"959.8112 Sejarah Aceh Barat dan sekitarnya"}]'::jsonb,
            6,
            'Begitu juga sejarah Aceh Jaya, Simeuleu, dan Nagan Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8113',
            'Sejarah Aceh Tengah dan sekitarnya',
            NULL,
            '959.8113 Sejarah Aceh Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bener Meriah dan Gayo Lues."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.8113 Sejarah Aceh Tengah dan sekitarnya"}]'::jsonb,
            7,
            'Begitu juga sejarah Bener Meriah dan Gayo Lues.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8114',
            'Sejarah Aceh Utara dan sekitarnya',
            NULL,
            '959.8114 Sejarah Aceh Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lhokseumawe dan Bireuen."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":7,"raw_title":"959.8114 Sejarah Aceh Utara dan sekitarnya"}]'::jsonb,
            7,
            'Begitu juga sejarah Lhokseumawe dan Bireuen.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8115',
            'Sejarah Aceh Tenggara',
            NULL,
            '959.8115 Sejarah Aceh Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit"},{"type":"note","text":"Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.8115 Sejarah Aceh Tenggara"}]'::jsonb,
            8,
            'Begitu juga sejarah Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit
Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8116',
            'Sejarah Aceh Selatan dan sekitarnya',
            NULL,
            '959.8116 Sejarah Aceh Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Aceh Barat Daya, Aceh Singkil dan Subulussalam."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":8,"raw_title":"959.8116 Sejarah Aceh Selatan dan sekitarnya"}]'::jsonb,
            8,
            'Begitu juga sejarah Aceh Barat Daya, Aceh Singkil dan Subulussalam.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8117',
            'Sejarah Aceh Timur dan sekitarnya',
            NULL,
            '959.8117 Sejarah Aceh Timur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Langsa dan Aceh Tamiang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":9,"raw_title":"959.8117 Sejarah Aceh Timur dan sekitarnya"}]'::jsonb,
            9,
            'Begitu juga sejarah Langsa dan Aceh Tamiang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8121',
            'Sejarah Medan dan sekitarnya',
            NULL,
            '959.8121 Sejarah Medan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Deli Serdang dan Serdang Bedagai."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":10,"raw_title":"959.8121 Sejarah Medan dan sekitarnya"}]'::jsonb,
            10,
            'Begitu juga sejarah Deli Serdang dan Serdang Bedagai.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8122',
            'Sejarah Binjai dan Langkat',
            NULL,
            '959.8122 Sejarah Binjai dan Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.8122 Sejarah Binjai dan Langkat"}]'::jsonb,
            11,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8123',
            'Sejarah Pematangsiantar dan sekitarnya',
            NULL,
            '959.8123 Sejarah Pematangsiantar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":11,"raw_title":"959.8123 Sejarah Pematangsiantar dan sekitarnya"}]'::jsonb,
            11,
            'Begitu juga sejarah Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8124',
            'Sejarah Tapanuli Tengah dan sekitarnya',
            NULL,
            '959.8124 Sejarah Tapanuli Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":12,"raw_title":"959.8124 Sejarah Tapanuli Tengah dan sekitarnya"}]'::jsonb,
            12,
            'Begitu juga sejarah Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8125',
            'Sejarah Samosir dan Toba Samosir',
            NULL,
            '959.8125 Sejarah Samosir dan Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.8125 Sejarah Samosir dan Toba Samosir"}]'::jsonb,
            14,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8126',
            'Sejarah Labuhanbatu dan sekitarnya',
            NULL,
            '959.8126 Sejarah Labuhanbatu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Labuhanbatu Selatan dan Labuhanbatu Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":14,"raw_title":"959.8126 Sejarah Labuhanbatu dan sekitarnya"}]'::jsonb,
            14,
            'Begitu juga sejarah Labuhanbatu Selatan dan Labuhanbatu Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8127'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8127',
            'Sejarah Padangsidempuan dan sekitarnya',
            NULL,
            '959.8127 Sejarah Padangsidempuan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Padang Lawas dan Padang Lawas Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.8127 Sejarah Padangsidempuan dan sekitarnya"}]'::jsonb,
            15,
            'Begitu juga sejarah Padang Lawas dan Padang Lawas Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8128',
            'Sejarah Dairi dan sekitarnya',
            NULL,
            '959.8128 Sejarah Dairi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pakpak Barat dan Karo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":15,"raw_title":"959.8128 Sejarah Dairi dan sekitarnya"}]'::jsonb,
            15,
            'Begitu juga sejarah Pakpak Barat dan Karo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8129',
            'Sejarah Nias dan sekitarnya',
            NULL,
            '959.8129 Sejarah Nias dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":16,"raw_title":"959.8129 Sejarah Nias dan sekitarnya"}]'::jsonb,
            16,
            'Begitu juga sejarah Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8131',
            'Sejarah Pesisir Selatan',
            NULL,
            '959.8131 Sejarah Pesisir Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari"},{"type":"note","text":"Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.8131 Sejarah Pesisir Selatan"}]'::jsonb,
            17,
            'Begitu juga sejarah Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari
Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8132',
            'Sejarah Kabupaten Solok dan sekitarnya',
            NULL,
            '959.8132 Sejarah Kabupaten Solok dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Solok, Solok Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":17,"raw_title":"959.8132 Sejarah Kabupaten Solok dan sekitarnya"}]'::jsonb,
            17,
            'Begitu juga sejarah Kota Solok, Solok Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8133',
            'Sejarah Sijunjung dan sekitarnya',
            NULL,
            '959.8133 Sejarah Sijunjung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Dharmasraya dan Sawah Lunto."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":18,"raw_title":"959.8133 Sejarah Sijunjung dan sekitarnya"}]'::jsonb,
            18,
            'Begitu juga sejarah Dharmasraya dan Sawah Lunto.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8134',
            'Sejarah Tanah Datar dan Padang Panjang',
            NULL,
            '959.8134 Sejarah Tanah Datar dan Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.8134 Sejarah Tanah Datar dan Padang Panjang"}]'::jsonb,
            19,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8135',
            'Sejarah Padang Pariaman dan sekitarnya',
            NULL,
            '959.8135 Sejarah Padang Pariaman dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Mentawai dan Pariaman."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":19,"raw_title":"959.8135 Sejarah Padang Pariaman dan sekitarnya"}]'::jsonb,
            19,
            'Begitu juga sejarah Mentawai dan Pariaman.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8136',
            'Sejarah Pasaman dan Pasaman Barat',
            NULL,
            '959.8136 Sejarah Pasaman dan Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.8136 Sejarah Pasaman dan Pasaman Barat"}]'::jsonb,
            20,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8137',
            'Sejarah Padang',
            NULL,
            '959.8137 Sejarah Padang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk"},{"type":"note","text":"Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.8137 Sejarah Padang"}]'::jsonb,
            20,
            'Begitu juga sejarah Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk
Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8138',
            'Sejarah Bukittinggi dan Agam',
            NULL,
            '959.8138 Sejarah Bukittinggi dan Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":20,"raw_title":"959.8138 Sejarah Bukittinggi dan Agam"}]'::jsonb,
            20,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8139'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8139',
            'Sejarah Payakumbuh dan Limapuluh Kota',
            NULL,
            '959.8139 Sejarah Payakumbuh dan Limapuluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":21,"raw_title":"959.8139 Sejarah Payakumbuh dan Limapuluh Kota"}]'::jsonb,
            21,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8141',
            'Riau, Sejarah Riau Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814 .',
            NULL,
            '959.8141 Riau, Sejarah Riau Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814 .',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Riau zaman Orde Lama 959.8141035 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kepulauan Riau saja; kelaskan di 959.8143 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":22,"raw_title":"959.8141 Riau, Sejarah Riau Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814 ."}]'::jsonb,
            22,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Riau zaman Orde Lama 959.8141035 .
Jangan digunakan untuk sejarah Kepulauan Riau saja; kelaskan di 959.8143 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8143',
            'Kepulauan Riau, Sejarah Kepulauan Riau Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi',
            NULL,
            '959.8143 Kepulauan Riau, Sejarah Kepulauan Riau Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"-598192 ."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Kepulauan Riau zaman Orde Baru 959.8143037 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":24,"raw_title":"959.8143 Kepulauan Riau, Sejarah Kepulauan Riau Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi"}]'::jsonb,
            24,
            '-598192 .
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Kepulauan Riau zaman Orde Baru 959.8143037 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8151',
            'Sejarah Kerinci dan sekitarnya',
            NULL,
            '959.8151 Sejarah Kerinci dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sungai Penuh dan Merangin."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":26,"raw_title":"959.8151 Sejarah Kerinci dan sekitarnya"}]'::jsonb,
            26,
            'Begitu juga sejarah Sungai Penuh dan Merangin.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8152',
            'Sejarah Sarolangun dan Batanghari',
            NULL,
            '959.8152 Sejarah Sarolangun dan Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.8152 Sejarah Sarolangun dan Batanghari"}]'::jsonb,
            27,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8153',
            'Sejarah Bungo dan Tebo',
            NULL,
            '959.8153 Sejarah Bungo dan Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":27,"raw_title":"959.8153 Sejarah Bungo dan Tebo"}]'::jsonb,
            27,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8154',
            'Sejarah Kota Jambi dan Muaro Jambi',
            NULL,
            '959.8154 Sejarah Kota Jambi dan Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.8154 Sejarah Kota Jambi dan Muaro Jambi"}]'::jsonb,
            28,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8155',
            'Sejarah Tanjung Jabung Barat dan Tanjung Jabung Timur',
            NULL,
            '959.8155 Sejarah Tanjung Jabung Barat dan Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":28,"raw_title":"959.8155 Sejarah Tanjung Jabung Barat dan Tanjung Jabung Timur"}]'::jsonb,
            28,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8161',
            'Sumatera Selatan, Sejarah Sumatera Selatan Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi',
            NULL,
            '959.8161 Sumatera Selatan, Sejarah Sumatera Selatan Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"-59816 sedangkan untuk Kepulauan Bangka Belitung saja mendapatkan notasi -598196 ."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Sumatera Selatan zaman prasejarah 959.816101 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":29,"raw_title":"959.8161 Sumatera Selatan, Sejarah Sumatera Selatan Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi"}]'::jsonb,
            29,
            '-59816 sedangkan untuk Kepulauan Bangka Belitung saja mendapatkan notasi -598196 .
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Sumatera Selatan zaman prasejarah 959.816101 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8163',
            'Kepulauan Bangka Belitung, Sejarah Kepulauan Bangka Belitung Keterangan: dalam Tabel 2 DDC 23 Kepulauan',
            NULL,
            '959.8163 Kepulauan Bangka Belitung, Sejarah Kepulauan Bangka Belitung Keterangan: dalam Tabel 2 DDC 23 Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Bangka Belitung mendapatkan notasi -598196 ."},{"type":"note","text":"Sejarah Bangka saja atau sejarah Belitung saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah Bangka Belitung era 1990-an 959.8163037 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":33,"raw_title":"959.8163 Kepulauan Bangka Belitung, Sejarah Kepulauan Bangka Belitung Keterangan: dalam Tabel 2 DDC 23 Kepulauan"}]'::jsonb,
            33,
            'Bangka Belitung mendapatkan notasi -598196 .
Sejarah Bangka saja atau sejarah Belitung saja masuk ke kelas ini.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah Bangka Belitung era 1990-an 959.8163037 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8171',
            'Sejarah Bengkulu Utara dan sekitarnya',
            NULL,
            '959.8171 Sejarah Bengkulu Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.8171 Sejarah Bengkulu Utara dan sekitarnya"}]'::jsonb,
            35,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8172',
            'Sejarah Kaur dan sekitarnya',
            NULL,
            '959.8172 Sejarah Kaur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bengkulu Selatan dan Seluma."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":35,"raw_title":"959.8172 Sejarah Kaur dan sekitarnya"}]'::jsonb,
            35,
            'Begitu juga sejarah Bengkulu Selatan dan Seluma.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8173',
            'Sejarah Kota Bengkulu dan sekitarnya',
            NULL,
            '959.8173 Sejarah Kota Bengkulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kepahiang, Rejang Lebong, Lebong."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":36,"raw_title":"959.8173 Sejarah Kota Bengkulu dan sekitarnya"}]'::jsonb,
            36,
            'Begitu juga sejarah Kepahiang, Rejang Lebong, Lebong.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8181',
            'Sejarah Lampung Barat dan sekitarnya',
            NULL,
            '959.8181 Sejarah Lampung Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga Tanggamus, Pringsewu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":37,"raw_title":"959.8181 Sejarah Lampung Barat dan sekitarnya"}]'::jsonb,
            37,
            'Begitu juga Tanggamus, Pringsewu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8182',
            'Sejarah Lampung Utara dan Way Kanan',
            NULL,
            '959.8182 Sejarah Lampung Utara dan Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.8182 Sejarah Lampung Utara dan Way Kanan"}]'::jsonb,
            38,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8183',
            'Sejarah Lampung Selatan dan sekitarnya',
            NULL,
            '959.8183 Sejarah Lampung Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pesawaran, Bandar Lampung, dan Metro."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":38,"raw_title":"959.8183 Sejarah Lampung Selatan dan sekitarnya"}]'::jsonb,
            38,
            'Begitu juga sejarah Pesawaran, Bandar Lampung, dan Metro.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8184'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8184',
            'Sejarah Lampung Timur dan Lampung Tengah',
            NULL,
            '959.8184 Sejarah Lampung Timur dan Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.8184 Sejarah Lampung Timur dan Lampung Tengah"}]'::jsonb,
            39,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8185'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8185',
            'Sejarah Tulang Bawang dan sekitarnya',
            NULL,
            '959.8185 Sejarah Tulang Bawang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tulang Bawang Barat dan Mesuji."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":39,"raw_title":"959.8185 Sejarah Tulang Bawang dan sekitarnya"}]'::jsonb,
            39,
            'Begitu juga sejarah Tulang Bawang Barat dan Mesuji.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8221',
            'Sejarah Jakarta Pusat',
            NULL,
            '959.8221 Sejarah Jakarta Pusat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":41,"raw_title":"959.8221 Sejarah Jakarta Pusat"}]'::jsonb,
            41,
            'Begitu juga sejarah Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8222',
            'Sejarah Jakarta Utara',
            NULL,
            '959.8222 Sejarah Jakarta Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: Peristiwa Tanjung Priok 959.8222037 ."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":41,"raw_title":"959.8222 Sejarah Jakarta Utara"}]'::jsonb,
            41,
            'Begitu juga sejarah Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: Peristiwa Tanjung Priok 959.8222037 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8223',
            'Sejarah Jakarta Barat',
            NULL,
            '959.8223 Sejarah Jakarta Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":41,"raw_title":"959.8223 Sejarah Jakarta Barat"}]'::jsonb,
            41,
            'Begitu juga sejarah Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8224',
            'Sejarah Jakarta Selatan',
            NULL,
            '959.8224 Sejarah Jakarta Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,"},{"type":"note","text":"Jagakarsa, Pesanggrahan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":41,"raw_title":"959.8224 Sejarah Jakarta Selatan"}]'::jsonb,
            41,
            'Begitu juga sejarah Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,
Jagakarsa, Pesanggrahan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8225',
            'Sejarah Jakarta Timur',
            NULL,
            '959.8225 Sejarah Jakarta Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.8225 Sejarah Jakarta Timur"}]'::jsonb,
            42,
            'Begitu juga sejarah Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8226',
            'Sejarah Kepulauan Seribu',
            NULL,
            '959.8226 Sejarah Kepulauan Seribu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kepulauan Seribu Utara dan Kepulauan Seribu Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Banten"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.8226 Sejarah Kepulauan Seribu"}]'::jsonb,
            42,
            'Begitu juga sejarah Kepulauan Seribu Utara dan Kepulauan Seribu Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Banten'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8231',
            'Sejarah Pandeglang dan Lebak',
            NULL,
            '959.8231 Sejarah Pandeglang dan Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":42,"raw_title":"959.8231 Sejarah Pandeglang dan Lebak"}]'::jsonb,
            42,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8232',
            'Sejarah Kabupaten Tangerang dan sekitarnya',
            NULL,
            '959.8232 Sejarah Kabupaten Tangerang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Tangerang dan Tangerang Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.8232 Sejarah Kabupaten Tangerang dan sekitarnya"}]'::jsonb,
            43,
            'Begitu juga sejarah Kota Tangerang dan Tangerang Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8233',
            'Sejarah Serang dan sekitarnya',
            NULL,
            '959.8233 Sejarah Serang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":43,"raw_title":"959.8233 Sejarah Serang dan sekitarnya"}]'::jsonb,
            43,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8241',
            'Sejarah Kabupaten Bogor dan sekitarnya',
            NULL,
            '959.8241 Sejarah Kabupaten Bogor dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":44,"raw_title":"959.8241 Sejarah Kabupaten Bogor dan sekitarnya"}]'::jsonb,
            44,
            'Begitu juga sejarah Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8242',
            'Sejarah Kabupaten Bekasi dan sekitarnya',
            NULL,
            '959.8242 Sejarah Kabupaten Bekasi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Bekasi, Karawang, Purwakarta, dan Subang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":45,"raw_title":"959.8242 Sejarah Kabupaten Bekasi dan sekitarnya"}]'::jsonb,
            45,
            'Begitu juga sejarah Kota Bekasi, Karawang, Purwakarta, dan Subang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8243',
            'Sejarah Kabupaten Bandung dan sekitarnya',
            NULL,
            '959.8243 Sejarah Kabupaten Bandung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Bandung, Bandung Barat, dan Cimahi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":46,"raw_title":"959.8243 Sejarah Kabupaten Bandung dan sekitarnya"}]'::jsonb,
            46,
            'Begitu juga sejarah Kota Bandung, Bandung Barat, dan Cimahi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8244',
            'Sejarah Garut dan Sekitarnya',
            NULL,
            '959.8244 Sejarah Garut dan Sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":47,"raw_title":"959.8244 Sejarah Garut dan Sekitarnya"}]'::jsonb,
            47,
            'Begitu juga sejarah Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8245',
            'Sejarah Kabupaten Cirebon dan sekitarnya',
            NULL,
            '959.8245 Sejarah Kabupaten Cirebon dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Cirebon, Indramayu, Kuningan, dan Majalengka."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":49,"raw_title":"959.8245 Sejarah Kabupaten Cirebon dan sekitarnya"}]'::jsonb,
            49,
            'Begitu juga sejarah Kota Cirebon, Indramayu, Kuningan, dan Majalengka.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8261',
            'Sejarah Kabupaten Tegal dan sekitarnya',
            NULL,
            '959.8261 Sejarah Kabupaten Tegal dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Tegal, Brebes dan Pemalang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":50,"raw_title":"959.8261 Sejarah Kabupaten Tegal dan sekitarnya"}]'::jsonb,
            50,
            'Begitu juga sejarah Kota Tegal, Brebes dan Pemalang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8262',
            'Sejarah Banyumas dan sekitarnya',
            NULL,
            '959.8262 Sejarah Banyumas dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Cilacap dan Purbalingga."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":51,"raw_title":"959.8262 Sejarah Banyumas dan sekitarnya"}]'::jsonb,
            51,
            'Begitu juga sejarah Cilacap dan Purbalingga.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8263',
            'Sejarah Batang dan sekitarnya',
            NULL,
            '959.8263 Sejarah Batang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":52,"raw_title":"959.8263 Sejarah Batang dan sekitarnya"}]'::jsonb,
            52,
            'Begitu juga sejarah Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8264',
            'Sejarah Purworejo dan sekitarnya',
            NULL,
            '959.8264 Sejarah Purworejo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":53,"raw_title":"959.8264 Sejarah Purworejo dan sekitarnya"}]'::jsonb,
            53,
            'Begitu juga sejarah Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8265',
            'Sejarah Kabupaten Semarang dan sekitarnya',
            NULL,
            '959.8265 Sejarah Kabupaten Semarang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Semarang, Salatiga, dan Temanggung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":54,"raw_title":"959.8265 Sejarah Kabupaten Semarang dan sekitarnya"}]'::jsonb,
            54,
            'Begitu juga sejarah Kota Semarang, Salatiga, dan Temanggung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8266',
            'Sejarah Kudus dan sekitarnya',
            NULL,
            '959.8266 Sejarah Kudus dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Demak, Jepara dan Pati."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":55,"raw_title":"959.8266 Sejarah Kudus dan sekitarnya"}]'::jsonb,
            55,
            'Begitu juga sejarah Demak, Jepara dan Pati.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8267'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8267',
            'Sejarah Blora dan sekitarnya',
            NULL,
            '959.8267 Sejarah Blora dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Grobogan dan Rembang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.8267 Sejarah Blora dan sekitarnya"}]'::jsonb,
            56,
            'Begitu juga sejarah Grobogan dan Rembang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8268'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8268',
            'Sejarah Sragen dan sekitarnya',
            NULL,
            '959.8268 Sejarah Sragen dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Karanganyar dan Boyolali."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":56,"raw_title":"959.8268 Sejarah Sragen dan sekitarnya"}]'::jsonb,
            56,
            'Begitu juga sejarah Karanganyar dan Boyolali.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8269'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8269',
            'Sejarah Surakarta dan sekitarnya',
            NULL,
            '959.8269 Sejarah Surakarta dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Klaten, Wonogiri dan Sukoharjo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":57,"raw_title":"959.8269 Sejarah Surakarta dan sekitarnya"}]'::jsonb,
            57,
            'Begitu juga sejarah Klaten, Wonogiri dan Sukoharjo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8271',
            'Sejarah Kulon Progo',
            NULL,
            '959.8271 Sejarah Kulon Progo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh, Kalibawang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":58,"raw_title":"959.8271 Sejarah Kulon Progo"}]'::jsonb,
            58,
            'Begitu juga sejarah Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh, Kalibawang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8272',
            'Sejarah Bantul',
            NULL,
            '959.8272 Sejarah Bantul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,"},{"type":"note","text":"Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":58,"raw_title":"959.8272 Sejarah Bantul"}]'::jsonb,
            58,
            'Begitu juga sejarah Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,
Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8273',
            'Sejarah Gunung Kidul',
            NULL,
            '959.8273 Sejarah Gunung Kidul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,"},{"type":"note","text":"Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":58,"raw_title":"959.8273 Sejarah Gunung Kidul"}]'::jsonb,
            58,
            'Begitu juga sejarah Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,
Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8274'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8274',
            'Sejarah Sleman',
            NULL,
            '959.8274 Sejarah Sleman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,"},{"type":"note","text":"Sleman, Tempel, Turi, Pakem, Cangkringan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":59,"raw_title":"959.8274 Sejarah Sleman"}]'::jsonb,
            59,
            'Begitu juga sejarah Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,
Sleman, Tempel, Turi, Pakem, Cangkringan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8275',
            'Sejarah Kota Yogyakarta',
            NULL,
            '959.8275 Sejarah Kota Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,"},{"type":"note","text":"Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"note","text":"Sejarah Jawa Timur"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":59,"raw_title":"959.8275 Sejarah Kota Yogyakarta"}]'::jsonb,
            59,
            'Begitu juga sejarah Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,
Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Sejarah Jawa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8281',
            'Sejarah Ponorogo dan sekitarnya',
            NULL,
            '959.8281 Sejarah Ponorogo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pacitan, Trenggalek, dan Tulungagung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":59,"raw_title":"959.8281 Sejarah Ponorogo dan sekitarnya"}]'::jsonb,
            59,
            'Begitu juga sejarah Pacitan, Trenggalek, dan Tulungagung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8282',
            'Sejarah Kabupaten Malang dan sekitarnya',
            NULL,
            '959.8282 Sejarah Kabupaten Malang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":60,"raw_title":"959.8282 Sejarah Kabupaten Malang dan sekitarnya"}]'::jsonb,
            60,
            'Begitu juga sejarah Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8283',
            'Sejarah Kabupaten Madiun dan sekitarnya',
            NULL,
            '959.8283 Sejarah Kabupaten Madiun dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Madiun, Ngawi, Nganjuk, dan Magetan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"example","text":"Contoh: sejarah pemberontakan PKI Madiun 959.828303."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":62,"raw_title":"959.8283 Sejarah Kabupaten Madiun dan sekitarnya"}]'::jsonb,
            62,
            'Begitu juga sejarah Kota Madiun, Ngawi, Nganjuk, dan Magetan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Contoh: sejarah pemberontakan PKI Madiun 959.828303.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8284',
            'Sejarah Bojonegoro dan sekitarnya',
            NULL,
            '959.8284 Sejarah Bojonegoro dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bojonegoro, Tuban, dan Lamongan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.8284 Sejarah Bojonegoro dan sekitarnya"}]'::jsonb,
            63,
            'Begitu juga sejarah Bojonegoro, Tuban, dan Lamongan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8285',
            'Sejarah Kabupaten Mojokerto dan sekitarnya',
            NULL,
            '959.8285 Sejarah Kabupaten Mojokerto dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Mojokerto, Jombang, dan Gresik."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":63,"raw_title":"959.8285 Sejarah Kabupaten Mojokerto dan sekitarnya"}]'::jsonb,
            63,
            'Begitu juga sejarah Kota Mojokerto, Jombang, dan Gresik.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8286',
            'Sejarah Surabaya dan sekitarnya',
            NULL,
            '959.8286 Sejarah Surabaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan."},{"type":"note","text":"Begitu juga sejarah kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Gresik; kelaskan di 959.82854."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Bangkalan; kelaskan di 959.82891."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kabupaten Mojokerto; kelaskan di 959.82851."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kota Mojokerto; kelaskan di 959.82852."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Sidoarjo; kelaskan di 959.82862."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Lamongan; kelaskan di 959.82843."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":64,"raw_title":"959.8286 Sejarah Surabaya dan sekitarnya"}]'::jsonb,
            64,
            'Begitu juga sejarah Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan.
Begitu juga sejarah kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan).
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.
Jangan digunakan untuk sejarah Gresik; kelaskan di 959.82854.
Jangan digunakan untuk sejarah Bangkalan; kelaskan di 959.82891.
Jangan digunakan untuk sejarah Kabupaten Mojokerto; kelaskan di 959.82851.
Jangan digunakan untuk sejarah Kota Mojokerto; kelaskan di 959.82852.
Jangan digunakan untuk sejarah Sidoarjo; kelaskan di 959.82862.
Jangan digunakan untuk sejarah Lamongan; kelaskan di 959.82843.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8287',
            'Sejarah Bondowoso dan sekitarnya',
            NULL,
            '959.8287 Sejarah Bondowoso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":65,"raw_title":"959.8287 Sejarah Bondowoso dan sekitarnya"}]'::jsonb,
            65,
            'Begitu juga sejarah Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8288',
            'Sejarah Jember dan Banyuwangi',
            NULL,
            '959.8288 Sejarah Jember dan Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":66,"raw_title":"959.8288 Sejarah Jember dan Banyuwangi"}]'::jsonb,
            66,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8289'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8289',
            'Sejarah Madura',
            NULL,
            '959.8289 Sejarah Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bangkalan, Sampang, Pamekasan, dan Sumenep."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":67,"raw_title":"959.8289 Sejarah Madura"}]'::jsonb,
            67,
            'Begitu juga sejarah Bangkalan, Sampang, Pamekasan, dan Sumenep.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8321',
            'Sejarah Sambas dan Singkawang',
            NULL,
            '959.8321 Sejarah Sambas dan Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.8321 Sejarah Sambas dan Singkawang"}]'::jsonb,
            68,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8322',
            'Sejarah Bengkayang dan Landak',
            NULL,
            '959.8322 Sejarah Bengkayang dan Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":68,"raw_title":"959.8322 Sejarah Bengkayang dan Landak"}]'::jsonb,
            68,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8323',
            'Sejarah Pontianak dan sekitarnya',
            NULL,
            '959.8323 Sejarah Pontianak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kota Pontianak dan Kubu Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.8323 Sejarah Pontianak dan sekitarnya"}]'::jsonb,
            69,
            'Begitu juga sejarah Kota Pontianak dan Kubu Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8324',
            'Sejarah Ketapang dan sekitarnya',
            NULL,
            '959.8324 Sejarah Ketapang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kayong Utara dan Melawi."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":69,"raw_title":"959.8324 Sejarah Ketapang dan sekitarnya"}]'::jsonb,
            69,
            'Begitu juga sejarah Kayong Utara dan Melawi.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8325',
            'Sejarah Sanggau dan Sekadau',
            NULL,
            '959.8325 Sejarah Sanggau dan Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":70,"raw_title":"959.8325 Sejarah Sanggau dan Sekadau"}]'::jsonb,
            70,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8341',
            'Sejarah Sukamara dan sekitarnya',
            NULL,
            '959.8341 Sejarah Sukamara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kotawaringin Barat dan Lamandau."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":71,"raw_title":"959.8341 Sejarah Sukamara dan sekitarnya"}]'::jsonb,
            71,
            'Begitu juga sejarah Kotawaringin Barat dan Lamandau.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8342',
            'Sejarah Seruyan dan Kotawaringin Timur',
            NULL,
            '959.8342 Sejarah Seruyan dan Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.8342 Sejarah Seruyan dan Kotawaringin Timur"}]'::jsonb,
            72,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8343',
            'Sejarah Katingan dan Gunung Mas',
            NULL,
            '959.8343 Sejarah Katingan dan Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":72,"raw_title":"959.8343 Sejarah Katingan dan Gunung Mas"}]'::jsonb,
            72,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8344',
            'Sejarah Palangka Raya dan sekitarnya',
            NULL,
            '959.8344 Sejarah Palangka Raya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Pulang Pisau dan Kapuas."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.8344 Sejarah Palangka Raya dan sekitarnya"}]'::jsonb,
            73,
            'Begitu juga sejarah Pulang Pisau dan Kapuas.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8345',
            'Sejarah Barito Selatan dan sekitarnya',
            NULL,
            '959.8345 Sejarah Barito Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Barito Timur, Barito Utara dan Murung Raya."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":73,"raw_title":"959.8345 Sejarah Barito Selatan dan sekitarnya"}]'::jsonb,
            73,
            'Begitu juga sejarah Barito Timur, Barito Utara dan Murung Raya.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8361',
            'Sejarah Banjarmasin dan sekitarnya',
            NULL,
            '959.8361 Sejarah Banjarmasin dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Tanah Laut, Banjar Baru, dan Banjar."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":74,"raw_title":"959.8361 Sejarah Banjarmasin dan sekitarnya"}]'::jsonb,
            74,
            'Begitu juga sejarah Tanah Laut, Banjar Baru, dan Banjar.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8362',
            'Sejarah Barito Kuala dan Tapin',
            NULL,
            '959.8362 Sejarah Barito Kuala dan Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":75,"raw_title":"959.8362 Sejarah Barito Kuala dan Tapin"}]'::jsonb,
            75,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8363',
            'Sejarah Hulu Sungai Selatan dan sekitarnya',
            NULL,
            '959.8363 Sejarah Hulu Sungai Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Hulu Sungai Tengah dan Hulu Sungai Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.8363 Sejarah Hulu Sungai Selatan dan sekitarnya"}]'::jsonb,
            76,
            'Begitu juga sejarah Hulu Sungai Tengah dan Hulu Sungai Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8364',
            'Sejarah Tabalong dan Balangan',
            NULL,
            '959.8364 Sejarah Tabalong dan Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":76,"raw_title":"959.8364 Sejarah Tabalong dan Balangan"}]'::jsonb,
            76,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8365',
            'Sejarah Kotabaru dan Tanah Bumbu',
            NULL,
            '959.8365 Sejarah Kotabaru dan Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":77,"raw_title":"959.8365 Sejarah Kotabaru dan Tanah Bumbu"}]'::jsonb,
            77,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8381',
            'Sejarah Balikpapan dan sekitarnya',
            NULL,
            '959.8381 Sejarah Balikpapan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Paser dan Penajam Paser Utara."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.8381 Sejarah Balikpapan dan sekitarnya"}]'::jsonb,
            78,
            'Begitu juga sejarah Paser dan Penajam Paser Utara.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8382',
            'Sejarah Kutai Barat dan Mahakam Ulu',
            NULL,
            '959.8382 Sejarah Kutai Barat dan Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":78,"raw_title":"959.8382 Sejarah Kutai Barat dan Mahakam Ulu"}]'::jsonb,
            78,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8383',
            'Sejarah Samarinda dan sekitarnya',
            NULL,
            '959.8383 Sejarah Samarinda dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Kutai Kertanegara dan Bontang."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.8383 Sejarah Samarinda dan sekitarnya"}]'::jsonb,
            79,
            'Begitu juga sejarah Kutai Kertanegara dan Bontang.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8384',
            'Sejarah Kutai Timur dan Berau',
            NULL,
            '959.8384 Sejarah Kutai Timur dan Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":79,"raw_title":"959.8384 Sejarah Kutai Timur dan Berau"}]'::jsonb,
            79,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8391',
            'Sejarah Tarakan dan sekitarnya',
            NULL,
            '959.8391 Sejarah Tarakan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Bulungan dan Tana Tidung."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":80,"raw_title":"959.8391 Sejarah Tarakan dan sekitarnya"}]'::jsonb,
            80,
            'Begitu juga sejarah Bulungan dan Tana Tidung.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8392',
            'Sejarah Nunukan dan Malinau',
            NULL,
            '959.8392 Sejarah Nunukan dan Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":81,"raw_title":"959.8392 Sejarah Nunukan dan Malinau"}]'::jsonb,
            81,
            'Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8421',
            'Sejarah Kepulauan Sangihe dan Kepulauan Talaud',
            NULL,
            '959.8421 Sejarah Kepulauan Sangihe dan Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.8421 Sejarah Kepulauan Sangihe dan Kepulauan Talaud"}]'::jsonb,
            82,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '959.8422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '959.8422',
            'Sejarah Kepulauan Siau Tagulandang Biaro',
            NULL,
            '959.8422 Sejarah Kepulauan Siau Tagulandang Biaro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '959.842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Indonesia"},{"type":"note","text":"Begitu juga sejarah Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau Barat"},{"type":"note","text":"Utara, Siau Tengah, Tagulandang Selatan."},{"type":"note","text":"Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan."}]'::jsonb,
            '[{"file":"Kelas 959.8.pdf","page":82,"raw_title":"959.8422 Sejarah Kepulauan Siau Tagulandang Biaro"}]'::jsonb,
            82,
            'Begitu juga sejarah Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau Barat
Utara, Siau Tengah, Tagulandang Selatan.
Tambahkan notasi periode historis sejarah Indonesia 01 - 042 apabila diperlukan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [959.815 … 959.8422] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
