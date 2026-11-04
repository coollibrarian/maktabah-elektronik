-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.987 … 915.98472] (Bagian 11 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.987'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.987',
            'Geografi Timor Timur, Geografi Timor Leste',
            NULL,
            '915.987 Geografi Timor Timur, Geografi Timor Leste',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Geografi Timor Leste masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":8,"raw_title":"915.987 Geografi Timor Timur, Geografi Timor Leste"}]'::jsonb,
            8,
            'Geografi Timor Leste masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.988'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.988',
            'Geografi Irian Barat',
            NULL,
            '915.988 Geografi Irian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.988 Geografi Irian Barat"}]'::jsonb,
            175,
            'Keterangan: dalam Tabel 2 DDC 23 Papua mendapatkan notasi -951'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9804',
            'Perjalanan Wisata di Indonesia',
            NULL,
            '915.9804 Perjalanan Wisata di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata"},{"type":"note","text":"Tempat wisata/pariwisata di Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan Wilayah"},{"type":"note","text":"Indonesia untuk lokasi yang lebih rinci dan tambahkan dengan notasi -04."},{"type":"note","text":"Gunakan nomor 915.98104 - 915.98833204 untuk perjalanan wisata di pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia."},{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Indonesia masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi DDC Edisi 23 Schedule Volume 3 halaman 875: tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan"},{"type":"note","text":"Wilayah Indonesia untuk lokasi yang lebih rinci dan tambahkan dengan notasi -04."},{"type":"note","text":"Geografi dan Perjalanan Wisata di Sumatera"}]'::jsonb,
            '[{"file":"Kelas 910-919.pdf","page":7,"raw_title":"915.9804 Perjalanan Wisata di Indonesia"},{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.9804 Perjalanan Wisata di Indonesia"}]'::jsonb,
            7,
            'Tempat wisata/pariwisata di Indonesia masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Jadwal Volume 3 halaman 875: tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan Wilayah
Indonesia untuk lokasi yang lebih rinci dan tambahkan dengan notasi -04.
Gunakan nomor 915.98104 - 915.98833204 untuk perjalanan wisata di pulau, provinsi, kabupaten, dan kota-kota tertentu di Indonesia.
Tempat wisata/pariwisata Indonesia masuk ke kelas ini.
Berdasarkan instruksi DDC Edisi 23 Schedule Volume 3 halaman 875: tambahkan pada nomor dasar 91 dari Tabel 2 Perluasan
Wilayah Indonesia untuk lokasi yang lebih rinci dan tambahkan dengan notasi -04.
Geografi dan Perjalanan Wisata di Sumatera'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9811',
            'Geografi Aceh',
            NULL,
            '915.9811 Geografi Aceh',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Geografi Nanggroe Aceh Darussalam, geografi Daerah Istimewa Aceh masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.9811 Geografi Aceh"}]'::jsonb,
            1,
            'Geografi Nanggroe Aceh Darussalam, geografi Daerah Istimewa Aceh masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9812',
            'Geografi Sumatera Utara',
            NULL,
            '915.9812 Geografi Sumatera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":9,"raw_title":"915.9812 Geografi Sumatera Utara"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9813',
            'Geografi Sumatera Barat',
            NULL,
            '915.9813 Geografi Sumatera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.9813 Geografi Sumatera Barat"}]'::jsonb,
            21,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9814',
            'Geografi Riau dan Kepulauan Riau',
            NULL,
            '915.9814 Geografi Riau dan Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Kepulauan Riau saja; kelaskan di 915.98143"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.9814 Geografi Riau dan Kepulauan Riau"}]'::jsonb,
            28,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814
Jangan digunakan untuk geografi Kepulauan Riau saja; kelaskan di 915.98143'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9815'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9815',
            'Geografi Jambi',
            NULL,
            '915.9815 Geografi Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.9815 Geografi Jambi"}]'::jsonb,
            35,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9816'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9816',
            'Geografi Sumatera Selatan dan Bangka Belitung',
            NULL,
            '915.9816 Geografi Sumatera Selatan dan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja"},{"type":"note","text":"mendapatkan notasi -598196"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.9816 Geografi Sumatera Selatan dan Bangka Belitung"}]'::jsonb,
            40,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816 sedangkan untuk Kepulauan Bangka Belitung saja
mendapatkan notasi -598196'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9817'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9817',
            'Geografi Bengkulu',
            NULL,
            '915.9817 Geografi Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.9817 Geografi Bengkulu"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9818'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9818',
            'Geografi Lampung',
            NULL,
            '915.9818 Geografi Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.9818 Geografi Lampung"}]'::jsonb,
            52,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9822',
            'Geografi Jakarta',
            NULL,
            '915.9822 Geografi Jakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"geografi Daerah Khusus Ibu Kota Jakarta, geografi kawasan Jabodetabek (Jakarta, Bogor, Depok, Tangerang, Bekasi) masuk ke kelas"},{"type":"note","text":"ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Kabupaten Bogor; kelaskan di 915.982411 Jangan digunakan untuk geografi Kota Bogor; kelaskan di"},{"type":"exclusion_note","text":"915.982412 Jangan digunakan untuk geografi Kota Depok; kelaskan di 915.982413 Jangan digunakan untuk geografi Kabupaten"},{"type":"note","text":"Tangerang; kelaskan di 915.982321 Jangan digunakan untuk geografi Kota Tangerang; kelaskan di 915.982322 Jangan digunakan"},{"type":"note","text":"untuk geografi Kabupaten Bekasi; kelaskan di 915.982421 Jangan digunakan untuk geografi Kota Bekasi; kelaskan di 915.982422"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.9822 Geografi Jakarta"}]'::jsonb,
            58,
            'geografi Daerah Khusus Ibu Kota Jakarta, geografi kawasan Jabodetabek (Jakarta, Bogor, Depok, Tangerang, Bekasi) masuk ke kelas
ini
Jangan digunakan untuk geografi Kabupaten Bogor; kelaskan di 915.982411 Jangan digunakan untuk geografi Kota Bogor; kelaskan di
915.982412 Jangan digunakan untuk geografi Kota Depok; kelaskan di 915.982413 Jangan digunakan untuk geografi Kabupaten
Tangerang; kelaskan di 915.982321 Jangan digunakan untuk geografi Kota Tangerang; kelaskan di 915.982322 Jangan digunakan
untuk geografi Kabupaten Bekasi; kelaskan di 915.982421 Jangan digunakan untuk geografi Kota Bekasi; kelaskan di 915.982422'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9823',
            'Geografi Banten',
            NULL,
            '915.9823 Geografi Banten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.9823 Geografi Banten"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9824',
            'Geografi Jawa Barat',
            NULL,
            '915.9824 Geografi Jawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.9824 Geografi Jawa Barat"}]'::jsonb,
            64,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9826',
            'Geografi Jawa Tengah',
            NULL,
            '915.9826 Geografi Jawa Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":74,"raw_title":"915.9826 Geografi Jawa Tengah"}]'::jsonb,
            74,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9827',
            'Geografi Yogyakarta',
            NULL,
            '915.9827 Geografi Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"geografi Daerah Istimewa Yogyakarta masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":86,"raw_title":"915.9827 Geografi Yogyakarta"}]'::jsonb,
            86,
            'geografi Daerah Istimewa Yogyakarta masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9828',
            'Geografi Jawa Timur',
            NULL,
            '915.9828 Geografi Jawa Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.9828 Geografi Jawa Timur"}]'::jsonb,
            88,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9832',
            'Geografi Kalimantan Barat',
            NULL,
            '915.9832 Geografi Kalimantan Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.9832 Geografi Kalimantan Barat"}]'::jsonb,
            102,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9834',
            'Geografi Kalimantan Tengah',
            NULL,
            '915.9834 Geografi Kalimantan Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.9834 Geografi Kalimantan Tengah"}]'::jsonb,
            108,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9836'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9836',
            'Geografi Kalimantan Selatan',
            NULL,
            '915.9836 Geografi Kalimantan Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.9836 Geografi Kalimantan Selatan"}]'::jsonb,
            113,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9838'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9838',
            'Geografi Kalimantan Timur',
            NULL,
            '915.9838 Geografi Kalimantan Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.9838 Geografi Kalimantan Timur"}]'::jsonb,
            118,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9839'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9839',
            'Geografi Kalimantan Utara',
            NULL,
            '915.9839 Geografi Kalimantan Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":121,"raw_title":"915.9839 Geografi Kalimantan Utara"}]'::jsonb,
            121,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9842',
            'Geografi Sulawesi Utara',
            NULL,
            '915.9842 Geografi Sulawesi Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.9842 Geografi Sulawesi Utara"}]'::jsonb,
            124,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9843',
            'Geografi Gorontalo',
            NULL,
            '915.9843 Geografi Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.9843 Geografi Gorontalo"}]'::jsonb,
            129,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9844'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9844',
            'Geografi Sulawesi Tengah',
            NULL,
            '915.9844 Geografi Sulawesi Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.9844 Geografi Sulawesi Tengah"}]'::jsonb,
            131,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9846'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9846',
            'Geografi Sulawesi Barat',
            NULL,
            '915.9846 Geografi Sulawesi Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.9846 Geografi Sulawesi Barat"}]'::jsonb,
            136,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9847'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9847',
            'Geografi Sulawesi Selatan',
            NULL,
            '915.9847 Geografi Sulawesi Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.9847 Geografi Sulawesi Selatan"}]'::jsonb,
            138,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9848'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9848',
            'Geografi Sulawesi Tenggara',
            NULL,
            '915.9848 Geografi Sulawesi Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":147,"raw_title":"915.9848 Geografi Sulawesi Tenggara"}]'::jsonb,
            147,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9852',
            'Geografi Maluku',
            NULL,
            '915.9852 Geografi Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":153,"raw_title":"915.9852 Geografi Maluku"}]'::jsonb,
            153,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9854',
            'Geografi Maluku Utara',
            NULL,
            '915.9854 Geografi Maluku Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.985' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":157,"raw_title":"915.9854 Geografi Maluku Utara"}]'::jsonb,
            157,
            'Keterangan: dalam Tabel 2 DDC 23 Maluku Utara mendapatkan notasi - 59856'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9862',
            'Geografi Bali',
            NULL,
            '915.9862 Geografi Bali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":161,"raw_title":"915.9862 Geografi Bali"}]'::jsonb,
            161,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9865'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9865',
            'Geografi Nusa Tenggara Barat',
            NULL,
            '915.9865 Geografi Nusa Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":164,"raw_title":"915.9865 Geografi Nusa Tenggara Barat"}]'::jsonb,
            164,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9868'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9868',
            'Geografi Nusa Tenggara Timur',
            NULL,
            '915.9868 Geografi Nusa Tenggara Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.986' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":167,"raw_title":"915.9868 Geografi Nusa Tenggara Timur"}]'::jsonb,
            167,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9881',
            'Geografi Provinsi Papua',
            NULL,
            '915.9881 Geografi Provinsi Papua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":175,"raw_title":"915.9881 Geografi Provinsi Papua"}]'::jsonb,
            175,
            'Keterangan: dalam Tabel 2 DDC 23 Provinsi Papua mendapatkan notasi -9516'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.9883'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.9883',
            'Geografi Papua Barat',
            NULL,
            '915.9883 Geografi Papua Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.988' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512 geografi Bird''s Head Peninsula, geografi kawasan Kepala"},{"type":"note","text":"Burung masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":186,"raw_title":"915.9883 Geografi Papua Barat"}]'::jsonb,
            186,
            'Keterangan: dalam Tabel 2 DDC 23 Papua Barat mendapatkan notasi -9512 geografi Bird''s Head Peninsula, geografi kawasan Kepala
Burung masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98104'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98104',
            'Perjalanan Wisata di Sumatera',
            NULL,
            '915.98104 Perjalanan Wisata di Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.981' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Sumatera masuk ke kelas ini."},{"type":"note","text":"Geografi Aceh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.98104 Perjalanan Wisata di Sumatera"}]'::jsonb,
            1,
            'Tempat wisata/pariwisata Sumatera masuk ke kelas ini.
Geografi Aceh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98111',
            'Geografi Aceh Besar dan sekitarnya',
            NULL,
            '915.98111 Geografi Aceh Besar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banda Aceh, Sabang, Pidie, dan Pidie Jaya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.98111 Geografi Aceh Besar dan sekitarnya"}]'::jsonb,
            1,
            'Begitu juga geografi Banda Aceh, Sabang, Pidie, dan Pidie Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98112',
            'Geografi Aceh Barat dan sekitarnya',
            NULL,
            '915.98112 Geografi Aceh Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aceh Jaya, Simeuleu, dan Nagan Raya."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":2,"raw_title":"915.98112 Geografi Aceh Barat dan sekitarnya"}]'::jsonb,
            2,
            'Begitu juga geografi Aceh Jaya, Simeuleu, dan Nagan Raya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98113',
            'Geografi Aceh Tengah dan sekitarnya',
            NULL,
            '915.98113 Geografi Aceh Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bener Meriah dan Gayo Lues."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.98113 Geografi Aceh Tengah dan sekitarnya"}]'::jsonb,
            3,
            'Begitu juga geografi Bener Meriah dan Gayo Lues.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98114'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98114',
            'Geografi Aceh Utara dan sekitarnya',
            NULL,
            '915.98114 Geografi Aceh Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lhokseumawe dan Bireuen."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":3,"raw_title":"915.98114 Geografi Aceh Utara dan sekitarnya"}]'::jsonb,
            3,
            'Begitu juga geografi Lhokseumawe dan Bireuen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98115'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98115',
            'Geografi Aceh Tenggara',
            NULL,
            '915.98115 Geografi Aceh Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit"},{"type":"note","text":"Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.98115 Geografi Aceh Tenggara"}]'::jsonb,
            4,
            'Begitu juga geografi Lawe Alas, Lawe Sigala-Gala, Bambel, Babussalam, Badar, Babul Makmur, Darul Hasanah, Lawe Bulan, Bukit
Tusam, Semadam, Babul Rahmah, Ketambe, Deleng Pokhkisen, Lawe Sumur, Tanoh Alas, Leuser.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98116'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98116',
            'Geografi Aceh Selatan dan sekitarnya',
            NULL,
            '915.98116 Geografi Aceh Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Aceh Barat Daya, Aceh Singkil dan Subulussalam."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":4,"raw_title":"915.98116 Geografi Aceh Selatan dan sekitarnya"}]'::jsonb,
            4,
            'Begitu juga geografi Aceh Barat Daya, Aceh Singkil dan Subulussalam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98117'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98117',
            'Geografi Aceh Timur dan sekitarnya',
            NULL,
            '915.98117 Geografi Aceh Timur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Langsa dan Aceh Tamiang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":5,"raw_title":"915.98117 Geografi Aceh Timur dan sekitarnya"}]'::jsonb,
            5,
            'Begitu juga geografi Langsa dan Aceh Tamiang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98121',
            'Geografi Medan dan sekitarnya',
            NULL,
            '915.98121 Geografi Medan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Deli Serdang dan Serdang Bedagai."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.98121 Geografi Medan dan sekitarnya"}]'::jsonb,
            10,
            'Begitu juga geografi Deli Serdang dan Serdang Bedagai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98122',
            'Geografi Binjai dan Langkat',
            NULL,
            '915.98122 Geografi Binjai dan Langkat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.98122 Geografi Binjai dan Langkat"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98123',
            'Geografi Pematangsiantar dan sekitarnya',
            NULL,
            '915.98123 Geografi Pematangsiantar dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":10,"raw_title":"915.98123 Geografi Pematangsiantar dan sekitarnya"}]'::jsonb,
            10,
            'Begitu juga geografi Asahan, Simalungun, Tebing Tinggi, Tanjung Balai, dan Batu Bara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98124'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98124',
            'Geografi Tapanuli Tengah dan sekitarnya',
            NULL,
            '915.98124 Geografi Tapanuli Tengah dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":11,"raw_title":"915.98124 Geografi Tapanuli Tengah dan sekitarnya"}]'::jsonb,
            11,
            'Begitu juga geografi Tapanuli Utara, Tapanuli Selatan, Mandailing Natal, Sibolga, dan Humbang Hasundut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98125'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98125',
            'Geografi Samosir dan Toba Samosir',
            NULL,
            '915.98125 Geografi Samosir dan Toba Samosir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":12,"raw_title":"915.98125 Geografi Samosir dan Toba Samosir"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98126'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98126',
            'Geografi Labuhanbatu dan sekitarnya',
            NULL,
            '915.98126 Geografi Labuhanbatu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Labuhanbatu Selatan dan Labuhanbatu Utara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.98126 Geografi Labuhanbatu dan sekitarnya"}]'::jsonb,
            13,
            'Begitu juga geografi Labuhanbatu Selatan dan Labuhanbatu Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98127'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98127',
            'Geografi Padangsidempuan dan sekitarnya',
            NULL,
            '915.98127 Geografi Padangsidempuan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Padang Lawas dan Padang Lawas Utara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":13,"raw_title":"915.98127 Geografi Padangsidempuan dan sekitarnya"}]'::jsonb,
            13,
            'Begitu juga geografi Padang Lawas dan Padang Lawas Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98128'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98128',
            'Geografi Dairi dan sekitarnya',
            NULL,
            '915.98128 Geografi Dairi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pakpak Barat dan Karo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.98128 Geografi Dairi dan sekitarnya"}]'::jsonb,
            14,
            'Begitu juga geografi Pakpak Barat dan Karo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98129'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98129',
            'Geografi Nias dan sekitarnya',
            NULL,
            '915.98129 Geografi Nias dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":14,"raw_title":"915.98129 Geografi Nias dan sekitarnya"}]'::jsonb,
            14,
            'Begitu juga geografi Nias Utara, Nias Selatan, Nias Barat dan Gunung Sitoli.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98131',
            'Geografi Pesisir Selatan',
            NULL,
            '915.98131 Geografi Pesisir Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari"},{"type":"note","text":"Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.98131 Geografi Pesisir Selatan"}]'::jsonb,
            21,
            'Begitu juga geografi Pancung Soal, Ranah Pesisir, Lengayang, Batang Kapas, IV Jurai, Bayang, Koto XI Tarusan, Sutera, Linggo Sari
Baganti, Lunang, Basa Ampek Balai Tapan, IV Nagari Bayang Utara, Airpura, Ranah Ampek Hulu Tapan, Silaut'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98132',
            'Geografi Kabupaten Solok dan sekitarnya',
            NULL,
            '915.98132 Geografi Kabupaten Solok dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Solok, Solok Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":21,"raw_title":"915.98132 Geografi Kabupaten Solok dan sekitarnya"}]'::jsonb,
            21,
            'Begitu juga geografi Kota Solok, Solok Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98133',
            'Geografi Sijunjung dan sekitarnya',
            NULL,
            '915.98133 Geografi Sijunjung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dharmasraya dan Sawah Lunto"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.98133 Geografi Sijunjung dan sekitarnya"}]'::jsonb,
            22,
            'Begitu juga geografi Dharmasraya dan Sawah Lunto'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98134'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98134',
            'Geografi Tanah Datar dan Padang Panjang',
            NULL,
            '915.98134 Geografi Tanah Datar dan Padang Panjang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":22,"raw_title":"915.98134 Geografi Tanah Datar dan Padang Panjang"}]'::jsonb,
            22,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98135'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98135',
            'Geografi Padang Pariaman dan sekitarnya',
            NULL,
            '915.98135 Geografi Padang Pariaman dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kepulauan Mentawai dan Pariaman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.98135 Geografi Padang Pariaman dan sekitarnya"}]'::jsonb,
            23,
            'Begitu juga geografi Kepulauan Mentawai dan Pariaman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98136'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98136',
            'Geografi Pasaman dan Pasaman Barat',
            NULL,
            '915.98136 Geografi Pasaman dan Pasaman Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":23,"raw_title":"915.98136 Geografi Pasaman dan Pasaman Barat"}]'::jsonb,
            23,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98137'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98137',
            'Geografi Padang',
            NULL,
            '915.98137 Geografi Padang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk"},{"type":"note","text":"Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.98137 Geografi Padang"}]'::jsonb,
            24,
            'Begitu juga geografi Padang Selatan, Padang Timur, Padang Barat, Padang Utara, Bungus Teluk Kabung, Lubuk Begalung, Lubuk
Kilangan, Pauh, Kuranji, Nanggalo, Koto Tangah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98138'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98138',
            'Geografi Bukittinggi dan Agam',
            NULL,
            '915.98138 Geografi Bukittinggi dan Agam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.98138 Geografi Bukittinggi dan Agam"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98139'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98139',
            'Geografi Payakumbuh dan Limapuluh Kota',
            NULL,
            '915.98139 Geografi Payakumbuh dan Limapuluh Kota',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":24,"raw_title":"915.98139 Geografi Payakumbuh dan Limapuluh Kota"}]'::jsonb,
            24,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98141',
            'Geografi Riau',
            NULL,
            '915.98141 Geografi Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Kepulauan Riau saja; kelaskan di 915.98143"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":28,"raw_title":"915.98141 Geografi Riau"}]'::jsonb,
            28,
            'Keterangan: dalam Tabel 2 DDC 23 Riau mendapatkan notasi -59814
Jangan digunakan untuk geografi Kepulauan Riau saja; kelaskan di 915.98143'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98143',
            'Geografi Kepulauan Riau',
            NULL,
            '915.98143 Geografi Kepulauan Riau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":33,"raw_title":"915.98143 Geografi Kepulauan Riau"}]'::jsonb,
            33,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Riau mendapatkan notasi -598192'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98151',
            'Geografi Kerinci dan sekitarnya',
            NULL,
            '915.98151 Geografi Kerinci dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Penuh dan Merangin"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":35,"raw_title":"915.98151 Geografi Kerinci dan sekitarnya"}]'::jsonb,
            35,
            'Begitu juga geografi Sungai Penuh dan Merangin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98152',
            'Geografi Sarolangun dan Batanghari',
            NULL,
            '915.98152 Geografi Sarolangun dan Batanghari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.98152 Geografi Sarolangun dan Batanghari"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98153',
            'Geografi Bungo dan Tebo',
            NULL,
            '915.98153 Geografi Bungo dan Tebo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":36,"raw_title":"915.98153 Geografi Bungo dan Tebo"}]'::jsonb,
            36,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98154',
            'Geografi Kota Jambi dan Muaro Jambi',
            NULL,
            '915.98154 Geografi Kota Jambi dan Muaro Jambi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.98154 Geografi Kota Jambi dan Muaro Jambi"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98155'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98155',
            'Geografi Tanjung Jabung Barat dan Tanjung Jabung Timur',
            NULL,
            '915.98155 Geografi Tanjung Jabung Barat dan Tanjung Jabung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":37,"raw_title":"915.98155 Geografi Tanjung Jabung Barat dan Tanjung Jabung Timur"}]'::jsonb,
            37,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98161',
            'Geografi Sumatera Selatan',
            NULL,
            '915.98161 Geografi Sumatera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":40,"raw_title":"915.98161 Geografi Sumatera Selatan"}]'::jsonb,
            40,
            'Keterangan: dalam Tabel 2 DDC 23 Sumatera Selatan mendapatkan notasi -59816'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98163',
            'Geografi Kepulauan Bangka Belitung',
            NULL,
            '915.98163 Geografi Kepulauan Bangka Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196"},{"type":"note","text":"geografi Bangka saja atau geografi Belitung saja masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.98163 Geografi Kepulauan Bangka Belitung"}]'::jsonb,
            46,
            'Keterangan: dalam Tabel 2 DDC 23 Kepulauan Bangka Belitung mendapatkan notasi -598196
geografi Bangka saja atau geografi Belitung saja masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98171',
            'Geografi Bengkulu Utara dan sekitarnya',
            NULL,
            '915.98171 Geografi Bengkulu Utara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.98171 Geografi Bengkulu Utara dan sekitarnya"}]'::jsonb,
            49,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98172',
            'Geografi Kaur dan sekitarnya',
            NULL,
            '915.98172 Geografi Kaur dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bengkulu Selatan dan Seluma"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.98172 Geografi Kaur dan sekitarnya"}]'::jsonb,
            49,
            'Begitu juga geografi Bengkulu Selatan dan Seluma'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98173',
            'Geografi Kota Bengkulu dan sekitarnya',
            NULL,
            '915.98173 Geografi Kota Bengkulu dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kepahiang, Rejang Lebong, Lebong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.98173 Geografi Kota Bengkulu dan sekitarnya"}]'::jsonb,
            50,
            'Begitu juga geografi Kepahiang, Rejang Lebong, Lebong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98181',
            'Geografi Lampung Barat dan sekitarnya',
            NULL,
            '915.98181 Geografi Lampung Barat dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanggamus, Pringsewu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":52,"raw_title":"915.98181 Geografi Lampung Barat dan sekitarnya"}]'::jsonb,
            52,
            'Begitu juga geografi Tanggamus, Pringsewu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98182',
            'Geografi Lampung Utara dan Way Kanan',
            NULL,
            '915.98182 Geografi Lampung Utara dan Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.98182 Geografi Lampung Utara dan Way Kanan"}]'::jsonb,
            53,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98183',
            'Geografi Lampung Selatan dan sekitarnya',
            NULL,
            '915.98183 Geografi Lampung Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pesawaran, Bandar Lampung, dan Metro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.98183 Geografi Lampung Selatan dan sekitarnya"}]'::jsonb,
            53,
            'Begitu juga geografi Pesawaran, Bandar Lampung, dan Metro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98184'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98184',
            'Geografi Lampung Timur dan Lampung Tengah',
            NULL,
            '915.98184 Geografi Lampung Timur dan Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.98184 Geografi Lampung Timur dan Lampung Tengah"}]'::jsonb,
            54,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98185'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98185',
            'Geografi Tulang Bawang dan sekitarnya',
            NULL,
            '915.98185 Geografi Tulang Bawang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tulang Bawang Barat dan Mesuji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.98185 Geografi Tulang Bawang dan sekitarnya"}]'::jsonb,
            55,
            'Begitu juga geografi Tulang Bawang Barat dan Mesuji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98204',
            'Perjalanan Wisata di Jawa',
            NULL,
            '915.98204 Perjalanan Wisata di Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.982' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Jawa masuk ke kelas ini"},{"type":"note","text":"Geografi Jakarta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.98204 Perjalanan Wisata di Jawa"}]'::jsonb,
            58,
            'tempat wisata/pariwisata Jawa masuk ke kelas ini
Geografi Jakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98221',
            'Geografi Jakarta Pusat',
            NULL,
            '915.98221 Geografi Jakarta Pusat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98221 Geografi Jakarta Pusat"}]'::jsonb,
            59,
            'Begitu juga geografi Gambir, Sawah Besar, Kemayoran, Senen, Cempaka Putih, Menteng, Tanah Abang, Johar Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98222',
            'Geografi Jakarta Utara',
            NULL,
            '915.98222 Geografi Jakarta Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98222 Geografi Jakarta Utara"}]'::jsonb,
            59,
            'Begitu juga geografi Penjaringan, Tanjung Priok, Koja, Cilincing, Pademangan, Kelapa Gading'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98223',
            'Geografi Jakarta Barat',
            NULL,
            '915.98223 Geografi Jakarta Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98223 Geografi Jakarta Barat"}]'::jsonb,
            59,
            'Begitu juga geografi Cengkareng, Grogol Petamburan, Taman Sari, Tambora, Kebon Jeruk, Kalideres, Pal Merah, Kembangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98224',
            'Geografi Jakarta Selatan',
            NULL,
            '915.98224 Geografi Jakarta Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,"},{"type":"note","text":"Jagakarsa, Pesanggrahan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98224 Geografi Jakarta Selatan"}]'::jsonb,
            59,
            'Begitu juga geografi Tebet, Setiabudi, Mampang Prapatan, Pasar Minggu, Kebayoran Lama, Cilandak, Kebayoran Baru, Pancoran,
Jagakarsa, Pesanggrahan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98225'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98225',
            'Geografi Jakarta Timur',
            NULL,
            '915.98225 Geografi Jakarta Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98225 Geografi Jakarta Timur"}]'::jsonb,
            59,
            'Begitu juga geografi Matraman, Pulogadung, Jatinegara, Kramatjati, Pasar Rebo, Cakung, Duren Sawit, Makasar, Ciracas, Cipayung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98226'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98226',
            'Geografi Kepulauan Seribu',
            NULL,
            '915.98226 Geografi Kepulauan Seribu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kepulauan Seribu Utara dan Kepulauan Seribu Selatan"},{"type":"note","text":"Perjalanan Wisata di Jakarta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.98226 Geografi Kepulauan Seribu"}]'::jsonb,
            59,
            'Begitu juga geografi Kepulauan Seribu Utara dan Kepulauan Seribu Selatan
Perjalanan Wisata di Jakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98231',
            'Geografi Pandeglang dan Lebak',
            NULL,
            '915.98231 Geografi Pandeglang dan Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":60,"raw_title":"915.98231 Geografi Pandeglang dan Lebak"}]'::jsonb,
            60,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98232',
            'Geografi Kabupaten Tangerang dan sekitarnya',
            NULL,
            '915.98232 Geografi Kabupaten Tangerang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Tangerang dan Tangerang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.98232 Geografi Kabupaten Tangerang dan sekitarnya"}]'::jsonb,
            61,
            'Begitu juga geografi Kota Tangerang dan Tangerang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98233',
            'Geografi Serang dan sekitarnya',
            NULL,
            '915.98233 Geografi Serang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.98233 Geografi Serang dan sekitarnya"}]'::jsonb,
            61,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98241',
            'Geografi Kabupaten Bogor dan sekitarnya',
            NULL,
            '915.98241 Geografi Kabupaten Bogor dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.98241 Geografi Kabupaten Bogor dan sekitarnya"}]'::jsonb,
            64,
            'Begitu juga geografi Kota Bogor, Depok, Kabupaten Sukabumi, Kota Sukabumi, dan Cianjur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98242',
            'Geografi Kabupaten Bekasi dan sekitarnya',
            NULL,
            '915.98242 Geografi Kabupaten Bekasi dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Bekasi, Karawang, Purwakarta, dan Subang"},{"type":"note","text":"Begitu juga geografi Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan, Bojong,"},{"type":"note","text":"Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.98242 Geografi Kabupaten Bekasi dan sekitarnya"},{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.98242 Geografi Purwakarta"}]'::jsonb,
            65,
            'Begitu juga geografi Kota Bekasi, Karawang, Purwakarta, dan Subang
Begitu juga geografi Purwakarta, Campaka, Jatiluhur, Plered, Sukatani, Darangdan, Maniis, Tegalwaru, Wanayasa, Pasawahan, Bojong,
Babakancikao, Bungursari, Cibatu, Sukasari, Pondoksalam, Kiarapedes'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98243',
            'Geografi Kabupaten Bandung dan sekitarnya',
            NULL,
            '915.98243 Geografi Kabupaten Bandung dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Bandung, Bandung Barat, dan Cimahi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.98243 Geografi Kabupaten Bandung dan sekitarnya"}]'::jsonb,
            66,
            'Begitu juga geografi Kota Bandung, Bandung Barat, dan Cimahi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98244'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98244',
            'Geografi Garut dan Sekitarnya',
            NULL,
            '915.98244 Geografi Garut dan Sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.98244 Geografi Garut dan Sekitarnya"}]'::jsonb,
            66,
            'Begitu juga geografi Banjar, Ciamis, Sumedang, Tasikmalaya (Kabupaten), Tasikmalaya (Kota) dan Pangandaran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98245'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98245',
            'Geografi Kabupaten Cirebon dan sekitarnya',
            NULL,
            '915.98245 Geografi Kabupaten Cirebon dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Cirebon, Indramayu, Kuningan, dan Majalengka"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.98245 Geografi Kabupaten Cirebon dan sekitarnya"}]'::jsonb,
            68,
            'Begitu juga geografi Kota Cirebon, Indramayu, Kuningan, dan Majalengka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98261',
            'Geografi Kabupaten Tegal dan sekitarnya',
            NULL,
            '915.98261 Geografi Kabupaten Tegal dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Tegal, Brebes dan Pemalang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":74,"raw_title":"915.98261 Geografi Kabupaten Tegal dan sekitarnya"}]'::jsonb,
            74,
            'Begitu juga geografi Kota Tegal, Brebes dan Pemalang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98262',
            'Geografi Banyumas dan sekitarnya',
            NULL,
            '915.98262 Geografi Banyumas dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cilacap dan Purbalingga."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.98262 Geografi Banyumas dan sekitarnya"}]'::jsonb,
            75,
            'Begitu juga geografi Cilacap dan Purbalingga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98263'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98263',
            'Geografi Batang dan sekitarnya',
            NULL,
            '915.98263 Geografi Batang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.98263 Geografi Batang dan sekitarnya"}]'::jsonb,
            76,
            'Begitu juga geografi Pekalongan (Kabupaten), Pekalongan (Kota), Kendal, dan Banjarnegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98264'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98264',
            'Geografi Purworejo dan sekitarnya',
            NULL,
            '915.98264 Geografi Purworejo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.98264 Geografi Purworejo dan sekitarnya"}]'::jsonb,
            76,
            'Begitu juga geografi Kebumen, Wonosobo, Kabupaten Magelang, dan Kota Magelang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98265'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98265',
            'Geografi Kabupaten Semarang dan sekitarnya',
            NULL,
            '915.98265 Geografi Kabupaten Semarang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Semarang, Salatiga, dan Temanggung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.98265 Geografi Kabupaten Semarang dan sekitarnya"}]'::jsonb,
            77,
            'Begitu juga geografi Kota Semarang, Salatiga, dan Temanggung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98266'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98266',
            'Geografi Kudus dan sekitarnya',
            NULL,
            '915.98266 Geografi Kudus dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Demak, Jepara dan Pati."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.98266 Geografi Kudus dan sekitarnya"}]'::jsonb,
            78,
            'Begitu juga geografi Demak, Jepara dan Pati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98267'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98267',
            'Geografi Blora dan sekitarnya',
            NULL,
            '915.98267 Geografi Blora dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Grobogan dan Rembang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.98267 Geografi Blora dan sekitarnya"}]'::jsonb,
            79,
            'Begitu juga geografi Grobogan dan Rembang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98268'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98268',
            'Geografi Sragen dan sekitarnya',
            NULL,
            '915.98268 Geografi Sragen dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karanganyar dan Boyolali."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.98268 Geografi Sragen dan sekitarnya"}]'::jsonb,
            79,
            'Begitu juga geografi Karanganyar dan Boyolali.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98269'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98269',
            'Geografi Surakarta dan sekitarnya',
            NULL,
            '915.98269 Geografi Surakarta dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Klaten, Wonogiri dan Sukoharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.98269 Geografi Surakarta dan sekitarnya"}]'::jsonb,
            80,
            'Begitu juga geografi Klaten, Wonogiri dan Sukoharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98271'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98271',
            'Geografi Kulon Progo',
            NULL,
            '915.98271 Geografi Kulon Progo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh, Kalibawang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.98271 Geografi Kulon Progo"}]'::jsonb,
            87,
            'Begitu juga geografi Temon, Wates, Panjatan, Galur, Lendah, Sentolo, Pengasih, Kokap, Girimulyo, Nanggulan, Samigaluh, Kalibawang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98272'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98272',
            'Geografi Bantul',
            NULL,
            '915.98272 Geografi Bantul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,"},{"type":"note","text":"Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.98272 Geografi Bantul"}]'::jsonb,
            87,
            'Begitu juga geografi Srandakan, Sanden, Kretek, Pundong, Bambang Lipuro, Pandak, Pajangan, Bantul, Jetis, Imogiri, Dlingo,
Banguntapan, Pleret, Piyungan, Sewon, Kasihan, Sedayu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98273'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98273',
            'Geografi Gunung Kidul',
            NULL,
            '915.98273 Geografi Gunung Kidul',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,"},{"type":"note","text":"Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.98273 Geografi Gunung Kidul"}]'::jsonb,
            87,
            'Begitu juga geografi Wonosari, Nglipar, Playen, Patuk, Paliyan, Panggang, Tepus, Semanu, Karangmojo, Ponjong, Rongkop, Semin,
Ngawen, Gedangsari, Saptosari, Girisubo, Tanjungsari, Purwosari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98274'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98274',
            'Geografi Sleman',
            NULL,
            '915.98274 Geografi Sleman',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,"},{"type":"note","text":"Sleman, Tempel, Turi, Pakem, Cangkringan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.98274 Geografi Sleman"}]'::jsonb,
            87,
            'Begitu juga geografi Gamping, Godean, Moyudan, Minggir, Seyegan, Mlati, Depok, Berbah, Prambanan, Kalasan, Ngemplak, Ngaglik,
Sleman, Tempel, Turi, Pakem, Cangkringan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98275'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98275',
            'Geografi Kota Yogyakarta',
            NULL,
            '915.98275 Geografi Kota Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,"},{"type":"note","text":"Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede"},{"type":"note","text":"Perjalanan Wisata di Yogyakarta"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.98275 Geografi Kota Yogyakarta"}]'::jsonb,
            87,
            'Begitu juga geografi Tegalrejo, Jetis, Gondokusuman, Danurejan, Gedongtengen, Ngampilan, Wirobrajan, Mantrijeron, Kraton,
Gondomanan, Pakualaman, Mergangsan, Umbulharjo, Kotagede
Perjalanan Wisata di Yogyakarta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98281'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98281',
            'Geografi Ponorogo dan sekitarnya',
            NULL,
            '915.98281 Geografi Ponorogo dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pacitan, Trenggalek, dan Tulungagung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.98281 Geografi Ponorogo dan sekitarnya"}]'::jsonb,
            88,
            'Begitu juga geografi Pacitan, Trenggalek, dan Tulungagung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98282'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98282',
            'Geografi Kabupaten Malang dan sekitarnya',
            NULL,
            '915.98282 Geografi Kabupaten Malang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.98282 Geografi Kabupaten Malang dan sekitarnya"}]'::jsonb,
            89,
            'Begitu juga geografi Kota Malang, Kabupaten Blitar, Kota Blitar, Kabupaten Kediri, Kota Kediri, Batu, dan Lumajang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98283'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98283',
            'Geografi Kabupaten Madiun dan sekitarnya',
            NULL,
            '915.98283 Geografi Kabupaten Madiun dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Madiun, Ngawi, Nganjuk, dan Magetan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.98283 Geografi Kabupaten Madiun dan sekitarnya"}]'::jsonb,
            90,
            'Begitu juga geografi Kota Madiun, Ngawi, Nganjuk, dan Magetan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98284',
            'Geografi Bojonegoro dan sekitarnya',
            NULL,
            '915.98284 Geografi Bojonegoro dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bojonegoro, Tuban, dan Lamongan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.98284 Geografi Bojonegoro dan sekitarnya"}]'::jsonb,
            91,
            'Begitu juga geografi Bojonegoro, Tuban, dan Lamongan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98285',
            'Geografi Kabupaten Mojokerto dan sekitarnya',
            NULL,
            '915.98285 Geografi Kabupaten Mojokerto dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Mojokerto, Jombang, dan Gresik"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.98285 Geografi Kabupaten Mojokerto dan sekitarnya"}]'::jsonb,
            92,
            'Begitu juga geografi Kota Mojokerto, Jombang, dan Gresik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98286'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98286',
            'Geografi Surabaya dan sekitarnya',
            NULL,
            '915.98286 Geografi Surabaya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan"},{"type":"note","text":"Begitu juga geografi kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Gresik; kelaskan di 915.982854"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Bangkalan; kelaskan di 915.982891"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Kabupaten Mojokerto; kelaskan di 915.982851"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Kota Mojokerto; kelaskan di 915.982852"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Sidoarjo; kelaskan di 915.982862"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Lamongan; kelaskan di 915.982843"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.98286 Geografi Surabaya dan sekitarnya"}]'::jsonb,
            92,
            'Begitu juga geografi Sidoarjo, Kabupaten Pasuruan, dan Kota Pasuruan
Begitu juga geografi kawasan Gerbangkertasusila (Gresik, Bangkalan, Mojokerto, Surabaya, Sidoarjo, Lamongan)
Jangan digunakan untuk geografi Gresik; kelaskan di 915.982854
Jangan digunakan untuk geografi Bangkalan; kelaskan di 915.982891
Jangan digunakan untuk geografi Kabupaten Mojokerto; kelaskan di 915.982851
Jangan digunakan untuk geografi Kota Mojokerto; kelaskan di 915.982852
Jangan digunakan untuk geografi Sidoarjo; kelaskan di 915.982862
Jangan digunakan untuk geografi Lamongan; kelaskan di 915.982843'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98287'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98287',
            'Geografi Bondowoso dan sekitarnya',
            NULL,
            '915.98287 Geografi Bondowoso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.98287 Geografi Bondowoso dan sekitarnya"}]'::jsonb,
            93,
            'Begitu juga geografi Situbondo, Kabupaten Probolinggo, dan Kota Probolinggo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98288'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98288',
            'Geografi Jember dan Banyuwangi',
            NULL,
            '915.98288 Geografi Jember dan Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.98288 Geografi Jember dan Banyuwangi"}]'::jsonb,
            94,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98289'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98289',
            'Geografi Madura',
            NULL,
            '915.98289 Geografi Madura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bangkalan, Sampang, Pamekasan, dan Sumenep"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.98289 Geografi Madura"}]'::jsonb,
            94,
            'Begitu juga geografi Bangkalan, Sampang, Pamekasan, dan Sumenep'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98304',
            'Perjalanan Wisata di Kalimantan',
            NULL,
            '915.98304 Perjalanan Wisata di Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.983' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan masuk ke kelas ini"},{"type":"note","text":"Geografi Kalimantan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.98304 Perjalanan Wisata di Kalimantan"}]'::jsonb,
            102,
            'tempat wisata/pariwisata Kalimantan masuk ke kelas ini
Geografi Kalimantan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98321',
            'Geografi Sambas dan Singkawang',
            NULL,
            '915.98321 Geografi Sambas dan Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.98321 Geografi Sambas dan Singkawang"}]'::jsonb,
            102,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98322',
            'Geografi Bengkayang dan Landak',
            NULL,
            '915.98322 Geografi Bengkayang dan Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.98322 Geografi Bengkayang dan Landak"}]'::jsonb,
            103,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98323',
            'Geografi Pontianak dan sekitarnya',
            NULL,
            '915.98323 Geografi Pontianak dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Pontianak dan Kubu Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.98323 Geografi Pontianak dan sekitarnya"}]'::jsonb,
            103,
            'Begitu juga geografi Kota Pontianak dan Kubu Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98324',
            'Geografi Ketapang dan sekitarnya',
            NULL,
            '915.98324 Geografi Ketapang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kayong Utara dan Melawi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.98324 Geografi Ketapang dan sekitarnya"}]'::jsonb,
            104,
            'Begitu juga geografi Kayong Utara dan Melawi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98325',
            'Geografi Sanggau dan Sekadau',
            NULL,
            '915.98325 Geografi Sanggau dan Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.98325 Geografi Sanggau dan Sekadau"}]'::jsonb,
            104,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98326'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98326',
            'Geografi Sintang dan Kapuas Hulu',
            NULL,
            '915.98326 Geografi Sintang dan Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.98326 Geografi Sintang dan Kapuas Hulu"}]'::jsonb,
            104,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98341'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98341',
            'Geografi Sukamara dan sekitarnya',
            NULL,
            '915.98341 Geografi Sukamara dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kotawaringin Barat dan Lamandau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.98341 Geografi Sukamara dan sekitarnya"}]'::jsonb,
            108,
            'Begitu juga geografi Kotawaringin Barat dan Lamandau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98342'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98342',
            'Geografi Seruyan dan Kotawaringin Timur',
            NULL,
            '915.98342 Geografi Seruyan dan Kotawaringin Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.98342 Geografi Seruyan dan Kotawaringin Timur"}]'::jsonb,
            108,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98343'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98343',
            'Geografi Katingan dan Gunung Mas',
            NULL,
            '915.98343 Geografi Katingan dan Gunung Mas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.98343 Geografi Katingan dan Gunung Mas"}]'::jsonb,
            109,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98344'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98344',
            'Geografi Palangka Raya dan sekitarnya',
            NULL,
            '915.98344 Geografi Palangka Raya dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pulang Pisau dan Kapuas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.98344 Geografi Palangka Raya dan sekitarnya"}]'::jsonb,
            109,
            'Begitu juga geografi Pulang Pisau dan Kapuas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98345'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98345',
            'Geografi Barito Selatan dan sekitarnya',
            NULL,
            '915.98345 Geografi Barito Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Barito Timur, Barito Utara dan Murung Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":109,"raw_title":"915.98345 Geografi Barito Selatan dan sekitarnya"}]'::jsonb,
            109,
            'Begitu juga geografi Barito Timur, Barito Utara dan Murung Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98361'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98361',
            'Geografi Banjarmasin dan sekitarnya',
            NULL,
            '915.98361 Geografi Banjarmasin dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanah Laut, Banjar Baru, dan Banjar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.98361 Geografi Banjarmasin dan sekitarnya"}]'::jsonb,
            113,
            'Begitu juga geografi Tanah Laut, Banjar Baru, dan Banjar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98362'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98362',
            'Geografi Barito Kuala dan Tapin',
            NULL,
            '915.98362 Geografi Barito Kuala dan Tapin',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":113,"raw_title":"915.98362 Geografi Barito Kuala dan Tapin"}]'::jsonb,
            113,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98363'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98363',
            'Geografi Hulu Sungai Selatan dan sekitarnya',
            NULL,
            '915.98363 Geografi Hulu Sungai Selatan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Hulu Sungai Tengah dan Hulu Sungai Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.98363 Geografi Hulu Sungai Selatan dan sekitarnya"}]'::jsonb,
            114,
            'Begitu juga geografi Hulu Sungai Tengah dan Hulu Sungai Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98364'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98364',
            'Geografi Tabalong dan Balangan',
            NULL,
            '915.98364 Geografi Tabalong dan Balangan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":114,"raw_title":"915.98364 Geografi Tabalong dan Balangan"}]'::jsonb,
            114,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98365'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98365',
            'Geografi Kotabaru dan Tanah Bumbu',
            NULL,
            '915.98365 Geografi Kotabaru dan Tanah Bumbu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9836' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":115,"raw_title":"915.98365 Geografi Kotabaru dan Tanah Bumbu"}]'::jsonb,
            115,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98381'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98381',
            'Geografi Balikpapan dan sekitarnya',
            NULL,
            '915.98381 Geografi Balikpapan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Paser dan Penajam Paser Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.98381 Geografi Balikpapan dan sekitarnya"}]'::jsonb,
            118,
            'Begitu juga geografi Paser dan Penajam Paser Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98382'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98382',
            'Geografi Kutai Barat dan Mahakam Ulu',
            NULL,
            '915.98382 Geografi Kutai Barat dan Mahakam Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":118,"raw_title":"915.98382 Geografi Kutai Barat dan Mahakam Ulu"}]'::jsonb,
            118,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98383'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98383',
            'Geografi Samarinda dan sekitarnya',
            NULL,
            '915.98383 Geografi Samarinda dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kutai Kertanegara dan Bontang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.98383 Geografi Samarinda dan sekitarnya"}]'::jsonb,
            119,
            'Begitu juga geografi Kutai Kertanegara dan Bontang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98384'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98384',
            'Geografi Kutai Timur dan Berau',
            NULL,
            '915.98384 Geografi Kutai Timur dan Berau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9838' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":119,"raw_title":"915.98384 Geografi Kutai Timur dan Berau"}]'::jsonb,
            119,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98391'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98391',
            'Geografi Tarakan dan sekitarnya',
            NULL,
            '915.98391 Geografi Tarakan dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bulungan dan Tana Tidung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.98391 Geografi Tarakan dan sekitarnya"}]'::jsonb,
            122,
            'Begitu juga geografi Bulungan dan Tana Tidung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98392'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98392',
            'Geografi Nunukan dan Malinau',
            NULL,
            '915.98392 Geografi Nunukan dan Malinau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9839' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":122,"raw_title":"915.98392 Geografi Nunukan dan Malinau"}]'::jsonb,
            122,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98404',
            'Perjalanan Wisata di Sulawesi',
            NULL,
            '915.98404 Perjalanan Wisata di Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.984' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Sulawesi masuk ke kelas ini"},{"type":"note","text":"Geografi Sulawesi Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.98404 Perjalanan Wisata di Sulawesi"}]'::jsonb,
            123,
            'tempat wisata/pariwisata Sulawesi masuk ke kelas ini
Geografi Sulawesi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98421',
            'Geografi Kepulauan Sangihe dan Kepulauan Talaud',
            NULL,
            '915.98421 Geografi Kepulauan Sangihe dan Kepulauan Talaud',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.98421 Geografi Kepulauan Sangihe dan Kepulauan Talaud"}]'::jsonb,
            124,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98422',
            'Geografi Kepulauan Siau Tagulandang Biaro',
            NULL,
            '915.98422 Geografi Kepulauan Siau Tagulandang Biaro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau"},{"type":"note","text":"Barat Utara, Siau Tengah, Tagulandang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.98422 Geografi Kepulauan Siau Tagulandang Biaro"}]'::jsonb,
            124,
            'Begitu juga geografi Siau Timur, Siau Barat, Tagulandang, Siau Timur Selatan, Siau Barat Selatan, Tagulandang Utara, Biaro, Siau
Barat Utara, Siau Tengah, Tagulandang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98423',
            'Geografi Minahasa Utara dan Bitung',
            NULL,
            '915.98423 Geografi Minahasa Utara dan Bitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":124,"raw_title":"915.98423 Geografi Minahasa Utara dan Bitung"}]'::jsonb,
            124,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98424'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98424',
            'Geografi Manado dan Tomohon',
            NULL,
            '915.98424 Geografi Manado dan Tomohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.98424 Geografi Manado dan Tomohon"}]'::jsonb,
            125,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98425',
            'Geografi Minahasa dan sekitarnya',
            NULL,
            '915.98425 Geografi Minahasa dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Minahasa Selatan dan Minahasa Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.98425 Geografi Minahasa dan sekitarnya"}]'::jsonb,
            125,
            'Begitu juga geografi Minahasa Selatan dan Minahasa Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98426'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98426',
            'Geografi Bolaang Mongondow dan sekitarnya',
            NULL,
            '915.98426 Geografi Bolaang Mongondow dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":125,"raw_title":"915.98426 Geografi Bolaang Mongondow dan sekitarnya"}]'::jsonb,
            125,
            'Begitu juga geografi Bolaang Mongondow Utara, Bolaang Mongondow Timur, dan Bolaang Mongondow Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98427'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98427',
            'Geografi Kotamobagu',
            NULL,
            '915.98427 Geografi Kotamobagu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9842' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat"},{"type":"note","text":"Perjalanan Wisata di Sulawesi Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":126,"raw_title":"915.98427 Geografi Kotamobagu"}]'::jsonb,
            126,
            'Begitu juga geografi Kotamobagu Utara, Kotamobagu Timur, Kotamobagu Selatan, Kotamobagu Barat
Perjalanan Wisata di Sulawesi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98431',
            'Geografi Bone Bolango dan Kota Gorontalo',
            NULL,
            '915.98431 Geografi Bone Bolango dan Kota Gorontalo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.98431 Geografi Bone Bolango dan Kota Gorontalo"}]'::jsonb,
            129,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98432',
            'Geografi Kabupaten Gorontalo dan Gorontalo Utara',
            NULL,
            '915.98432 Geografi Kabupaten Gorontalo dan Gorontalo Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":129,"raw_title":"915.98432 Geografi Kabupaten Gorontalo dan Gorontalo Utara"}]'::jsonb,
            129,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98433',
            'Geografi Boalemo dan Pohuwato',
            NULL,
            '915.98433 Geografi Boalemo dan Pohuwato',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9843' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":130,"raw_title":"915.98433 Geografi Boalemo dan Pohuwato"}]'::jsonb,
            130,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98441',
            'Geografi Buol dan Toli Toli',
            NULL,
            '915.98441 Geografi Buol dan Toli Toli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":131,"raw_title":"915.98441 Geografi Buol dan Toli Toli"}]'::jsonb,
            131,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98442',
            'Geografi Parigi Moutong dan Donggala',
            NULL,
            '915.98442 Geografi Parigi Moutong dan Donggala',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.98442 Geografi Parigi Moutong dan Donggala"}]'::jsonb,
            132,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98443',
            'Geografi Palu dan Sigi',
            NULL,
            '915.98443 Geografi Palu dan Sigi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.98443 Geografi Palu dan Sigi"}]'::jsonb,
            132,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98444',
            'Geografi Poso dan sekitarnya',
            NULL,
            '915.98444 Geografi Poso dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Morowali dan Morowali Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":132,"raw_title":"915.98444 Geografi Poso dan sekitarnya"}]'::jsonb,
            132,
            'Begitu juga geografi Morowali dan Morowali Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98445',
            'Geografi Banggai dan sekitarnya',
            NULL,
            '915.98445 Geografi Banggai dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9844' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banggai Kepulauan, Banggai Laut dan Tojo Una-Una"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":133,"raw_title":"915.98445 Geografi Banggai dan sekitarnya"}]'::jsonb,
            133,
            'Begitu juga geografi Banggai Kepulauan, Banggai Laut dan Tojo Una-Una'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98461'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98461',
            'Geografi Mamuju Utara dan Mamuju',
            NULL,
            '915.98461 Geografi Mamuju Utara dan Mamuju',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.98461 Geografi Mamuju Utara dan Mamuju"}]'::jsonb,
            136,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98462'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98462',
            'Geografi Mamasa dan Mamuju Tengah',
            NULL,
            '915.98462 Geografi Mamasa dan Mamuju Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":136,"raw_title":"915.98462 Geografi Mamasa dan Mamuju Tengah"}]'::jsonb,
            136,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98463'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98463',
            'Geografi Majene dan Polewali Mandar',
            NULL,
            '915.98463 Geografi Majene dan Polewali Mandar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9846' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":137,"raw_title":"915.98463 Geografi Majene dan Polewali Mandar"}]'::jsonb,
            137,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98471'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98471',
            'Geografi Luwu Utara dan Luwu Timur',
            NULL,
            '915.98471 Geografi Luwu Utara dan Luwu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":138,"raw_title":"915.98471 Geografi Luwu Utara dan Luwu Timur"}]'::jsonb,
            138,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.98472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.98472',
            'Geografi Luwu dan Palopo',
            NULL,
            '915.98472 Geografi Luwu dan Palopo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9847' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":139,"raw_title":"915.98472 Geografi Luwu dan Palopo"}]'::jsonb,
            139,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.987 … 915.98472] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
