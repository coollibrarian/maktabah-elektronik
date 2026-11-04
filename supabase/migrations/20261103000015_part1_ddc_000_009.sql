-- ====================================================================
-- Maktabah Elektronik — Bagian 1 (Entri 1-228)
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

    -- 3. Impor Baris demi Baris
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '002'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '002',
            'Buku',
            'The Book',
            '002 The Book/Buku',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini karya interdisipliner tentang buku-buku"},{"type":"inclusion_note","text":"Termasuk deskripsi buku"},{"type":"see_also","text":"Lihat juga 022.4 untuk rak buku perpustakaan"},{"type":"see_also","text":"Lihat juga 025.31 untuk katalog buku perpustakaan"},{"type":"see_also","text":"Lihat juga 025.428 untuk penempatan buku di rak perpustakaan"},{"type":"see_also","text":"Lihat juga 025.7 untuk label buku perpustakaan"},{"type":"see_also","text":"Lihat juga 027.3 untuk penyewaan buku"},{"type":"see_also","text":"Lihat juga 028.1 untuk tinjauan buku ditinjau dari perpustakaan dan ilmu informasi"},{"type":"see_also","text":"Lihat juga 030 untuk buku tahunan umum"},{"type":"see_also","text":"Lihat juga 070.17 untuk media cetak"},{"type":"see_also","text":"Lihat juga 070.5 untuk penerbit buku, klub buku"},{"type":"see_also","text":"Lihat juga 090 untuk buku-buku langka"},{"type":"see_also","text":"Lihat juga 092 untuk buku-buku blok"},{"type":"see_also","text":"Lihat juga 093 untuk buku-buku yang dibuat sebelum tahun 1501"},{"type":"see_also","text":"Lihat juga 094 untuk buku-buku tercetak"},{"type":"see_also","text":"Lihat juga 094.4 untuk buku edisi spesial"},{"type":"see_also","text":"Lihat juga 095 untuk buku-buku berjilid khusus"},{"type":"see_also","text":"Lihat juga 096 dan 097 untuk buku-buku istimewa"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":2,"raw_title":"002 The Book/Buku"}]'::jsonb,
            2,
            'Kelaskan di sini karya interdisipliner tentang buku-buku
Termasuk deskripsi buku
Lihat juga 022.4 untuk rak buku perpustakaan
Lihat juga 025.31 untuk katalog buku perpustakaan
Lihat juga 025.428 untuk penempatan buku di rak perpustakaan
Lihat juga 025.7 untuk label buku perpustakaan
Lihat juga 027.3 untuk penyewaan buku
Lihat juga 028.1 untuk tinjauan buku ditinjau dari perpustakaan dan ilmu informasi
Lihat juga 030 untuk buku tahunan umum
Lihat juga 070.17 untuk media cetak
Lihat juga 070.5 untuk penerbit buku, klub buku
Lihat juga 090 untuk buku-buku langka
Lihat juga 092 untuk buku-buku blok
Lihat juga 093 untuk buku-buku yang dibuat sebelum tahun 1501
Lihat juga 094 untuk buku-buku tercetak
Lihat juga 094.4 untuk buku edisi spesial
Lihat juga 095 untuk buku-buku berjilid khusus
Lihat juga 096 dan 097 untuk buku-buku istimewa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003',
            'Sistem-sistem, Riset Operasi',
            'Systems, Operation Research',
            '003 Systems, Operation Research/Sistem-sistem, Riset Operasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini teori sistem, sistem analisis, sistem analis, model, teknik simulasi"},{"type":"see_also","text":"Lihat juga 001.42 untuk metode riset"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003 Systems, Operation Research/Sistem-sistem, Riset Operasi"}]'::jsonb,
            4,
            'Sytems (Sistem)
Kelaskan di sini teori sistem, sistem analisis, sistem analis, model, teknik simulasi
Lihat juga 001.42 untuk metode riset'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004',
            'Pemrosesan Data, Ilmu Komputer, Teknologi Informasi, Teknik Informatika',
            'Data Processing, Computer',
            '004 Data Processing, Computer/Pemrosesan Data, Ilmu Komputer, Teknologi Informasi, Teknik Informatika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini seleksi dan penggunaan perangkat keras/hardware komputer, karya komprehensif tentang perangkat keras dan program-program"},{"type":"note","text":"dalam pengolahan data elektronis, central processing unit/CPU"},{"type":"inclusion_note","text":"Termasuk teknik informatika komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":5,"raw_title":"004 Data Processing, Computer/Pemrosesan Data, Ilmu Komputer, Teknologi Informasi, Teknik Informatika"}]'::jsonb,
            5,
            'Sytems (Sistem)
Kelaskan di sini seleksi dan penggunaan perangkat keras/hardware komputer, karya komprehensif tentang perangkat keras dan program-program
dalam pengolahan data elektronis, central processing unit/CPU
Termasuk teknik informatika komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005',
            'Pemrograman Komputer, Program Komputer, Data Komputer',
            'Computer Programming, Programs, Data',
            '005 Computer Programming, Programs, Data/Pemrograman Komputer, Program Komputer, Data Komputer',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"inclusion_note","text":"Termasuk compatibility software/kompatibilitas perangkat lunak, portability software/portabilitas perangkat lunak, reability software/keandalan"},{"type":"note","text":"perangkat lunak, reusability software/penggunaan ulang perangkat lunak"},{"type":"exclusion_note","text":"Jangan gunakan untuk software/perangkat lunak; kelaskan di nomor 005.3"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"005 Computer Programming, Programs, Data/Pemrograman Komputer, Program Komputer, Data Komputer"}]'::jsonb,
            13,
            'Sytems (Sistem)
Termasuk compatibility software/kompatibilitas perangkat lunak, portability software/portabilitas perangkat lunak, reability software/keandalan
perangkat lunak, reusability software/penggunaan ulang perangkat lunak
Jangan gunakan untuk software/perangkat lunak; kelaskan di nomor 005.3'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006',
            'Metode Komputer Khusus',
            'Special Computer Methods',
            '006 Special Computer Methods/Metode Komputer Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006 Special Computer Methods/Metode Komputer Khusus"}]'::jsonb,
            24,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '007'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '007',
            'Tidak Digunakan',
            'Unassigned',
            '007 Unassigned/Tidak Digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"007 Unassigned/Tidak Digunakan"}]'::jsonb,
            27,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '008'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '008',
            'Tidak Digunakan',
            'Unassigned',
            '008 Unassigned/Tidak Digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"008 Unassigned/Tidak Digunakan"}]'::jsonb,
            27,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '009'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '009',
            'Tidak Digunakan',
            'Unassigned',
            '009 Unassigned/Tidak Digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":28,"raw_title":"009 Unassigned/Tidak Digunakan"}]'::jsonb,
            28,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010',
            'Bibliografi',
            NULL,
            '010 Bibliografi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010 Bibliografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011',
            'Bibliografi dan Katalog',
            NULL,
            '011 Bibliografi dan Katalog',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"011 Bibliografi dan Katalog"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '012'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '012',
            'Bibliografi Karya-karya Perorangan, Katalog Karya-karya Perorangan',
            NULL,
            '012 Bibliografi Karya-karya Perorangan, Katalog Karya-karya Perorangan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Biobibliografi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"012 Bibliografi Karya-karya Perorangan, Katalog Karya-karya Perorangan"}]'::jsonb,
            3,
            'Biobibliografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '013'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '013',
            'Tidak digunakan',
            NULL,
            '013 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"013 Tidak digunakan"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '014'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '014',
            'Bibliografi Karya-karya Anonim dan Pseudonim, Katalog Karya-Karya Anonim dan Pseudonim',
            NULL,
            '014 Bibliografi Karya-karya Anonim dan Pseudonim, Katalog Karya-Karya Anonim dan Pseudonim',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Tambahkan pada nomor dasar 014 dengan mengikuti angka 03 dalam 031-039."},{"type":"example","text":"Contoh: bibliografi anonim di Rusia 014.71 (bukan 014.0371)."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"014 Bibliografi Karya-karya Anonim dan Pseudonim, Katalog Karya-Karya Anonim dan Pseudonim"}]'::jsonb,
            4,
            'Tambahkan pada nomor dasar 014 dengan mengikuti angka 03 dalam 031-039.
Contoh: bibliografi anonim di Rusia 014.71 (bukan 014.0371).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '015'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '015',
            'Bibliografi Karya-karya dari Wilayah-wilayah Tertentu, Katalog Karya-karya dari Wilayah-wilayah Tertentu',
            NULL,
            '015 Bibliografi Karya-karya dari Wilayah-wilayah Tertentu, Katalog Karya-karya dari Wilayah-wilayah Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi dan katalog dari pengarang yang tinggal di negara, wilayah, atau benua tertentu masuk ke kelas ini."},{"type":"note","text":"Katalog penerbit dari negara, wilayah, atau benua tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 015 dari Tabel 2 ."},{"type":"example","text":"Contoh: bibliografi di Jepang 015.52, katalog penerbit Indonesia 015.598."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"015 Bibliografi Karya-karya dari Wilayah-wilayah Tertentu, Katalog Karya-karya dari Wilayah-wilayah Tertentu"}]'::jsonb,
            4,
            'Bibliografi dan katalog dari pengarang yang tinggal di negara, wilayah, atau benua tertentu masuk ke kelas ini.
Katalog penerbit dari negara, wilayah, atau benua tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 015 dari Tabel 2 .
Contoh: bibliografi di Jepang 015.52, katalog penerbit Indonesia 015.598.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '016'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '016',
            'Bibliografi Subjek Tertentu, Katalog Subjek Tertentu, Indeks Subjek Tertentu',
            NULL,
            '016 Bibliografi Subjek Tertentu, Katalog Subjek Tertentu, Indeks Subjek Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Buku pegangan, manual, buku panduan masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 016 notasi 001 - 999."},{"type":"example","text":"Contoh: bibliografi perangkat lunak komputer 016.0053, katalog filsafat 016.1, bibliografi matriks/bibliometrik 016.5129434, indeks"},{"type":"note","text":"olahraga 016.796, dan lain-lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":4,"raw_title":"016 Bibliografi Subjek Tertentu, Katalog Subjek Tertentu, Indeks Subjek Tertentu"}]'::jsonb,
            4,
            'Buku pegangan, manual, buku panduan masuk ke kelas ini.
Tambahkan pada nomor dasar 016 notasi 001 - 999.
Contoh: bibliografi perangkat lunak komputer 016.0053, katalog filsafat 016.1, bibliografi matriks/bibliometrik 016.5129434, indeks
olahraga 016.796, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '017'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '017',
            'Bibliografi dari Koleksi Tertentu, Katalog dari Koleksi Tertentu',
            NULL,
            '017 Bibliografi dari Koleksi Tertentu, Katalog dari Koleksi Tertentu',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi dan katalog yang dibuat untuk dijual masuk ke kelas ini."},{"type":"note","text":"Begitu juga katalog bentuk kamus."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"017 Bibliografi dari Koleksi Tertentu, Katalog dari Koleksi Tertentu"}]'::jsonb,
            5,
            'Bibliografi dan katalog yang dibuat untuk dijual masuk ke kelas ini.
Begitu juga katalog bentuk kamus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '018'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '018',
            'Tidak digunakan',
            NULL,
            '018 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"018 Tidak digunakan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '019'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '019',
            'Tidak digunakan',
            NULL,
            '019 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"019 Tidak digunakan"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020',
            'Perpustakaan dan Ilmu Informasi',
            NULL,
            '020 Perpustakaan dan Ilmu Informasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Ilmu perpustakaan, ilmu kepustakawanan masuk ke kelas ini."},{"type":"note","text":"Begitu juga ilmu arsip, ilmu kearsipan."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang perpustakaan, karya komprehensif tentang lembaga arsip, karya komprehensif"},{"type":"note","text":"tentang pusat informasi; kelaskan di 027."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020 Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Ilmu perpustakaan, ilmu kepustakawanan masuk ke kelas ini.
Begitu juga ilmu arsip, ilmu kearsipan.
Jangan digunakan untuk karya komprehensif tentang perpustakaan, karya komprehensif tentang lembaga arsip, karya komprehensif
tentang pusat informasi; kelaskan di 027.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '021',
            'Hubungan Perpustakaan, Arsip dan Kearsipan, Pusat Informasi',
            NULL,
            '021 Hubungan Perpustakaan, Arsip dan Kearsipan, Pusat Informasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Hubungan antara perpustakaan, kearsipan, dan pusat informasi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":3,"raw_title":"021 Hubungan Perpustakaan, Arsip dan Kearsipan, Pusat Informasi"}]'::jsonb,
            3,
            'Hubungan antara perpustakaan, kearsipan, dan pusat informasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '022',
            'Administrasi Fisik Perpustakaan, Manajemen Gedung dan Bangunan Perpustakaan',
            NULL,
            '022 Administrasi Fisik Perpustakaan, Manajemen Gedung dan Bangunan Perpustakaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Perawatan bangunan fisik perpustakaan masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang manajemen perpustakaan; kelaskan di 025.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":4,"raw_title":"022 Administrasi Fisik Perpustakaan, Manajemen Gedung dan Bangunan Perpustakaan"}]'::jsonb,
            4,
            'Perawatan bangunan fisik perpustakaan masuk ke kelas ini.
Jangan digunakan untuk karya komprehensif tentang manajemen perpustakaan; kelaskan di 025.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '023',
            'Manajemen Personalia Perpustakaan, Manajemen Sumber Daya Manusia Perpustakaan',
            NULL,
            '023 Manajemen Personalia Perpustakaan, Manajemen Sumber Daya Manusia Perpustakaan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang manajemen perpustakaan; kelaskan di 025.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"023 Manajemen Personalia Perpustakaan, Manajemen Sumber Daya Manusia Perpustakaan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan
Jangan digunakan untuk karya komprehensif tentang manajemen perpustakaan; kelaskan di 025.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '024'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '024',
            'Tidak digunakan',
            NULL,
            '024 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Operasional Perpustakaan, Kearsipan dan Pusat Informasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"024 Tidak digunakan"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan
Operasional Perpustakaan, Kearsipan dan Pusat Informasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '025'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '025',
            'Operasional Perpustakaan, Operasional Kearsipan, Operasional Pusat Informasi',
            NULL,
            '025 Operasional Perpustakaan, Operasional Kearsipan, Operasional Pusat Informasi',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Dokumentasi masuk ke kelas ini."},{"type":"note","text":"Dokumentasi: pengumpulan, pengorganisasian, penyimpanan, temu kembali informasi secara sistematis."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":5,"raw_title":"025 Operasional Perpustakaan, Operasional Kearsipan, Operasional Pusat Informasi"}]'::jsonb,
            5,
            'Manajemen Personalia Perpustakaan
Dokumentasi masuk ke kelas ini.
Dokumentasi: pengumpulan, pengorganisasian, penyimpanan, temu kembali informasi secara sistematis.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '026'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '026',
            'Perpustakaan Khusus, Kearsipan Khusus, Pusat Informasi Khusus',
            NULL,
            '026 Perpustakaan Khusus, Kearsipan Khusus, Pusat Informasi Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Manajemen Personalia Perpustakaan"},{"type":"note","text":"Karya komprehensif tentang perpustakaan khusus, kearsipan khusus, pusat informasi khusus masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 026 notasi 001 - 999."},{"type":"example","text":"Contoh: perpustakaan kedokteran 026.61, perpustakaan teknik 026.62, perpustakaan sastra 026.8, perpustakaan sejarah 026.94, dan"},{"type":"note","text":"lain-lain."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":11,"raw_title":"026 Perpustakaan Khusus, Kearsipan Khusus, Pusat Informasi Khusus"}]'::jsonb,
            11,
            'Manajemen Personalia Perpustakaan
Karya komprehensif tentang perpustakaan khusus, kearsipan khusus, pusat informasi khusus masuk ke kelas ini.
Tambahkan pada nomor dasar 026 notasi 001 - 999.
Contoh: perpustakaan kedokteran 026.61, perpustakaan teknik 026.62, perpustakaan sastra 026.8, perpustakaan sejarah 026.94, dan
lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '027'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '027',
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum',
            NULL,
            '027 Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"},{"type":"note","text":"Karya komprehensif tentang perpustakaan, karya komprehensif tentang lembaga arsip, karya komprehensif tentang pusat informasi"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":12,"raw_title":"027 Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            12,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum
Karya komprehensif tentang perpustakaan, karya komprehensif tentang lembaga arsip, karya komprehensif tentang pusat informasi
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '028'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '028',
            'Membaca dan Penggunaan Media Informasi Lain',
            NULL,
            '028 Membaca dan Penggunaan Media Informasi Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":15,"raw_title":"028 Membaca dan Penggunaan Media Informasi Lain"}]'::jsonb,
            15,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '029'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '029',
            'Tidak digunakan',
            NULL,
            '029 Tidak digunakan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":16,"raw_title":"029 Tidak digunakan"}]'::jsonb,
            16,
            'Perpustakaan Umum, Kearsipan Umum, Pusat Informasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '030'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '030',
            'Karya Ensiklopedia Umum',
            NULL,
            '030 Karya Ensiklopedia Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia umum, almanak umum, ensiklopedia tahunan umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga buku yang berisi berbagai macam informasi, buku catatan rekor, Buku Pintar."},{"type":"note","text":"Almanak, buku tahunan, ensiklopedia dari spesifik disiplin subjek ilmu pengetahuan ke dalam subjek utamanya masing-masing masuk"},{"type":"note","text":"ke kelas ini."},{"type":"example","text":"Contoh: 020.3 untuk ensiklopedia ilmu perpustakaan, amanak aljabar 512.005, 620.003 untuk ensiklopedia teknik, 803 ensiklopedia"},{"type":"note","text":"tahunan sastra, dan lain-lain."},{"type":"note","text":"Ensiklopedia Umum Berbahasa Inggris Amerika"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":1,"raw_title":"030 Karya Ensiklopedia Umum"}]'::jsonb,
            1,
            'Karya Ensiklopedia Umum
Ensiklopedia umum, almanak umum, ensiklopedia tahunan umum masuk ke kelas ini.
Begitu juga buku yang berisi berbagai macam informasi, buku catatan rekor, Buku Pintar.
Almanak, buku tahunan, ensiklopedia dari spesifik disiplin subjek ilmu pengetahuan ke dalam subjek utamanya masing-masing masuk
ke kelas ini.
Contoh: 020.3 untuk ensiklopedia ilmu perpustakaan, amanak aljabar 512.005, 620.003 untuk ensiklopedia teknik, 803 ensiklopedia
tahunan sastra, dan lain-lain.
Ensiklopedia Umum Berbahasa Inggris Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '031'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '031',
            'Ensiklopedia Umum Berbahasa Inggris Amerika',
            NULL,
            '031 Ensiklopedia Umum Berbahasa Inggris Amerika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Nomor opsional: 031 ensiklopedia berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B nomor 031 dapat digunakan untuk ensiklopedia dalam"},{"type":"note","text":"bahasa tertentu termasuk ensiklopedia berbahasa Indonesia dan apabila nomor 031 digunakan untuk ensiklopedia berbahasa"},{"type":"note","text":"Indonesia maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor 032."},{"type":"note","text":"Lebih direkomendasikan menggunakan 039.99221 untuk ensiklopedia umum berbahasa Indonesia dan 031 tetap untuk ensiklopedia"},{"type":"note","text":"umum berbahasa Inggris Amerika."},{"type":"note","text":"Ensiklopedia Umum Berbahasa Inggris"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":1,"raw_title":"031 Ensiklopedia Umum Berbahasa Inggris Amerika"}]'::jsonb,
            1,
            'Karya Ensiklopedia Umum
Nomor opsional: 031 ensiklopedia berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B nomor 031 dapat digunakan untuk ensiklopedia dalam
bahasa tertentu termasuk ensiklopedia berbahasa Indonesia dan apabila nomor 031 digunakan untuk ensiklopedia berbahasa
Indonesia maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor 032.
Lebih direkomendasikan menggunakan 039.99221 untuk ensiklopedia umum berbahasa Indonesia dan 031 tetap untuk ensiklopedia
umum berbahasa Inggris Amerika.
Ensiklopedia Umum Berbahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '032'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '032',
            'Ensiklopedia Umum Berbahasa Inggris',
            NULL,
            '032 Ensiklopedia Umum Berbahasa Inggris',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Ensiklopedia berbahasa Inggris Amerika masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi pada Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B dan apabila nomor 031 digunakan untuk ensiklopedia"},{"type":"note","text":"dalam bahasa tertentu maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor ini."},{"type":"note","text":"Ensiklopedia Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":1,"raw_title":"032 Ensiklopedia Umum Berbahasa Inggris"}]'::jsonb,
            1,
            'Karya Ensiklopedia Umum
Ensiklopedia berbahasa Inggris Amerika masuk ke kelas ini.
Berdasarkan instruksi pada Jadwal DDC Edisi 23 Volume 2 halaman 75 Opsi B dan apabila nomor 031 digunakan untuk ensiklopedia
dalam bahasa tertentu maka kelaskan ensiklopedia berbahasa Inggris Amerika di nomor ini.
Ensiklopedia Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '033'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '033',
            'Ensiklopedia Umum Berbahasa Jermanik',
            NULL,
            '033 Ensiklopedia Umum Berbahasa Jermanik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Karya komprehensif ensiklopedia umum dalam bahasa Jermanik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"033 Ensiklopedia Umum Berbahasa Jermanik"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum
Karya komprehensif ensiklopedia umum dalam bahasa Jermanik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '034'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '034',
            'Ensiklopedia Umum Berbahasa Prancis, Oksitan, Katalan',
            NULL,
            '034 Ensiklopedia Umum Berbahasa Prancis, Oksitan, Katalan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":2,"raw_title":"034 Ensiklopedia Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            2,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '035'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '035',
            'Ensiklopedia Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            NULL,
            '035 Ensiklopedia Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":3,"raw_title":"035 Ensiklopedia Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            3,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '036'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '036',
            'Ensiklopedia Umum Berbahasa Spanyol, Portugis, Galisia',
            NULL,
            '036 Ensiklopedia Umum Berbahasa Spanyol, Portugis, Galisia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"036 Ensiklopedia Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '037'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '037',
            'Ensiklopedia Umum Berbahasa Slavia',
            NULL,
            '037 Ensiklopedia Umum Berbahasa Slavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":4,"raw_title":"037 Ensiklopedia Umum Berbahasa Slavia"}]'::jsonb,
            4,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '038'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '038',
            'Ensiklopedia Umum Berbahasa Skandinavia',
            NULL,
            '038 Ensiklopedia Umum Berbahasa Skandinavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":5,"raw_title":"038 Ensiklopedia Umum Berbahasa Skandinavia"}]'::jsonb,
            5,
            'Karya Ensiklopedia Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '039'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '039',
            'Ensiklopedia Umum dalam Bahasa-bahasa Lain',
            NULL,
            '039 Ensiklopedia Umum dalam Bahasa-bahasa Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Karya Ensiklopedia Umum"},{"type":"note","text":"Tambahkan pada nomor dasar 039 notasi 7 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: ensiklopedia berbahasa Arab 039.927; ensiklopedia berbahasa Mandarin 039.951; ensiklopedia berbahasa Jepang 039.956."}]'::jsonb,
            '[{"pdf_file":"Kelas 030-039.pdf","pdf_page":6,"raw_title":"039 Ensiklopedia Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            6,
            'Karya Ensiklopedia Umum
Tambahkan pada nomor dasar 039 notasi 7 - 9 dari Tabel 6 .
Contoh: ensiklopedia berbahasa Arab 039.927; ensiklopedia berbahasa Mandarin 039.951; ensiklopedia berbahasa Jepang 039.956.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '050'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '050',
            'Terbitan Berseri, Terbitan Berkala Umum, Periodikal Umum',
            NULL,
            '050 Terbitan Berseri, Terbitan Berkala Umum, Periodikal Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum"},{"type":"note","text":"Majalah umum, jurnal umum, buletin umum masuk ke kelas ini."},{"type":"note","text":"Begitu juga indeks publikasi serial umum."},{"type":"note","text":"Begitu juga terbitan harian umum, terbitan mingguan umum, terbitan bulanan umum, terbitan tahunan umum."},{"type":"exclusion_note","text":"Jangan digunakan untuk majalah umum berbahasa Indonesia; kelaskan di 051 atau 059.99221."},{"type":"exclusion_note","text":"Jangan digunakan untuk majalah, jurnal, buletin dari spesifik disiplin subjek ilmu pengetahuan; kelaskan di nomor 000 - 900."},{"type":"exclusion_note","text":"Jangan digunakan untuk indeks dari spesifik disiplin subjek ilmu pengetahuan; kelaskan di 016."},{"type":"example","text":"Contoh: indeks software komputer 016.0053, indeks agama Islam 016.297 atau 016.2X, indeks filsafat 016.1, indeks kedokteran 016.61, indeks musik"},{"type":"note","text":"016.78, indeks novel 016.80883, dan lain-lain."},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Inggris Amerika"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":1,"raw_title":"050 Terbitan Berseri, Terbitan Berkala Umum, Periodikal Umum"}]'::jsonb,
            1,
            'Terbitan Berseri Umum
Majalah umum, jurnal umum, buletin umum masuk ke kelas ini.
Begitu juga indeks publikasi serial umum.
Begitu juga terbitan harian umum, terbitan mingguan umum, terbitan bulanan umum, terbitan tahunan umum.
Jangan digunakan untuk majalah umum berbahasa Indonesia; kelaskan di 051 atau 059.99221.
Jangan digunakan untuk majalah, jurnal, buletin dari spesifik disiplin subjek ilmu pengetahuan; kelaskan di nomor 000 - 900.
Jangan digunakan untuk indeks dari spesifik disiplin subjek ilmu pengetahuan; kelaskan di 016.
Contoh: indeks software komputer 016.0053, indeks agama Islam 016.297 atau 016.2X, indeks filsafat 016.1, indeks kedokteran 016.61, indeks musik
016.78, indeks novel 016.80883, dan lain-lain.
Terbitan Berseri Umum Berbahasa Inggris Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '051'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '051',
            'Terbitan Berseri Umum Berbahasa Inggris Amerika, Terbitan Berkala Umum Berbahasa Inggris Amerika',
            NULL,
            '051 Terbitan Berseri Umum Berbahasa Inggris Amerika, Terbitan Berkala Umum Berbahasa Inggris Amerika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum"},{"type":"note","text":"Nomor opsional: 051 terbitan berseri umum berbahasa Indonesia, terbitan berkala umum berbahasa Indonesia."},{"type":"note","text":"Begitu juga indeks umum berbahasa Indonesia, majalah umum berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 79 Opsi C nomor 051 dapat digunakan untuk terbitan berseri umum dalam bahasa"},{"type":"note","text":"tertentu termasuk terbitan berseri umum berbahasa Indonesia dan apabila nomor 051 digunakan untuk terbitan berseri umum berbahasa Indonesia"},{"type":"note","text":"maka kelaskan terbitan berseri umum berbahasa Inggris Amerika di nomor 052."},{"type":"note","text":"Lebih direkomendasikan menggunakan 059.99221 untuk terbitan berseri umum berbahasa Indonesia dan 051 tetap untuk terbitan berseri umum"},{"type":"note","text":"berbahasa Inggris Amerika."},{"type":"note","text":"Terbitan Berseri Umum Berbahasa Inggris"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":1,"raw_title":"051 Terbitan Berseri Umum Berbahasa Inggris Amerika, Terbitan Berkala Umum Berbahasa Inggris Amerika"}]'::jsonb,
            1,
            'Terbitan Berseri Umum
Nomor opsional: 051 terbitan berseri umum berbahasa Indonesia, terbitan berkala umum berbahasa Indonesia.
Begitu juga indeks umum berbahasa Indonesia, majalah umum berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 79 Opsi C nomor 051 dapat digunakan untuk terbitan berseri umum dalam bahasa
tertentu termasuk terbitan berseri umum berbahasa Indonesia dan apabila nomor 051 digunakan untuk terbitan berseri umum berbahasa Indonesia
maka kelaskan terbitan berseri umum berbahasa Inggris Amerika di nomor 052.
Lebih direkomendasikan menggunakan 059.99221 untuk terbitan berseri umum berbahasa Indonesia dan 051 tetap untuk terbitan berseri umum
berbahasa Inggris Amerika.
Terbitan Berseri Umum Berbahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '052'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '052',
            'Terbitan Berseri Umum Berbahasa Inggris, Terbitan Berkala Umum Berbahasa Inggris',
            NULL,
            '052 Terbitan Berseri Umum Berbahasa Inggris, Terbitan Berkala Umum Berbahasa Inggris',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum"},{"type":"note","text":"Terbitan berseri umum berbahasa Inggris Amerika masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":1,"raw_title":"052 Terbitan Berseri Umum Berbahasa Inggris, Terbitan Berkala Umum Berbahasa Inggris"}]'::jsonb,
            1,
            'Terbitan Berseri Umum
Terbitan berseri umum berbahasa Inggris Amerika masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '053'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '053',
            'Terbitan Berseri Umum Berbahasa Jermanik, Terbitan Berkala Umum Berbahasa Jermanik',
            NULL,
            '053 Terbitan Berseri Umum Berbahasa Jermanik, Terbitan Berkala Umum Berbahasa Jermanik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Karya komprehensif terbitan berseri umum berbahasa Jermanik masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif terbitan berkala umum berbahasa Jermanik masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":2,"raw_title":"053 Terbitan Berseri Umum Berbahasa Jermanik, Terbitan Berkala Umum Berbahasa Jermanik"}]'::jsonb,
            2,
            'Terbitan Berseri Umum Berbahasa Jerman
Karya komprehensif terbitan berseri umum berbahasa Jermanik masuk ke kelas ini.
Karya komprehensif terbitan berkala umum berbahasa Jermanik masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '054'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '054',
            'Terbitan Berseri Umum Berbahasa Prancis, Oksitan, Katalan',
            NULL,
            '054 Terbitan Berseri Umum Berbahasa Prancis, Oksitan, Katalan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan berkala umum berbahasa Prancis, Oksitan, Katalan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"054 Terbitan Berseri Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan berkala umum berbahasa Prancis, Oksitan, Katalan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055',
            'Terbitan Berseri Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            NULL,
            '055 Terbitan Berseri Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan berkala umum berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":3,"raw_title":"055 Terbitan Berseri Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            3,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan berkala umum berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '056'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '056',
            'Terbitan Berseri Umum Berbahasa Spanyol, Portugis, Galisia',
            NULL,
            '056 Terbitan Berseri Umum Berbahasa Spanyol, Portugis, Galisia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Jerman"},{"type":"note","text":"Terbitan berkala umum berbahasa Spanyol, Portugis, Galisia masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":4,"raw_title":"056 Terbitan Berseri Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            4,
            'Terbitan Berseri Umum Berbahasa Jerman
Terbitan berkala umum berbahasa Spanyol, Portugis, Galisia masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '057'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '057',
            'Terbitan Berseri Umum Berbahasa Slavia, Terbitan Berkala Umum Berbahasa Slavia',
            NULL,
            '057 Terbitan Berseri Umum Berbahasa Slavia, Terbitan Berkala Umum Berbahasa Slavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":5,"raw_title":"057 Terbitan Berseri Umum Berbahasa Slavia, Terbitan Berkala Umum Berbahasa Slavia"}]'::jsonb,
            5,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '058'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '058',
            'Terbitan Berseri Umum Berbahasa Skandinavia, Terbitan Berkala Umum Berbahasa Skandinavia',
            NULL,
            '058 Terbitan Berseri Umum Berbahasa Skandinavia, Terbitan Berkala Umum Berbahasa Skandinavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"058 Terbitan Berseri Umum Berbahasa Skandinavia, Terbitan Berkala Umum Berbahasa Skandinavia"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '059'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '059',
            'Terbitan Berseri Umum dalam Bahasa-bahasa Lain, Terbitan Berkala Umum dalam Bahasa-bahasa Lain',
            NULL,
            '059 Terbitan Berseri Umum dalam Bahasa-bahasa Lain, Terbitan Berkala Umum dalam Bahasa-bahasa Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Terbitan Berseri Umum Berbahasa Slavia"},{"type":"note","text":"Tambahkan pada nomor dasar 059 notasi 7 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: terbitan berseri berbahasa Arab 059.927; terbitan berseri berbahasa Mandarin 059.951; terbitan berseri berbahasa Jepang 059.956."}]'::jsonb,
            '[{"pdf_file":"Kelas 050-059.pdf","pdf_page":6,"raw_title":"059 Terbitan Berseri Umum dalam Bahasa-bahasa Lain, Terbitan Berkala Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            6,
            'Terbitan Berseri Umum Berbahasa Slavia
Tambahkan pada nomor dasar 059 notasi 7 - 9 dari Tabel 6 .
Contoh: terbitan berseri berbahasa Arab 059.927; terbitan berseri berbahasa Mandarin 059.951; terbitan berseri berbahasa Jepang 059.956.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '060'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '060',
            'Organisasi-organisasi Umum',
            NULL,
            '060 Organisasi-organisasi Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Organisasi-organisasi umum yang tidak terbatas dalam bidang tertentu, kongres, konferensi, akademi, yayasan, perhimpunan umum"},{"type":"note","text":"yang tidak terbatas dalam bidang tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga anggaran dasar, daftar anggota, laporan konferensi, lisensi umum, sertifikasi umum, prosiding, akreditasi umum, peraturan-"},{"type":"note","text":"peraturan umum, organisasi nirlaba."},{"type":"note","text":"Begitu juga karya interdisipliner tentang meeting, rapat, pertemuan."},{"type":"exclusion_note","text":"Jangan digunakan untuk asosiasi dan perkumpulan; kelaskan di 369."},{"type":"exclusion_note","text":"Jangan digunakan untuk manajemen organisasi; kelaskan di 658.1."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":1,"raw_title":"060 Organisasi-organisasi Umum"}]'::jsonb,
            1,
            'Organisasi-organisasi Umum
Organisasi-organisasi umum yang tidak terbatas dalam bidang tertentu, kongres, konferensi, akademi, yayasan, perhimpunan umum
yang tidak terbatas dalam bidang tertentu masuk ke kelas ini.
Begitu juga anggaran dasar, daftar anggota, laporan konferensi, lisensi umum, sertifikasi umum, prosiding, akreditasi umum, peraturan-
peraturan umum, organisasi nirlaba.
Begitu juga karya interdisipliner tentang meeting, rapat, pertemuan.
Jangan digunakan untuk asosiasi dan perkumpulan; kelaskan di 369.
Jangan digunakan untuk manajemen organisasi; kelaskan di 658.1.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '061'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '061',
            'Organisasi-organisasi Umum di Amerika Utara',
            NULL,
            '061 Organisasi-organisasi Umum di Amerika Utara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":1,"raw_title":"061 Organisasi-organisasi Umum di Amerika Utara"}]'::jsonb,
            1,
            'Organisasi-organisasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '062'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '062',
            'Organisasi-organisasi Umum di Britania',
            NULL,
            '062 Organisasi-organisasi Umum di Britania',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"062 Organisasi-organisasi Umum di Britania"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '063'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '063',
            'Organisasi-organisasi Umum di Jerman dan Eropa Tengah',
            NULL,
            '063 Organisasi-organisasi Umum di Jerman dan Eropa Tengah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Organisasi umum di Jerman dan di Eropa Tengah atau organisasi umum di Jerman saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 063 dengan mengikuti angka 43 notasi 431 - 439 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Polandia 063.8 (bukan 063.438)."},{"type":"note","text":"Organisasi-organisasi Umum di Prancis dan Monako"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"063 Organisasi-organisasi Umum di Jerman dan Eropa Tengah"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum
Organisasi umum di Jerman dan di Eropa Tengah atau organisasi umum di Jerman saja masuk ke kelas ini.
Tambahkan pada nomor dasar 063 dengan mengikuti angka 43 notasi 431 - 439 dari Tabel 2 .
Contoh: organisasi umum di Polandia 063.8 (bukan 063.438).
Organisasi-organisasi Umum di Prancis dan Monako'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '064'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '064',
            'Organisasi-organisasi Umum di Prancis dan Monako',
            NULL,
            '064 Organisasi-organisasi Umum di Prancis dan Monako',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Organisasi umum di Prancis dan Monako atau organisasi umum di Prancis saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 064 dengan mengikuti angka 44 notasi 441 - 449 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Paris 064.36 (bukan 061.4436)."},{"type":"note","text":"Organisasi-organisasi Umum Italia, San Marino, Vatican City, Malta"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"064 Organisasi-organisasi Umum di Prancis dan Monako"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum
Organisasi umum di Prancis dan Monako atau organisasi umum di Prancis saja masuk ke kelas ini.
Tambahkan pada nomor dasar 064 dengan mengikuti angka 44 notasi 441 - 449 dari Tabel 2 .
Contoh: organisasi umum di Paris 064.36 (bukan 061.4436).
Organisasi-organisasi Umum Italia, San Marino, Vatican City, Malta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '065'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '065',
            'Organisasi-organisasi Umum di Italia, San Marino, Vatican City, Malta',
            NULL,
            '065 Organisasi-organisasi Umum di Italia, San Marino, Vatican City, Malta',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum"},{"type":"note","text":"Organisasi umum di Italia, San Marino, Vatican City, Malta atau organisasi umum di Italia saja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":2,"raw_title":"065 Organisasi-organisasi Umum di Italia, San Marino, Vatican City, Malta"}]'::jsonb,
            2,
            'Organisasi-organisasi Umum
Organisasi umum di Italia, San Marino, Vatican City, Malta atau organisasi umum di Italia saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '066'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '066',
            'Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal',
            NULL,
            '066 Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal"},{"type":"note","text":"Organisasi umum di Spanyol, Andorra, Gibraltar, Portugal atau organisasi umum di Spanyol saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 066 dengan mengikuti angka 46 notasi 461 - 469 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Portugal 066.9 (bukan 066.469)."},{"type":"note","text":"Organisasi-organisasi di Rusia dan Eropa Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":3,"raw_title":"066 Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal"}]'::jsonb,
            3,
            'Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal
Organisasi umum di Spanyol, Andorra, Gibraltar, Portugal atau organisasi umum di Spanyol saja masuk ke kelas ini.
Tambahkan pada nomor dasar 066 dengan mengikuti angka 46 notasi 461 - 469 dari Tabel 2 .
Contoh: organisasi umum di Portugal 066.9 (bukan 066.469).
Organisasi-organisasi di Rusia dan Eropa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '067'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '067',
            'Organisasi-organisasi Umum di Rusia dan Eropa Timur',
            NULL,
            '067 Organisasi-organisasi Umum di Rusia dan Eropa Timur',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal"},{"type":"note","text":"Organisasi umum di Rusia dan di Eropa Timur atau organisasi umum di Rusia saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 067 dengan mengikuti angka 47 notasi 471 - 479 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Ukraina 067.7 (bukan 061.477)."},{"type":"note","text":"Organisasi-organisasi Umum di Wilayah Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":3,"raw_title":"067 Organisasi-organisasi Umum di Rusia dan Eropa Timur"}]'::jsonb,
            3,
            'Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal
Organisasi umum di Rusia dan di Eropa Timur atau organisasi umum di Rusia saja masuk ke kelas ini.
Tambahkan pada nomor dasar 067 dengan mengikuti angka 47 notasi 471 - 479 dari Tabel 2 .
Contoh: organisasi umum di Ukraina 067.7 (bukan 061.477).
Organisasi-organisasi Umum di Wilayah Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '068'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '068',
            'Organisasi-organisasi Umum di Wilayah Lain',
            NULL,
            '068 Organisasi-organisasi Umum di Wilayah Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal"},{"type":"note","text":"Tambahkan pada nomor dasar 068 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Eropa 068.4, organisasi umum di Hawaii 068.969."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":3,"raw_title":"068 Organisasi-organisasi Umum di Wilayah Lain"}]'::jsonb,
            3,
            'Organisasi-organisasi Umum di Spanyol, Andorra, Gibraltar, Portugal
Tambahkan pada nomor dasar 068 notasi 1 - 9 dari Tabel 2 .
Contoh: organisasi umum di Eropa 068.4, organisasi umum di Hawaii 068.969.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '069'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '069',
            'Museologi, Ilmu Museum',
            NULL,
            '069 Museologi, Ilmu Museum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Museologi"},{"type":"note","text":"Museologi: ilmu tentang museum."}]'::jsonb,
            '[{"pdf_file":"Kelas 060-069.pdf","pdf_page":4,"raw_title":"069 Museologi, Ilmu Museum"}]'::jsonb,
            4,
            'Museologi
Museologi: ilmu tentang museum.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '070'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '070',
            'Media Dokumenter, Media Edukasional, Media Berita, Jurnalisme, Penerbitan',
            NULL,
            '070 Media Dokumenter, Media Edukasional, Media Berita, Jurnalisme, Penerbitan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":1,"raw_title":"070 Media Dokumenter, Media Edukasional, Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            1,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '071'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '071',
            'Jurnalisme dan Surat Kabar di Amerika Utara',
            NULL,
            '071 Jurnalisme dan Surat Kabar di Amerika Utara',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":4,"raw_title":"071 Jurnalisme dan Surat Kabar di Amerika Utara"}]'::jsonb,
            4,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '072',
            'Jurnalisme dan Surat Kabar di Britania',
            NULL,
            '072 Jurnalisme dan Surat Kabar di Britania',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"072 Jurnalisme dan Surat Kabar di Britania"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '073'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '073',
            'Jurnalisme dan Surat Kabar di Jerman dan Eropa Tengah',
            NULL,
            '073 Jurnalisme dan Surat Kabar di Jerman dan Eropa Tengah',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Surat kabar di Jerman dan di Eropa Tengah atau surat kabar di Jerman saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 073 dengan mengikuti angka 43 notasi 431 - 439 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar di Austria 073.6 (bukan 073.436)."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Prancis dan Monako"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"073 Jurnalisme dan Surat Kabar di Jerman dan Eropa Tengah"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan
Surat kabar di Jerman dan di Eropa Tengah atau surat kabar di Jerman saja masuk ke kelas ini.
Tambahkan pada nomor dasar 073 dengan mengikuti angka 43 notasi 431 - 439 dari Tabel 2 .
Contoh: surat kabar di Austria 073.6 (bukan 073.436).
Jurnalisme dan Surat Kabar di Prancis dan Monako'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '074'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '074',
            'Jurnalisme dan Surat Kabar di Prancis dan Monako',
            NULL,
            '074 Jurnalisme dan Surat Kabar di Prancis dan Monako',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Surat kabar di Prancis dan Monako atau surat kabar di Prancis saja masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":5,"raw_title":"074 Jurnalisme dan Surat Kabar di Prancis dan Monako"}]'::jsonb,
            5,
            'Media Berita, Jurnalisme, Penerbitan
Surat kabar di Prancis dan Monako atau surat kabar di Prancis saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '075'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '075',
            'Jurnalisme dan Surat Kabar di Italia, San Marino, Vatican City, Malta',
            NULL,
            '075 Jurnalisme dan Surat Kabar di Italia, San Marino, Vatican City, Malta',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Surat kabar di Italia, San Marino, Vatican City, Malta atau surat kabar di Italia saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 075 dengan mengikuti angka 45 notasi 451 - 459 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Roma 075.632 (bukan 061.45632)."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Spanyol, Andorra, Gibraltar, Portugal"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":6,"raw_title":"075 Jurnalisme dan Surat Kabar di Italia, San Marino, Vatican City, Malta"}]'::jsonb,
            6,
            'Media Berita, Jurnalisme, Penerbitan
Surat kabar di Italia, San Marino, Vatican City, Malta atau surat kabar di Italia saja masuk ke kelas ini.
Tambahkan pada nomor dasar 075 dengan mengikuti angka 45 notasi 451 - 459 dari Tabel 2 .
Contoh: organisasi umum di Roma 075.632 (bukan 061.45632).
Jurnalisme dan Surat Kabar di Spanyol, Andorra, Gibraltar, Portugal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '076'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '076',
            'Jurnalisme dan Surat Kabar di Spanyol, Andorra, Gibraltar, Portugal',
            NULL,
            '076 Jurnalisme dan Surat Kabar di Spanyol, Andorra, Gibraltar, Portugal',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Surat kabar di Spanyol, Andorra, Gibraltar, Portugal atau surat kabar di Spanyol saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 076 dengan mengikuti angka 46 notasi 461 - 469 dari Tabel 2 ."},{"type":"example","text":"Contoh: organisasi umum di Portugal 076.9 (bukan 076.469)."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Rusia dan Eropa Timur"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":6,"raw_title":"076 Jurnalisme dan Surat Kabar di Spanyol, Andorra, Gibraltar, Portugal"}]'::jsonb,
            6,
            'Media Berita, Jurnalisme, Penerbitan
Surat kabar di Spanyol, Andorra, Gibraltar, Portugal atau surat kabar di Spanyol saja masuk ke kelas ini.
Tambahkan pada nomor dasar 076 dengan mengikuti angka 46 notasi 461 - 469 dari Tabel 2 .
Contoh: organisasi umum di Portugal 076.9 (bukan 076.469).
Jurnalisme dan Surat Kabar di Rusia dan Eropa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '077'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '077',
            'Jurnalisme dan Surat Kabar di Rusia dan Eropa Timur',
            NULL,
            '077 Jurnalisme dan Surat Kabar di Rusia dan Eropa Timur',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Surat kabar di Rusia dan di Eropa Timur atau surat kabar di Rusia saja masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 077 dengan mengikuti angka 47 notasi 471 - 479 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar di Moskow 077.31 (bukan 077.4731), surat kabar di Ukraina 077.7 (bukan 071.477)."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Skandinavia"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":6,"raw_title":"077 Jurnalisme dan Surat Kabar di Rusia dan Eropa Timur"}]'::jsonb,
            6,
            'Media Berita, Jurnalisme, Penerbitan
Surat kabar di Rusia dan di Eropa Timur atau surat kabar di Rusia saja masuk ke kelas ini.
Tambahkan pada nomor dasar 077 dengan mengikuti angka 47 notasi 471 - 479 dari Tabel 2 .
Contoh: surat kabar di Moskow 077.31 (bukan 077.4731), surat kabar di Ukraina 077.7 (bukan 071.477).
Jurnalisme dan Surat Kabar di Skandinavia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '078'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '078',
            'Jurnalisme dan Surat Kabar di Negara-negara Skandinavia',
            NULL,
            '078 Jurnalisme dan Surat Kabar di Negara-negara Skandinavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 078 dengan mengikuti angka 48 notasi 481 - 489 dari notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar di Swedia 078.5 (bukan 078.485)."},{"type":"note","text":"Jurnalisme dan Surat Kabar di Wilayah Lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":7,"raw_title":"078 Jurnalisme dan Surat Kabar di Negara-negara Skandinavia"}]'::jsonb,
            7,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 078 dengan mengikuti angka 48 notasi 481 - 489 dari notasi 1 - 9 dari Tabel 2 .
Contoh: surat kabar di Swedia 078.5 (bukan 078.485).
Jurnalisme dan Surat Kabar di Wilayah Lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '079'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '079',
            'Jurnalisme dan Surat Kabar di Wilayah Lain',
            NULL,
            '079 Jurnalisme dan Surat Kabar di Wilayah Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Media Berita, Jurnalisme, Penerbitan"},{"type":"note","text":"Tambahkan pada nomor dasar 079 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: surat kabar di Eropa 079.4, surat kabar di Hawaii 079.969."}]'::jsonb,
            '[{"pdf_file":"Kelas 070-079.pdf","pdf_page":7,"raw_title":"079 Jurnalisme dan Surat Kabar di Wilayah Lain"}]'::jsonb,
            7,
            'Media Berita, Jurnalisme, Penerbitan
Tambahkan pada nomor dasar 079 notasi 1 - 9 dari Tabel 2 .
Contoh: surat kabar di Eropa 079.4, surat kabar di Hawaii 079.969.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '080'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '080',
            'Koleksi Umum',
            NULL,
            '080 Koleksi Umum',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Kumpulan abstrak umum, kumpulan alamat, kumpulan ceramah umum, kumpulan kuliah umum, kumpulan esai umum, kumpulan"},{"type":"note","text":"wawancara, grafiti, kutipan umum masuk ke kelas ini."},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Inggris Amerika"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":1,"raw_title":"080 Koleksi Umum"}]'::jsonb,
            1,
            'Kumpulan Koleksi Umum
Kumpulan abstrak umum, kumpulan alamat, kumpulan ceramah umum, kumpulan kuliah umum, kumpulan esai umum, kumpulan
wawancara, grafiti, kutipan umum masuk ke kelas ini.
Kumpulan Koleksi Umum Berbahasa Inggris Amerika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '081'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '081',
            'Kumpulan Koleksi Umum Berbahasa Inggris Amerika',
            NULL,
            '081 Kumpulan Koleksi Umum Berbahasa Inggris Amerika',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Nomor opsional: 081 kumpulan koleksi umum berbahasa Indonesia."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C nomor 081 dapat digunakan untuk kumpulan koleksi umum"},{"type":"note","text":"dalam bahasa tertentu termasuk kumpulan koleksi umum berbahasa Indonesia dan apabila nomor 081 digunakan untuk kumpulan"},{"type":"note","text":"koleksi umum berbahasa Indonesia maka kelaskan kumpulan koleksi umum berbahasa Inggris Amerika di nomor 082."},{"type":"note","text":"Lebih direkomendasikan menggunakan 089.99221 untuk kumpulan koleksi umum berbahasa Indonesia dan 081 tetap untuk kumpulan"},{"type":"note","text":"koleksi umum berbahasa Inggris Amerika."},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Inggris"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":1,"raw_title":"081 Kumpulan Koleksi Umum Berbahasa Inggris Amerika"}]'::jsonb,
            1,
            'Kumpulan Koleksi Umum
Nomor opsional: 081 kumpulan koleksi umum berbahasa Indonesia.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C nomor 081 dapat digunakan untuk kumpulan koleksi umum
dalam bahasa tertentu termasuk kumpulan koleksi umum berbahasa Indonesia dan apabila nomor 081 digunakan untuk kumpulan
koleksi umum berbahasa Indonesia maka kelaskan kumpulan koleksi umum berbahasa Inggris Amerika di nomor 082.
Lebih direkomendasikan menggunakan 089.99221 untuk kumpulan koleksi umum berbahasa Indonesia dan 081 tetap untuk kumpulan
koleksi umum berbahasa Inggris Amerika.
Kumpulan Koleksi Umum Berbahasa Inggris'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '082'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '082',
            'Kumpulan Koleksi Umum Berbahasa Inggris',
            NULL,
            '082 Kumpulan Koleksi Umum Berbahasa Inggris',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"},{"type":"note","text":"Kumpulan koleksi umum berbahasa Inggris Amerika masuk ke kelas ini."},{"type":"note","text":"Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C apabila nomor 081 digunakan untuk koleksi umum dalam"},{"type":"note","text":"bahasa tertentu maka kelaskan koleksi umum berbahasa Inggris Amerika di nomor 082 ini."},{"type":"note","text":"Kumpulan Koleksi Umum Berbahasa Jerman"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":1,"raw_title":"082 Kumpulan Koleksi Umum Berbahasa Inggris"}]'::jsonb,
            1,
            'Kumpulan Koleksi Umum
Kumpulan koleksi umum berbahasa Inggris Amerika masuk ke kelas ini.
Berdasarkan instruksi Jadwal DDC Edisi 23 Volume 2 halaman 96 Opsi C apabila nomor 081 digunakan untuk koleksi umum dalam
bahasa tertentu maka kelaskan koleksi umum berbahasa Inggris Amerika di nomor 082 ini.
Kumpulan Koleksi Umum Berbahasa Jerman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '083'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '083',
            'Kumpulan Koleksi Umum Berbahasa Jermanik',
            NULL,
            '083 Kumpulan Koleksi Umum Berbahasa Jermanik',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":1,"raw_title":"083 Kumpulan Koleksi Umum Berbahasa Jermanik"}]'::jsonb,
            1,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '084'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '084',
            'Kumpulan Koleksi Umum Berbahasa Prancis, Oksitan, Katalan',
            NULL,
            '084 Kumpulan Koleksi Umum Berbahasa Prancis, Oksitan, Katalan',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":2,"raw_title":"084 Kumpulan Koleksi Umum Berbahasa Prancis, Oksitan, Katalan"}]'::jsonb,
            2,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '085'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '085',
            'Kumpulan Koleksi Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            NULL,
            '085 Kumpulan Koleksi Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":3,"raw_title":"085 Kumpulan Koleksi Umum Berbahasa Italia, Dalmantia, Romania, Rhaetia, Sardinia, Korsica"}]'::jsonb,
            3,
            'Kumpulan Koleksi Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '086'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '086',
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia',
            NULL,
            '086 Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"086 Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '087'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '087',
            'Kumpulan Koleksi Umum Berbahasa Slavia',
            NULL,
            '087 Kumpulan Koleksi Umum Berbahasa Slavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":4,"raw_title":"087 Kumpulan Koleksi Umum Berbahasa Slavia"}]'::jsonb,
            4,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '088'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '088',
            'Kumpulan Koleksi Umum Berbahasa Skandinavia',
            NULL,
            '088 Kumpulan Koleksi Umum Berbahasa Skandinavia',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":5,"raw_title":"088 Kumpulan Koleksi Umum Berbahasa Skandinavia"}]'::jsonb,
            5,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '089'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '089',
            'Kumpulan Koleksi Umum dalam Bahasa-bahasa Lain',
            NULL,
            '089 Kumpulan Koleksi Umum dalam Bahasa-bahasa Lain',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia"},{"type":"note","text":"Tambahkan pada nomor dasar 089 notasi 7 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: kumpulan koleksi umum berbahasa Arab 089.927; kumpulan koleksi umum berbahasa Mandarin 089.951; kumpulan koleksi"},{"type":"note","text":"umum berbahasa Jepang 089.956."}]'::jsonb,
            '[{"pdf_file":"Kelas 080-089.pdf","pdf_page":6,"raw_title":"089 Kumpulan Koleksi Umum dalam Bahasa-bahasa Lain"}]'::jsonb,
            6,
            'Kumpulan Koleksi Umum Berbahasa Spanyol, Portugis, Galisia
Tambahkan pada nomor dasar 089 notasi 7 - 9 dari Tabel 6 .
Contoh: kumpulan koleksi umum berbahasa Arab 089.927; kumpulan koleksi umum berbahasa Mandarin 089.951; kumpulan koleksi
umum berbahasa Jepang 089.956.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '090'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '090',
            'Buku Langka',
            NULL,
            '090 Buku Langka',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Selebaran masuk ke kelas ini."},{"type":"note","text":"Begitu juga selebaran gelap."},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang buku; kelaskan di 002."},{"type":"note","text":"Manuskrip"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":1,"raw_title":"090 Buku Langka"}]'::jsonb,
            1,
            'Buku Langka
Selebaran masuk ke kelas ini.
Begitu juga selebaran gelap.
Jangan digunakan untuk karya interdisipliner tentang buku; kelaskan di 002.
Manuskrip'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '091'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '091',
            'Manuskrip',
            NULL,
            '091 Manuskrip',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Karya komprehensif tentang manuskrip kuno masuk ke kelas ini."},{"type":"note","text":"Begitu juga perkamen, gulungan-gulungan kuno, naskah-naskah kuno, papirus."},{"type":"note","text":"Buku Blok"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":1,"raw_title":"091 Manuskrip"}]'::jsonb,
            1,
            'Buku Langka
Karya komprehensif tentang manuskrip kuno masuk ke kelas ini.
Begitu juga perkamen, gulungan-gulungan kuno, naskah-naskah kuno, papirus.
Buku Blok'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '092'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '092',
            'Buku Blok',
            NULL,
            '092 Buku Blok',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang buku; kelaskan di 002."},{"type":"note","text":"Inkunabula"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":1,"raw_title":"092 Buku Blok"}]'::jsonb,
            1,
            'Buku Langka
Jangan digunakan untuk karya interdisipliner tentang buku; kelaskan di 002.
Inkunabula'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '093'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '093',
            'Inkunabula',
            NULL,
            '093 Inkunabula',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Inkunabula: buku yang dibuat sebelum tahun 1501."},{"type":"note","text":"Buku Tercetak"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":1,"raw_title":"093 Inkunabula"}]'::jsonb,
            1,
            'Buku Langka
Inkunabula: buku yang dibuat sebelum tahun 1501.
Buku Tercetak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '094'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '094',
            'Buku Tercetak',
            NULL,
            '094 Buku Tercetak',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":1,"raw_title":"094 Buku Tercetak"}]'::jsonb,
            1,
            'Buku Langka'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '095'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '095',
            'Buku Berjilid Khusus',
            NULL,
            '095 Buku Berjilid Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku istimewa dengan penjilidan khusus masuk ke kelas ini."},{"type":"note","text":"Buku Istimewa dengan Ilustrasi dan Berbahan Khusus"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"095 Buku Berjilid Khusus"}]'::jsonb,
            2,
            'Buku Langka
Buku istimewa dengan penjilidan khusus masuk ke kelas ini.
Buku Istimewa dengan Ilustrasi dan Berbahan Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '096'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '096',
            'Buku Istimewa karena Ilustrasi dan Berbahan Khusus',
            NULL,
            '096 Buku Istimewa karena Ilustrasi dan Berbahan Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku Istimewa karena Kepemilikan dan Asal-usul Khusus"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"096 Buku Istimewa karena Ilustrasi dan Berbahan Khusus"}]'::jsonb,
            2,
            'Buku Langka
Buku Istimewa karena Kepemilikan dan Asal-usul Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '097'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '097',
            'Buku Istimewa karena Kepemilikan dan Asal-usul Khusus',
            NULL,
            '097 Buku Istimewa karena Kepemilikan dan Asal-usul Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku asli masuk ke kelas ini."},{"type":"note","text":"Karya Terlarang"}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":2,"raw_title":"097 Buku Istimewa karena Kepemilikan dan Asal-usul Khusus"}]'::jsonb,
            2,
            'Buku Langka
Buku asli masuk ke kelas ini.
Karya Terlarang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '099'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '099',
            'Buku Istimewa karena Berformat Khusus',
            NULL,
            '099 Buku Istimewa karena Berformat Khusus',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '000' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Buku Langka"},{"type":"note","text":"Buku dengan bentuk yang tidak lazim, buku mini, miniatur buku masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 090-099.pdf","pdf_page":3,"raw_title":"099 Buku Istimewa karena Berformat Khusus"}]'::jsonb,
            3,
            'Buku Langka
Buku dengan bentuk yang tidak lazim, buku mini, miniatur buku masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.43',
            'Metode Penelitian Deskriptif dan Eksperimental',
            'Descriptive and Experimental Methods',
            '001.43 Descriptive and Experimental Methods/Metode Penelitian Deskriptif dan Eksperimental',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini percobaan ilmiah"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.43 Descriptive and Experimental Methods/Metode Penelitian Deskriptif dan Eksperimental"}]'::jsonb,
            1,
            'Kelaskan di sini percobaan ilmiah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.9',
            'Pengetahuan Kontroversial',
            'Controversial Knowledge',
            '001.9 Controversial Knowledge/Pengetahuan Kontroversial',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini pengetahuan yang sulit dijelaskan secara ilmiah"},{"type":"see_also","text":"Lihat juga 620.419 untuk teknik extraterrestrial"},{"type":"see_also","text":"Lihat juga 919 untuk perjalanan ke dunia extraterrestrial"},{"type":"see_also","text":"Lihat juga 999 untuk sejarah extraterrestrial"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.9 Controversial Knowledge/Pengetahuan Kontroversial"}]'::jsonb,
            1,
            'Kelaskan di sini pengetahuan yang sulit dijelaskan secara ilmiah
Lihat juga 620.419 untuk teknik extraterrestrial
Lihat juga 919 untuk perjalanan ke dunia extraterrestrial
Lihat juga 999 untuk sejarah extraterrestrial'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.94',
            'Misteri',
            'Mysteries',
            '001.94 Mysteries/Misteri',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"scope_note","text":"Kelaskan di sini Atlantis, Segitiga Bermuda, misteri piramida"},{"type":"see_also","text":"Lihat juga 135 untuk misteri ditinjau dari parapsikologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":1,"raw_title":"001.94 Mysteries/Misteri"}]'::jsonb,
            1,
            'Kelaskan di sini Atlantis, Segitiga Bermuda, misteri piramida
Lihat juga 135 untuk misteri ditinjau dari parapsikologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.95'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.95',
            'Tipu Muslihat, Pengetahuan Palsu',
            'Deceptions, Hoaxes',
            '001.95 Deceptions, Hoaxes/Tipu Muslihat, Pengetahuan Palsu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"see_also","text":"Lihat juga 098.3 untuk buku hoax"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":2,"raw_title":"001.95 Deceptions, Hoaxes/Tipu Muslihat, Pengetahuan Palsu"}]'::jsonb,
            2,
            'Lihat juga 098.3 untuk buku hoax'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '001.96'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '001.96',
            'Kesalahan dalam Pengetahuan, Khayalan, Ilusi, Takhayul',
            'Errors, Delusions, Illusions',
            '001.96 Errors, Delusions, Illusions/Kesalahan dalam Pengetahuan, Khayalan, Ilusi, Takhayul',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '001.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"see_also","text":"Lihat juga 153.74 untuk ilusi ditinjau dari psikologi"},{"type":"note","text":"The Book (Buku)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":2,"raw_title":"001.96 Errors, Delusions, Illusions/Kesalahan dalam Pengetahuan, Khayalan, Ilusi, Takhayul"}]'::jsonb,
            2,
            'Lihat juga 153.74 untuk ilusi ditinjau dari psikologi
The Book (Buku)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.1',
            'Identifikasi Sistem',
            'System Identification',
            '003.1 System Identification/Identifikasi Sistem',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Menentukan suatu model matematis untuk suatu sistem dengan mengamati input-output"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.1 System Identification/Identifikasi Sistem"}]'::jsonb,
            4,
            'Sytems (Sistem)
Menentukan suatu model matematis untuk suatu sistem dengan mengamati input-output'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.2',
            'Peramal dan Ramalan, Futurologi',
            'Forecasting and Forecast, Futurology',
            '003.2 Forecasting and Forecast, Futurology/Peramal dan Ramalan, Futurologi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 133.3 untuk ramalan menurut cara-cara parapsikologi dan ilmu gaib"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.2 Forecasting and Forecast, Futurology/Peramal dan Ramalan, Futurologi"}]'::jsonb,
            4,
            'Sytems (Sistem)
Lihat juga 133.3 untuk ramalan menurut cara-cara parapsikologi dan ilmu gaib'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.3',
            'Model dan Simulasi Komputer',
            'Computer Modeling and Simulation',
            '003.3 Computer Modeling and Simulation/Model dan Simulasi Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini implementasi komputer untuk model matematis suatu sistem"},{"type":"see_also","text":"Lihat juga mulai 004 untuk ilmu komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.3 Computer Modeling and Simulation/Model dan Simulasi Komputer"}]'::jsonb,
            4,
            'Sytems (Sistem)
Kelaskan di sini implementasi komputer untuk model matematis suatu sistem
Lihat juga mulai 004 untuk ilmu komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.5',
            'Teori Komunikasi dan Kontrol, Bionik, Bionika',
            'Theory of Communication and Control, Bionics',
            '003.5 Theory of Communication and Control, Bionics/Teori Komunikasi dan Kontrol, Bionik, Bionika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini karya komprehensif tentang teori kontrol dan teori kendali"},{"type":"inclusion_note","text":"Termasuk cyber/cybernetics/sibernetik/sibernetika"},{"type":"see_also","text":"Lihat juga 302.2 untuk komunikasi ditinjau dari ilmu sosial"},{"type":"see_also","text":"Lihat juga 515.642 untuk teori kontrol ditinjau dari matematika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.5 Theory of Communication and Control, Bionics/Teori Komunikasi dan Kontrol, Bionik, Bionika"}]'::jsonb,
            4,
            'Sytems (Sistem)
Kelaskan di sini karya komprehensif tentang teori kontrol dan teori kendali
Termasuk cyber/cybernetics/sibernetik/sibernetika
Lihat juga 302.2 untuk komunikasi ditinjau dari ilmu sosial
Lihat juga 515.642 untuk teori kontrol ditinjau dari matematika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.52',
            'Teori Persepsi',
            'Perception Theory',
            '003.52 Perception Theory/Teori Persepsi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 121.34 untuk persepsi ditinjau dari filsafat"},{"type":"see_also","text":"Lihat juga 152.1 untuk persepsi manusia ditinjau dari psikologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.52 Perception Theory/Teori Persepsi"}]'::jsonb,
            4,
            'Sytems (Sistem)
Lihat juga 121.34 untuk persepsi ditinjau dari filsafat
Lihat juga 152.1 untuk persepsi manusia ditinjau dari psikologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.54',
            'Teori Informasi',
            'Information Theory',
            '003.54 Information Theory/Teori Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Teori yang berkaitan dengan ukuran kuantitas suatu informasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":4,"raw_title":"003.54 Information Theory/Teori Informasi"}]'::jsonb,
            4,
            'Sytems (Sistem)
Teori yang berkaitan dengan ukuran kuantitas suatu informasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.56',
            'Teori Pengambilan Keputusan',
            'Decision Theory',
            '003.56 Decision Theory/Teori Pengambilan Keputusan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 352.33 untuk pengambilan keputusan ditinjau dari administrasi negara"},{"type":"see_also","text":"Lihat juga 519.54 untuk teori keputusan ditinjau dari matematika"},{"type":"see_also","text":"Lihat juga 658.403 untuk manajemen pengambilan keputusan"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":5,"raw_title":"003.56 Decision Theory/Teori Pengambilan Keputusan"}]'::jsonb,
            5,
            'Sytems (Sistem)
Lihat juga 352.33 untuk pengambilan keputusan ditinjau dari administrasi negara
Lihat juga 519.54 untuk teori keputusan ditinjau dari matematika
Lihat juga 658.403 untuk manajemen pengambilan keputusan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.7',
            'Macam-Macam System',
            'Kinds of Systems',
            '003.7 Kinds of Systems/Macam-Macam System',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini stochastic system, distributed-parameter system"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":5,"raw_title":"003.7 Kinds of Systems/Macam-Macam System"}]'::jsonb,
            5,
            'Sytems (Sistem)
Kelaskan di sini stochastic system, distributed-parameter system'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.72',
            'Teori Jaringan',
            'Network Theory',
            '003.72 Network Theory/Teori Jaringan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"exclusion_note","text":"Jangan gunakan untuk jaringan komputer; kelaskan di nomor 004.65"},{"type":"see_also","text":"Lihat juga 621.3821 untuk jaringan komunikasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":5,"raw_title":"003.72 Network Theory/Teori Jaringan"}]'::jsonb,
            5,
            'Sytems (Sistem)
Jangan gunakan untuk jaringan komputer; kelaskan di nomor 004.65
Lihat juga 621.3821 untuk jaringan komunikasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '003.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '003.8',
            'Sistem yang Dibedakan Menurut Waktu',
            'Systems Distinguished in Relation to Time',
            '003.8 Systems Distinguished in Relation to Time/Sistem yang Dibedakan Menurut Waktu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '003' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini discrate-time systems, dynamic systems, chaotic systems"},{"type":"note","text":"Computer Science, Computer Programming, Programs Data, Special Computer Methods (Ilmu Komputer, Pemrograman Komputer, Program Data,"},{"type":"note","text":"Metode Komputer Khusus)"},{"type":"note","text":"Computer Science (Ilmu Komputer)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":5,"raw_title":"003.8 Systems Distinguished in Relation to Time/Sistem yang Dibedakan Menurut Waktu"}]'::jsonb,
            5,
            'Sytems (Sistem)
Kelaskan di sini discrate-time systems, dynamic systems, chaotic systems
Computer Science, Computer Programming, Programs Data, Special Computer Methods (Ilmu Komputer, Pemrograman Komputer, Program Data,
Metode Komputer Khusus)
Computer Science (Ilmu Komputer)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.01 - 004.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.01 - 004.09',
            'Standard Subdivisions of Computer Science ( Tabel 1 Subdivisi Standar dari Ilmu Komputer)',
            NULL,
            '004.01 - 004.09 Standard Subdivisions of Computer Science ( Tabel 1 Subdivisi Standar dari Ilmu Komputer)',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.01 - 004.09 Standard Subdivisions of Computer Science ( Tabel 1 Subdivisi Standar dari Ilmu Komputer)"}]'::jsonb,
            6,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.01',
            'Filsafat dan Teori Ilmu Komputer',
            'Philosophy and Theory of Computers',
            '004.01 Philosophy and Theory of Computers/Filsafat dan Teori Ilmu Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":6,"raw_title":"004.01 Philosophy and Theory of Computers/Filsafat dan Teori Ilmu Komputer"}]'::jsonb,
            6,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.03',
            'Kamus Komputer, Ensiklopedia Komputer, Konkordans Komputer',
            'Dictionaries, Encyclopedias, Concordances of Computer Science',
            '004.03 Dictionaries, Encyclopedias, Concordances of Computer Science/Kamus Komputer, Ensiklopedia Komputer, Konkordans Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini kamus teknik informatika, ensiklopedia teknik informatika, konkordans teknik informatika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.03 Dictionaries, Encyclopedias, Concordances of Computer Science/Kamus Komputer, Ensiklopedia Komputer, Konkordans Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)
Kelaskan di sini kamus teknik informatika, ensiklopedia teknik informatika, konkordans teknik informatika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.05',
            'Terbitan Berseri Ilmu Komputer dan Teknik Informatika, Terbitan Berkala Ilmu Komputer dan',
            'Serial Publications of Computer Science',
            '004.05 Serial Publications of Computer Science/Terbitan Berseri Ilmu Komputer dan Teknik Informatika, Terbitan Berkala Ilmu Komputer dan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Teknik Informatika"},{"type":"scope_note","text":"Kelaskan di sini majalah ilmu komputer dan teknik informatika, jurnal ilmu komputer dan teknik informatika, buletin ilmu komputer dan teknik"},{"type":"note","text":"informatika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.05 Serial Publications of Computer Science/Terbitan Berseri Ilmu Komputer dan Teknik Informatika, Terbitan Berkala Ilmu Komputer dan"}]'::jsonb,
            7,
            'Sytems (Sistem)
Teknik Informatika
Kelaskan di sini majalah ilmu komputer dan teknik informatika, jurnal ilmu komputer dan teknik informatika, buletin ilmu komputer dan teknik
informatika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.07',
            'Pendidikan Ilmu Komputer, Pelatihan Ilmu Komputer',
            'Computer Science Education',
            '004.07 Computer Science Education/Pendidikan Ilmu Komputer, Pelatihan Ilmu Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pendidikan komputer, pendidikan teknik informatika, pelatihan komputer, pelatihan teknik informatika"},{"type":"exclusion_note","text":"Jangan gunakan untuk pendidikan pemrograman komputer; kelaskan di nomor 005.107"},{"type":"see_also","text":"Lihat juga 371.334 untuk pembelajaran berbasis komputer ditinjau dari ilmu pendidikan"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.07 Computer Science Education/Pendidikan Ilmu Komputer, Pelatihan Ilmu Komputer"}]'::jsonb,
            7,
            'Sytems (Sistem)
Kelaskan di sini pendidikan komputer, pendidikan teknik informatika, pelatihan komputer, pelatihan teknik informatika
Jangan gunakan untuk pendidikan pemrograman komputer; kelaskan di nomor 005.107
Lihat juga 371.334 untuk pembelajaran berbasis komputer ditinjau dari ilmu pendidikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.08',
            'Komputer dan Manusia, Komputer untuk Kelompok Orang Tertentu',
            'Computer and Human',
            '004.08 Computer and Human/Komputer dan Manusia, Komputer untuk Kelompok Orang Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":7,"raw_title":"004.08 Computer and Human/Komputer dan Manusia, Komputer untuk Kelompok Orang Tertentu"}]'::jsonb,
            7,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.09',
            'Sejarah Ilmu Komputer, Lokasi Geografis Tertentu Ilmu Komputer',
            'History and Geographic Treatment of Computer',
            '004.09 History and Geographic Treatment of Computer/Sejarah Ilmu Komputer, Lokasi Geografis Tertentu Ilmu Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini sejarah komputer, sejarah teknik informatika"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan"},{"type":"example","text":"Contoh: ilmu komputer di Indonesia 004.09598, sejarah komputer di indonesia 004.09598"},{"type":"exclusion_note","text":"Jangan gunakan untuk sejarah pemrograman komputer; kelaskan di nomor 005.109"},{"type":"see_also","text":"Lihat juga 770.9 untuk sejarah seni komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.09 History and Geographic Treatment of Computer/Sejarah Ilmu Komputer, Lokasi Geografis Tertentu Ilmu Komputer"}]'::jsonb,
            8,
            'Sytems (Sistem)
Kelaskan di sini sejarah komputer, sejarah teknik informatika
Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan
Contoh: ilmu komputer di Indonesia 004.09598, sejarah komputer di indonesia 004.09598
Jangan gunakan untuk sejarah pemrograman komputer; kelaskan di nomor 005.109
Lihat juga 770.9 untuk sejarah seni komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.1',
            'Karya Umum tentang Tipe-tipe Khusus Komputer',
            'General Works on Specific Types of Computers',
            '004.1 General Works on Specific Types of Computers/Karya Umum tentang Tipe-tipe Khusus Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini digital computer/komputer digital"},{"type":"see_also","text":"Lihat juga 621.39 untuk teknik komputer dan teknik elektronik komputer digital"},{"type":"see_also","text":"Lihat juga mulai 776 untuk seni komputer dan seni digital"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":8,"raw_title":"004.1 General Works on Specific Types of Computers/Karya Umum tentang Tipe-tipe Khusus Komputer"}]'::jsonb,
            8,
            'Sytems (Sistem)
Kelaskan di sini digital computer/komputer digital
Lihat juga 621.39 untuk teknik komputer dan teknik elektronik komputer digital
Lihat juga mulai 776 untuk seni komputer dan seni digital'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.11',
            'Superkomputer, Super Komputer',
            'Supercomputers',
            '004.11 Supercomputers/Superkomputer, Super Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 005.21 untuk pemrograman untuk superkomputer"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik superkomputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.11 Supercomputers/Superkomputer, Super Komputer"}]'::jsonb,
            9,
            'Sytems (Sistem)
Lihat juga 005.21 untuk pemrograman untuk superkomputer
Lihat juga 621.391 untuk teknik superkomputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.12',
            'Komputer Mainframe',
            'Mainframe Computers',
            '004.12 Mainframe Computers/Komputer Mainframe',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik mainframe komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.12 Mainframe Computers/Komputer Mainframe"}]'::jsonb,
            9,
            'Sytems (Sistem)
Lihat juga 621.391 untuk teknik mainframe komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.14',
            'Komputer Midrange, Komputer Mini',
            'Midrange Computers',
            '004.14 Midrange Computers/Komputer Midrange, Komputer Mini',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik midrange komputer, teknik komputer mini"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.14 Midrange Computers/Komputer Midrange, Komputer Mini"}]'::jsonb,
            9,
            'Sytems (Sistem)
Lihat juga 621.391 untuk teknik midrange komputer, teknik komputer mini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.16',
            'PC, Komputer Personal, Komputer Mikro, Mikroprosesor',
            'Personal Computers, Microprocessors',
            '004.16 Personal Computers, Microprocessors/PC, Komputer Personal, Komputer Mikro, Mikroprosesor',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini laptop, notebook, komputer tablet, komputer jinjing"},{"type":"see_also","text":"Lihat juga 005.18 untuk pemrograman mikro"},{"type":"see_also","text":"Lihat juga 005.26 untuk pemrograman untuk komputer personal"},{"type":"see_also","text":"Lihat juga 005.36 untuk perangkat lunak untuk komputer personal"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik komputer personal, teknik komputer mikro"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.16 Personal Computers, Microprocessors/PC, Komputer Personal, Komputer Mikro, Mikroprosesor"}]'::jsonb,
            9,
            'Sytems (Sistem)
Kelaskan di sini laptop, notebook, komputer tablet, komputer jinjing
Lihat juga 005.18 untuk pemrograman mikro
Lihat juga 005.26 untuk pemrograman untuk komputer personal
Lihat juga 005.36 untuk perangkat lunak untuk komputer personal
Lihat juga 621.391 untuk teknik komputer personal, teknik komputer mikro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.19',
            'Komputer Hibrida dan Komputer Analog',
            'Hybrid and Analog Computers',
            '004.19 Hybrid and Analog Computers/Komputer Hibrida dan Komputer Analog',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini analog komputer"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik komputer analog dan komputer hibrida"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.19 Hybrid and Analog Computers/Komputer Hibrida dan Komputer Analog"}]'::jsonb,
            9,
            'Sytems (Sistem)
Kelaskan di sini analog komputer
Lihat juga 621.391 untuk teknik komputer analog dan komputer hibrida'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.2',
            'Sistem Analisis dan Desain Komputer, Arsitektur Komputer',
            'Systems Analysis and Computer Design, Computer Architecture',
            '004.2 Systems Analysis and Computer Design, Computer Architecture/Sistem Analisis dan Desain Komputer, Arsitektur Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"exclusion_note","text":"Jangan gunakan untuk sistem analisis dan desain komputer saja; kelaskan di nomor 004.21"},{"type":"exclusion_note","text":"Jangan gunakan untuk arsitektur komputer saja; kelaskan di nomor 004.22"},{"type":"see_also","text":"Lihat juga 621.392 untuk teknik sistem analisis dan desain komputer dan teknik arsitektur komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.2 Systems Analysis and Computer Design, Computer Architecture/Sistem Analisis dan Desain Komputer, Arsitektur Komputer"}]'::jsonb,
            9,
            'Sytems (Sistem)
Jangan gunakan untuk sistem analisis dan desain komputer saja; kelaskan di nomor 004.21
Jangan gunakan untuk arsitektur komputer saja; kelaskan di nomor 004.22
Lihat juga 621.392 untuk teknik sistem analisis dan desain komputer dan teknik arsitektur komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.21',
            'Sistem Analisis Komputer, Desain Komputer',
            'Systems Analysis and Computer Design',
            '004.21 Systems Analysis and Computer Design/Sistem Analisis Komputer, Desain Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 621.392 untuk bahasa deskripsi hardware"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":9,"raw_title":"004.21 Systems Analysis and Computer Design/Sistem Analisis Komputer, Desain Komputer"}]'::jsonb,
            9,
            'Sytems (Sistem)
Lihat juga 621.392 untuk bahasa deskripsi hardware'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.22',
            'Arsitektur Komputer',
            'Computer Architecture',
            '004.22 Computer Architecture/Arsitektur Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.22 Computer Architecture/Arsitektur Komputer"}]'::jsonb,
            10,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.24',
            'Evaluasi Daya Guna Komputer, Performa Komputer',
            'Computer Performance Evaluation',
            '004.24 Computer Performance Evaluation/Evaluasi Daya Guna Komputer, Performa Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.24 Computer Performance Evaluation/Evaluasi Daya Guna Komputer, Performa Komputer"}]'::jsonb,
            10,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.3',
            'Prosessing Mode, Pengolahan Data Elektronis',
            'Processing Modes',
            '004.3 Processing Modes/Prosessing Mode, Pengolahan Data Elektronis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini batch, multiprogramming, processor/prosesor"},{"type":"inclusion_note","text":"Termasuk macam-macam prosesor seperti intel, celeron, AMD, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.3 Processing Modes/Prosessing Mode, Pengolahan Data Elektronis"}]'::jsonb,
            10,
            'Sytems (Sistem)
Kelaskan di sini batch, multiprogramming, processor/prosesor
Termasuk macam-macam prosesor seperti intel, celeron, AMD, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.33',
            'Proses Waktu Sebenarnya',
            'Real Time Processing',
            '004.33 Real Time Processing/Proses Waktu Sebenarnya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 006.7 untuk komputer interaktif"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.33 Real Time Processing/Proses Waktu Sebenarnya"}]'::jsonb,
            10,
            'Sytems (Sistem)
Lihat juga 006.7 untuk komputer interaktif'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.35'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.35',
            'Komputer Multiproses',
            'Multiprocessing',
            '004.35 Multiprocessing/Komputer Multiproses',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini cluster computing"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.35 Multiprocessing/Komputer Multiproses"}]'::jsonb,
            10,
            'Sytems (Sistem)
Kelaskan di sini cluster computing'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.36',
            'Proses Terdistribusi',
            'Distributed Processing',
            '004.36 Distributed Processing/Proses Terdistribusi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini server, client server computing, web server, grid computing"},{"type":"exclusion_note","text":"Jangan gunakan untuk web services; kelaskan di nomor 006.78"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.36 Distributed Processing/Proses Terdistribusi"}]'::jsonb,
            10,
            'Sytems (Sistem)
Kelaskan di sini server, client server computing, web server, grid computing
Jangan gunakan untuk web services; kelaskan di nomor 006.78'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.5',
            'Penyimpanan',
            'Storage',
            '004.5 Storage/Penyimpanan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini virtual memory"},{"type":"see_also","text":"Lihat juga 621.397 untuk teknik penyimpanan komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.5 Storage/Penyimpanan"}]'::jsonb,
            10,
            'Sytems (Sistem)
Kelaskan di sini virtual memory
Lihat juga 621.397 untuk teknik penyimpanan komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.53',
            'Penyimpanan Internal',
            'Internal Storage, Main Memory',
            '004.53 Internal Storage, Main Memory/Penyimpanan Internal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini metal oxide semiconductor/MOS, random access memory/RAM, read only memory/ROM"},{"type":"see_also","text":"Lihat juga 621.397 untuk teknik penyimpanan internal komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.53 Internal Storage, Main Memory/Penyimpanan Internal"}]'::jsonb,
            10,
            'Sytems (Sistem)
Kelaskan di sini metal oxide semiconductor/MOS, random access memory/RAM, read only memory/ROM
Lihat juga 621.397 untuk teknik penyimpanan internal komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.56',
            'Penyimpanan Eksternal',
            'External Storage',
            '004.56 External Storage/Penyimpanan Eksternal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":10,"raw_title":"004.56 External Storage/Penyimpanan Eksternal"}]'::jsonb,
            10,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.6',
            'Antarmuka Komputer dan Komunikasi Antarmuka Komputer',
            'Interfacing and Communications',
            '004.6 Interfacing and Communications/Antarmuka Komputer dan Komunikasi Antarmuka Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Peralatan yang menghubungkan komputer dengan peripheral device atau dengan komputer lain"},{"type":"scope_note","text":"Kelaskan di sini karya interdisipliner tentang komunikasi komputer"},{"type":"inclusion_note","text":"Termasuk data communications/komunikasi data komputer, wired communications/komunikasi data komputer dengan kabel, wireless fidelity/wi-"},{"type":"note","text":"fi/wifi, hot spot area, wireless communiactions/komunikasi data nirkabel/komunikasi data komputer tanpa kabel"},{"type":"exclusion_note","text":"Jangan gunakan untuk komunikasi antardata komputer; kelaskan di nomor 005.71"},{"type":"see_also","text":"Lihat juga 384.5 untuk komunikasi nirkabel"},{"type":"see_also","text":"Lihat juga 621.382 untuk komunikasi digital dan telekomunikasi digital"},{"type":"see_also","text":"Lihat juga 621.398 untuk teknik antarmuka komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.6 Interfacing and Communications/Antarmuka Komputer dan Komunikasi Antarmuka Komputer"}]'::jsonb,
            11,
            'Sytems (Sistem)
Peralatan yang menghubungkan komputer dengan peripheral device atau dengan komputer lain
Kelaskan di sini karya interdisipliner tentang komunikasi komputer
Termasuk data communications/komunikasi data komputer, wired communications/komunikasi data komputer dengan kabel, wireless fidelity/wi-
fi/wifi, hot spot area, wireless communiactions/komunikasi data nirkabel/komunikasi data komputer tanpa kabel
Jangan gunakan untuk komunikasi antardata komputer; kelaskan di nomor 005.71
Lihat juga 384.5 untuk komunikasi nirkabel
Lihat juga 621.382 untuk komunikasi digital dan telekomunikasi digital
Lihat juga 621.398 untuk teknik antarmuka komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.64'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.64',
            'Komputer Kontrol Unit',
            'Control Units',
            '004.64 Control Units/Komputer Kontrol Unit',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 629.895 untuk teknologi kontrol komputerisasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.64 Control Units/Komputer Kontrol Unit"}]'::jsonb,
            11,
            'Sytems (Sistem)
Lihat juga 629.895 untuk teknologi kontrol komputerisasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.65'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.65',
            'Jaringan Komunikasi Komputer',
            'Computer Communications Networks',
            '004.65 Computer Communications Networks/Jaringan Komunikasi Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini arsitektur jaringan komputer, sistem analisis jaringan komputer, desain jaringan komputer, topologi jaringan komputer, konfigurasi"},{"type":"note","text":"jaringan komputer"},{"type":"inclusion_note","text":"Termasuk mikrotik router"},{"type":"see_also","text":"Lihat juga 621.3821 untuk teknik jaringan komunikasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.65 Computer Communications Networks/Jaringan Komunikasi Komputer"}]'::jsonb,
            11,
            'Sytems (Sistem)
Kelaskan di sini arsitektur jaringan komputer, sistem analisis jaringan komputer, desain jaringan komputer, topologi jaringan komputer, konfigurasi
jaringan komputer
Termasuk mikrotik router
Lihat juga 621.3821 untuk teknik jaringan komunikasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.66',
            'Metode Transmisi Data',
            'Data Transmission Modes and Data Switching Methods',
            '004.66 Data Transmission Modes and Data Switching Methods/Metode Transmisi Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.66 Data Transmission Modes and Data Switching Methods/Metode Transmisi Data"}]'::jsonb,
            11,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.67'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.67',
            'Wide Area Network',
            'Wide Area Networks, WAN',
            '004.67 Wide Area Networks, WAN/Wide Area Network',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":11,"raw_title":"004.67 Wide Area Networks, WAN/Wide Area Network"}]'::jsonb,
            11,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.68',
            'Local Area Network',
            'Local Area Network, LAN',
            '004.68 Local Area Network, LAN/Local Area Network',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini personal area network"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":12,"raw_title":"004.68 Local Area Network, LAN/Local Area Network"}]'::jsonb,
            12,
            'Sytems (Sistem)
Kelaskan di sini personal area network'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.7',
            'Periferal',
            'Peripherals',
            '004.7 Peripherals/Periferal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini I/O (Input/Output)"},{"type":"see_also","text":"Lihat juga 621.3984 untuk teknik periferal komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"004.7 Peripherals/Periferal"}]'::jsonb,
            13,
            'Sytems (Sistem)
Kelaskan di sini I/O (Input/Output)
Lihat juga 621.3984 untuk teknik periferal komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.75',
            'Terminal Komputer',
            'Computer Terminals',
            '004.75 Computer Terminals/Terminal Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 621.3985 untuk teknik terminal komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"004.75 Computer Terminals/Terminal Komputer"}]'::jsonb,
            13,
            'Sytems (Sistem)
Lihat juga 621.3985 untuk teknik terminal komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.76',
            'Periferal Input',
            'Input Peripherals',
            '004.76 Input Peripherals/Periferal Input',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini keyboard, mouse komputer, joystick, card reader"},{"type":"inclusion_note","text":"Termasuk touchtone computer/touchscreen computer/komputer layar sentuh"},{"type":"see_also","text":"Lihat juga 621.3986 untuk teknik periferal input dan teknologi layar sentuh"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"004.76 Input Peripherals/Periferal Input"}]'::jsonb,
            13,
            'Sytems (Sistem)
Kelaskan di sini keyboard, mouse komputer, joystick, card reader
Termasuk touchtone computer/touchscreen computer/komputer layar sentuh
Lihat juga 621.3986 untuk teknik periferal input dan teknologi layar sentuh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.77'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.77',
            'Periferal Output',
            'Output Peripherals',
            '004.77 Output Peripherals/Periferal Output',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini screen, monitor, printer"},{"type":"see_also","text":"Lihat juga 621.3987 untuk teknik periferal output"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"004.77 Output Peripherals/Periferal Output"}]'::jsonb,
            13,
            'Sytems (Sistem)
Kelaskan di sini screen, monitor, printer
Lihat juga 621.3987 untuk teknik periferal output'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '004.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '004.9',
            'Pemrosesan Data Non Elektronik',
            'Nonelectronic Data Processing',
            '004.9 Nonelectronic Data Processing/Pemrosesan Data Non Elektronik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '004' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"note","text":"Computer Programming (Pemrograman Komputer)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":13,"raw_title":"004.9 Nonelectronic Data Processing/Pemrosesan Data Non Elektronik"}]'::jsonb,
            13,
            'Sytems (Sistem)
Computer Programming (Pemrograman Komputer)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.1',
            'Pemrograman',
            'Programming',
            '005.1 Programming/Pemrograman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini aplikasi framework, pemrograman aplikasi, software engineering/rekayasa software, algoritma komputer, rekayasa perangkat"},{"type":"note","text":"lunak/RPL"},{"type":"see_also","text":"Lihat juga 006.31 untuk algoritma genetika"},{"type":"see_also","text":"Lihat juga 518.1 untuk algoritma ditinjau dari matematika"},{"type":"see_also","text":"Lihat juga 519.1 untuk pemrograman ditinjau dari matematika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.1 Programming/Pemrograman"}]'::jsonb,
            14,
            'Sytems (Sistem)
Kelaskan di sini aplikasi framework, pemrograman aplikasi, software engineering/rekayasa software, algoritma komputer, rekayasa perangkat
lunak/RPL
Lihat juga 006.31 untuk algoritma genetika
Lihat juga 518.1 untuk algoritma ditinjau dari matematika
Lihat juga 519.1 untuk pemrograman ditinjau dari matematika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.101 - 005.109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.101 - 005.109',
            'Standard Subdivisions of Computer Programming ( Tabel 1 Subdivisi Standar dari Pemrograman Komputer)',
            NULL,
            '005.101 - 005.109 Standard Subdivisions of Computer Programming ( Tabel 1 Subdivisi Standar dari Pemrograman Komputer)',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":14,"raw_title":"005.101 - 005.109 Standard Subdivisions of Computer Programming ( Tabel 1 Subdivisi Standar dari Pemrograman Komputer)"}]'::jsonb,
            14,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.11'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.11',
            'Pemrograman Khusus',
            'Special Programming',
            '005.11 Special Programming/Pemrograman Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.11 Special Programming/Pemrograman Khusus"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.12',
            'Sistem Analisis Perangkat Lunak, Desain Perangkat Lunak',
            'Software System Analysis and Design',
            '005.12 Software System Analysis and Design/Sistem Analisis Perangkat Lunak, Desain Perangkat Lunak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":15,"raw_title":"005.12 Software System Analysis and Design/Sistem Analisis Perangkat Lunak, Desain Perangkat Lunak"}]'::jsonb,
            15,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.13',
            'Bahasa Pemrograman',
            'Language Programming',
            '005.13 Language Programming/Bahasa Pemrograman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini coding of programs, source code/kode program"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.13 Language Programming/Bahasa Pemrograman"}]'::jsonb,
            16,
            'Sytems (Sistem)
Kelaskan di sini coding of programs, source code/kode program'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.14',
            'Verifikasi Perangkat Lunak, Uji Coba Perangkat Lunak, Pengukuran Perangkat Lunak',
            'Verification, Testing, Measurement Software',
            '005.14 Verification, Testing, Measurement Software/Verifikasi Perangkat Lunak, Uji Coba Perangkat Lunak, Pengukuran Perangkat Lunak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini debugging"},{"type":"inclusion_note","text":"Termasuk software metric"},{"type":"see_also","text":"Lihat juga 005.30278 evaluasi perangkat lunak"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.14 Verification, Testing, Measurement Software/Verifikasi Perangkat Lunak, Uji Coba Perangkat Lunak, Pengukuran Perangkat Lunak"}]'::jsonb,
            16,
            'Sytems (Sistem)
Kelaskan di sini debugging
Termasuk software metric
Lihat juga 005.30278 evaluasi perangkat lunak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.15',
            'Persiapan Dokumentasi Pemrograman',
            'Preparation of Program Documentation',
            '005.15 Preparation of Program Documentation/Persiapan Dokumentasi Pemrograman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini manual/petunjuk program"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.15 Preparation of Program Documentation/Persiapan Dokumentasi Pemrograman"}]'::jsonb,
            16,
            'Sytems (Sistem)
Kelaskan di sini manual/petunjuk program'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.16',
            'Perawatan Program, Perawatan Perangkat Lunak',
            'Program Maintenance, Software Maintenance',
            '005.16 Program Maintenance, Software Maintenance/Perawatan Program, Perawatan Perangkat Lunak',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"exclusion_note","text":"Jangan gunakan untuk perawatan komputer; kelaskan di nomor 004.0288"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.16 Program Maintenance, Software Maintenance/Perawatan Program, Perawatan Perangkat Lunak"}]'::jsonb,
            16,
            'Sytems (Sistem)
Jangan gunakan untuk perawatan komputer; kelaskan di nomor 004.0288'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.18',
            'Pemrograman Mikro',
            'Microprogramming, Microprogram, Microcode',
            '005.18 Microprogramming, Microprogram, Microcode/Pemrograman Mikro',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 004.16 untuk mikroprosesor"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":16,"raw_title":"005.18 Microprogramming, Microprogram, Microcode/Pemrograman Mikro"}]'::jsonb,
            16,
            'Sytems (Sistem)
Lihat juga 004.16 untuk mikroprosesor'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.2',
            'Pemrograman untuk Tipe Komputer Tertentu',
            'Programming for Specific Computers',
            '005.2 Programming for Specific Computers/Pemrograman untuk Tipe Komputer Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.2 Programming for Specific Computers/Pemrograman untuk Tipe Komputer Tertentu"}]'::jsonb,
            17,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.21',
            'Pemrograman untuk Superkomputer',
            'Programming for Supercomputers',
            '005.21 Programming for Supercomputers/Pemrograman untuk Superkomputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 004.11 untuk superkomputer"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik superkomputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.21 Programming for Supercomputers/Pemrograman untuk Superkomputer"}]'::jsonb,
            17,
            'Sytems (Sistem)
Lihat juga 004.11 untuk superkomputer
Lihat juga 621.391 untuk teknik superkomputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.22',
            'Pemrograman untuk Komputer Mainframe',
            'Programming for Mainframe Computers',
            '005.22 Programming for Mainframe Computers/Pemrograman untuk Komputer Mainframe',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk IBM systems"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.22 Programming for Mainframe Computers/Pemrograman untuk Komputer Mainframe"}]'::jsonb,
            17,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk IBM systems'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.24',
            'Pemrograman untuk Komputer Midrange',
            'Programming for Midrange Computers',
            '005.24 Programming for Midrange Computers/Pemrograman untuk Komputer Midrange',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk minicomputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.24 Programming for Midrange Computers/Pemrograman untuk Komputer Midrange"}]'::jsonb,
            17,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk minicomputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.25',
            'Pemrograman untuk Komputer Handheld',
            'Programming for Handheld Computers',
            '005.25 Programming for Handheld Computers/Pemrograman untuk Komputer Handheld',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk Palm OS"},{"type":"inclusion_note","text":"Termasuk pemrograman untuk Android"},{"type":"exclusion_note","text":"Jangan gunakan untuk Android sebagai sistem operasi komputer; kelaskan di nomor 005.432"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.25 Programming for Handheld Computers/Pemrograman untuk Komputer Handheld"}]'::jsonb,
            17,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk Palm OS
Termasuk pemrograman untuk Android
Jangan gunakan untuk Android sebagai sistem operasi komputer; kelaskan di nomor 005.432'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.26'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.26',
            'Pemrograman untuk Komputer Personal',
            'Programming for Personal Computers',
            '005.26 Programming for Personal Computers/Pemrograman untuk Komputer Personal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk microcomputer"},{"type":"see_also","text":"Lihat juga 004.16 untuk komputer personal"},{"type":"see_also","text":"Lihat juga 005.36 untuk perangkat lunak untuk komputer personal"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik komputer personal"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":17,"raw_title":"005.26 Programming for Personal Computers/Pemrograman untuk Komputer Personal"}]'::jsonb,
            17,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk microcomputer
Lihat juga 004.16 untuk komputer personal
Lihat juga 005.36 untuk perangkat lunak untuk komputer personal
Lihat juga 621.391 untuk teknik komputer personal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.27'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.27',
            'Pemrograman untuk Mode Proses',
            'Programming for Processing Modes',
            '005.27 Programming for Processing Modes/Pemrograman untuk Mode Proses',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.27 Programming for Processing Modes/Pemrograman untuk Mode Proses"}]'::jsonb,
            18,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.29'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.29',
            'Pemrograman untuk Komputer Hybrid, Pemrograman untuk Komputer Analog',
            'Programming for Hybrid and Analog Computers',
            '005.29 Programming for Hybrid and Analog Computers/Pemrograman untuk Komputer Hybrid, Pemrograman untuk Komputer Analog',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.29 Programming for Hybrid and Analog Computers/Pemrograman untuk Komputer Hybrid, Pemrograman untuk Komputer Analog"}]'::jsonb,
            18,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.3',
            'Program, Perangkat Lunak, Firmware, Middleware',
            'Programs, Software, Firmware, Middleware',
            '005.3 Programs, Software, Firmware, Middleware/Program, Perangkat Lunak, Firmware, Middleware',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini application programs/program aplikasi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":18,"raw_title":"005.3 Programs, Software, Firmware, Middleware/Program, Perangkat Lunak, Firmware, Middleware"}]'::jsonb,
            18,
            'Sytems (Sistem)
Kelaskan di sini application programs/program aplikasi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.36'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.36',
            'Perangkat Lunak untuk Komputer Personal',
            'Software for Personal Computers',
            '005.36 Software for Personal Computers/Perangkat Lunak untuk Komputer Personal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini program aplikasi, program terintegrasi, sistem informasi"},{"type":"see_also","text":"Lihat juga 004.16 untuk komputer personal"},{"type":"see_also","text":"Lihat juga 005.26 untuk pemrograman untuk komputer personal"},{"type":"see_also","text":"Lihat juga 621.391 untuk teknik komputer personal"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":19,"raw_title":"005.36 Software for Personal Computers/Perangkat Lunak untuk Komputer Personal"}]'::jsonb,
            19,
            'Sytems (Sistem)
Kelaskan di sini program aplikasi, program terintegrasi, sistem informasi
Lihat juga 004.16 untuk komputer personal
Lihat juga 005.26 untuk pemrograman untuk komputer personal
Lihat juga 621.391 untuk teknik komputer personal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.4',
            'Sistem Pemrograman',
            'System Programming',
            '005.4 System Programming/Sistem Pemrograman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini pemrograman untuk memproduksi operating system"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.4 System Programming/Sistem Pemrograman"}]'::jsonb,
            20,
            'Sytems (Sistem)
Kelaskan di sini pemrograman untuk memproduksi operating system'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.43',
            'Perangkat Lunak Sistem, Sistem Operasi',
            'System Programs, Operating System',
            '005.43 System Programs, Operating System/Perangkat Lunak Sistem, Sistem Operasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini system software/perangkat lunak sistem, utility programs/program utilitas"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.43 System Programs, Operating System/Perangkat Lunak Sistem, Sistem Operasi"}]'::jsonb,
            20,
            'Sytems (Sistem)
Kelaskan di sini system software/perangkat lunak sistem, utility programs/program utilitas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.44',
            'Sistem Operasi untuk Tipe Komputer Tertentu',
            'Operating System for Specific Types of Computers',
            '005.44 Operating System for Specific Types of Computers/Sistem Operasi untuk Tipe Komputer Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.44 Operating System for Specific Types of Computers/Sistem Operasi untuk Tipe Komputer Tertentu"}]'::jsonb,
            20,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.45',
            'Penerjemah Bahasa Pemrograman',
            'Programming Language Translators',
            '005.45 Programming Language Translators/Penerjemah Bahasa Pemrograman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini software generator"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.45 Programming Language Translators/Penerjemah Bahasa Pemrograman"}]'::jsonb,
            20,
            'Sytems (Sistem)
Kelaskan di sini software generator'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.5',
            'Program Aplikasi dengan Kegunaan Umum',
            'General Purpose Application Programs',
            '005.5 General Purpose Application Programs/Program Aplikasi dengan Kegunaan Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan integrated programs/integrated software, perangkat lunak terintegrasi"},{"type":"example","text":"Contoh: Microsoft Office, OpenOffice, Macromedia Flash, Macromedia Dreamweaver, game komputer, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":20,"raw_title":"005.5 General Purpose Application Programs/Program Aplikasi dengan Kegunaan Umum"}]'::jsonb,
            20,
            'Sytems (Sistem)
Kelaskan integrated programs/integrated software, perangkat lunak terintegrasi
Contoh: Microsoft Office, OpenOffice, Macromedia Flash, Macromedia Dreamweaver, game komputer, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.52',
            'Perangkat Lunak Pengolah Kata',
            'Word Processing Software',
            '005.52 Word Processing Software/Perangkat Lunak Pengolah Kata',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini text editor"},{"type":"example","text":"Contoh: Microsoft Office Word, Wordperfect, OpenOffice Writer, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.52 Word Processing Software/Perangkat Lunak Pengolah Kata"}]'::jsonb,
            21,
            'Sytems (Sistem)
Kelaskan di sini text editor
Contoh: Microsoft Office Word, Wordperfect, OpenOffice Writer, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.54',
            'Perangkat Lunak Pengolah Lembar',
            'Electronic Spraedsheets Software',
            '005.54 Electronic Spraedsheets Software/Perangkat Lunak Pengolah Lembar',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Microsoft Office Excel, OpenOffice Calc, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.54 Electronic Spraedsheets Software/Perangkat Lunak Pengolah Lembar"}]'::jsonb,
            21,
            'Sytems (Sistem)
Contoh: Microsoft Office Excel, OpenOffice Calc, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.55',
            'Perangkat Lunak Statistik',
            'Statistical Software',
            '005.55 Statistical Software/Perangkat Lunak Statistik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: SAS/STAT, Statistical Package for the Social Sciences/SPSS, dan lain-lain"},{"type":"see_also","text":"Lihat juga 001.422 untuk metode statistik"},{"type":"see_also","text":"Lihat juga 310 untuk statistik umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.55 Statistical Software/Perangkat Lunak Statistik"}]'::jsonb,
            21,
            'Sytems (Sistem)
Contoh: SAS/STAT, Statistical Package for the Social Sciences/SPSS, dan lain-lain
Lihat juga 001.422 untuk metode statistik
Lihat juga 310 untuk statistik umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.57'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.57',
            'Perangkat Lunak Manajemen Informasi Pribadi',
            'Personal Information Management Software',
            '005.57 Personal Information Management Software/Perangkat Lunak Manajemen Informasi Pribadi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini perangkat lunak pengelola alamat, perangkat lunak jadwal pribadi"},{"type":"example","text":"Contoh: Microsoft Office Outlook, Microsoft Office OneNote, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.57 Personal Information Management Software/Perangkat Lunak Manajemen Informasi Pribadi"}]'::jsonb,
            21,
            'Sytems (Sistem)
Kelaskan di sini perangkat lunak pengelola alamat, perangkat lunak jadwal pribadi
Contoh: Microsoft Office Outlook, Microsoft Office OneNote, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.58'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.58',
            'Perangkat Lunak Presentasi',
            'Presentation Software',
            '005.58 Presentation Software/Perangkat Lunak Presentasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"example","text":"Contoh: Microsoft Office PowerPoint, OpenOffice Impress, Prezi, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.58 Presentation Software/Perangkat Lunak Presentasi"}]'::jsonb,
            21,
            'Sytems (Sistem)
Contoh: Microsoft Office PowerPoint, OpenOffice Impress, Prezi, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.7',
            'Data dalam Sistem Komputer',
            'Data in Computer Systems',
            '005.7 Data in Computer Systems/Data dalam Sistem Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.7 Data in Computer Systems/Data dalam Sistem Komputer"}]'::jsonb,
            21,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.71'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.71',
            'Komunikasi Antardata Komputer, Device Drivers',
            'Data Computer Communications, Device Drivers',
            '005.71 Data Computer Communications, Device Drivers/Komunikasi Antardata Komputer, Device Drivers',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini installer device"},{"type":"see_also","text":"Lihat juga 004.6 untuk komunikasi antarmuka komputer"},{"type":"see_also","text":"Lihat juga 621.38133 untuk electronics divice"},{"type":"see_also","text":"Lihat juga 621.399 untuk teknik device komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":21,"raw_title":"005.71 Data Computer Communications, Device Drivers/Komunikasi Antardata Komputer, Device Drivers"}]'::jsonb,
            21,
            'Sytems (Sistem)
Kelaskan di sini installer device
Lihat juga 004.6 untuk komunikasi antarmuka komputer
Lihat juga 621.38133 untuk electronics divice
Lihat juga 621.399 untuk teknik device komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.72',
            'Representasi Data, Format File',
            'Data Representation, File Formats',
            '005.72 Data Representation, File Formats/Representasi Data, Format File',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini record formats, data entry/entri data, document formats/format berkas, file digital"},{"type":"inclusion_note","text":"Termasuk ASCII, unicode, portable document format/PDF"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.72 Data Representation, File Formats/Representasi Data, Format File"}]'::jsonb,
            22,
            'Sytems (Sistem)
Kelaskan di sini record formats, data entry/entri data, document formats/format berkas, file digital
Termasuk ASCII, unicode, portable document format/PDF'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.73',
            'Struktur Data',
            'Data Structures',
            '005.73 Data Structures/Struktur Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.73 Data Structures/Struktur Data"}]'::jsonb,
            22,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.74',
            'Data File-file dan Database, Pangkalan Data, Pusat Data',
            'Data Files and Database',
            '005.74 Data Files and Database/Data File-file dan Database, Pangkalan Data, Pusat Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini data file processing/pemrosesan file, database management/manajemen database"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.74 Data Files and Database/Data File-file dan Database, Pangkalan Data, Pusat Data"}]'::jsonb,
            22,
            'Sytems (Sistem)
Kelaskan di sini data file processing/pemrosesan file, database management/manajemen database'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.75',
            'Bentuk Khusus File, Bentuk Khusus Database',
            'Specific Types of Files and Database',
            '005.75 Specific Types of Files and Database/Bentuk Khusus File, Bentuk Khusus Database',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":22,"raw_title":"005.75 Specific Types of Files and Database/Bentuk Khusus File, Bentuk Khusus Database"}]'::jsonb,
            22,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.8',
            'Keamanan Komputer, Keamanan Data',
            'Computer Security, Data Security',
            '005.8 Computer Security, Data Security/Keamanan Komputer, Keamanan Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini computer network security/pengamanan jaringan komputer, sekuritas data"},{"type":"inclusion_note","text":"Termasuk karya komprehensif tentang antivirus"},{"type":"exclusion_note","text":"Jangan gunakan untuk virus komputer; kelaskan di nomor 005.84"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.8 Computer Security, Data Security/Keamanan Komputer, Keamanan Data"}]'::jsonb,
            23,
            'Sytems (Sistem)
Kelaskan di sini computer network security/pengamanan jaringan komputer, sekuritas data
Termasuk karya komprehensif tentang antivirus
Jangan gunakan untuk virus komputer; kelaskan di nomor 005.84'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.82'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.82',
            'Penanggulangan Terhadap Ancaman',
            'Countermeasures to Threaths',
            '005.82 Countermeasures to Threaths/Penanggulangan Terhadap Ancaman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini digital rights management/manajemen hak cipta digital"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.82 Countermeasures to Threaths/Penanggulangan Terhadap Ancaman"}]'::jsonb,
            23,
            'Sytems (Sistem)
Kelaskan di sini digital rights management/manajemen hak cipta digital'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.83'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.83',
            'Pengawasan Hak Akses',
            'Access Control',
            '005.83 Access Control/Pengawasan Hak Akses',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini authentification/autentikasi, firewall/dinding api"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.83 Access Control/Pengawasan Hak Akses"}]'::jsonb,
            23,
            'Sytems (Sistem)
Kelaskan di sini authentification/autentikasi, firewall/dinding api'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.86'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.86',
            'Penyelamatan Data',
            'Data Backup, Data Recovery',
            '005.86 Data Backup, Data Recovery/Penyelamatan Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"005.86 Data Backup, Data Recovery/Penyelamatan Data"}]'::jsonb,
            23,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '055.87'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '055.87',
            'Ancaman, Gangguan Data',
            'Threats',
            '055.87 Threats/Ancaman, Gangguan Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '055' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini denial of services attacks/layanan penangkalan ancaman"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":23,"raw_title":"055.87 Threats/Ancaman, Gangguan Data"}]'::jsonb,
            23,
            'Sytems (Sistem)
Kelaskan di sini denial of services attacks/layanan penangkalan ancaman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '005.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '005.88',
            'Perangkat Lunak Berbahaya',
            'Malware, Malicious Software',
            '005.88 Malware, Malicious Software/Perangkat Lunak Berbahaya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '005.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini computer viruses/virus komputer, rootkits, spyware, worms, trojan horses"},{"type":"inclusion_note","text":"Termasuk hack/hacking/crack/cracking/retas/meretas/peretasan"},{"type":"see_also","text":"Lihat juga 005.1092 untuk biografi hacker/peretas"},{"type":"note","text":"Special Computer Methods (Metode Komputer Khusus)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"005.88 Malware, Malicious Software/Perangkat Lunak Berbahaya"}]'::jsonb,
            24,
            'Sytems (Sistem)
Kelaskan di sini computer viruses/virus komputer, rootkits, spyware, worms, trojan horses
Termasuk hack/hacking/crack/cracking/retas/meretas/peretasan
Lihat juga 005.1092 untuk biografi hacker/peretas
Special Computer Methods (Metode Komputer Khusus)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.2',
            'Sistem dengan Tujuan Khusus',
            'Special Purpose Systems',
            '006.2 Special Purpose Systems/Sistem dengan Tujuan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini kumpulan data otomatis"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.2 Special Purpose Systems/Sistem dengan Tujuan Khusus"}]'::jsonb,
            24,
            'Sytems (Sistem)
Kelaskan di sini kumpulan data otomatis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.22'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.22',
            'Sistem Komputer Tertanam',
            'Embedded Computer Systems',
            '006.22 Embedded Computer Systems/Sistem Komputer Tertanam',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.22 Embedded Computer Systems/Sistem Komputer Tertanam"}]'::jsonb,
            24,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.24'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.24',
            'Identifikasi Otomatis dan Menangkap Data',
            'Automatic Identification and Data Capture, AIDC',
            '006.24 Automatic Identification and Data Capture, AIDC/Identifikasi Otomatis dan Menangkap Data',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.2' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini magnetic stripe encoding"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.24 Automatic Identification and Data Capture, AIDC/Identifikasi Otomatis dan Menangkap Data"}]'::jsonb,
            24,
            'Sytems (Sistem)
Kelaskan di sini magnetic stripe encoding'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.3',
            'Kecerdasan Buatan',
            'Artificial Intelligence',
            '006.3 Artificial Intelligence/Kecerdasan Buatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 153 untuk kecerdasan intelektual dan mental ditinjau dari psikologi"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.3 Artificial Intelligence/Kecerdasan Buatan"}]'::jsonb,
            24,
            'Sytems (Sistem)
Lihat juga 153 untuk kecerdasan intelektual dan mental ditinjau dari psikologi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.31'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.31',
            'Mesin Pembelajar, Algoritma Genetika',
            'Machine Learning, Genetic Algorithms',
            '006.31 Machine Learning, Genetic Algorithms/Mesin Pembelajar, Algoritma Genetika',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga 005.1 untuk algoritma komputer"},{"type":"see_also","text":"Lihat juga 518.1 untuk algoritma ditinjau dari matematika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":24,"raw_title":"006.31 Machine Learning, Genetic Algorithms/Mesin Pembelajar, Algoritma Genetika"}]'::jsonb,
            24,
            'Sytems (Sistem)
Lihat juga 005.1 untuk algoritma komputer
Lihat juga 518.1 untuk algoritma ditinjau dari matematika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.32',
            'Jaringan Saraf Tiruan, JST, Jaringan Komputer Neural',
            'Neural Networks, Neural Computers',
            '006.32 Neural Networks, Neural Computers/Jaringan Saraf Tiruan, JST, Jaringan Komputer Neural',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.32 Neural Networks, Neural Computers/Jaringan Saraf Tiruan, JST, Jaringan Komputer Neural"}]'::jsonb,
            25,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.33'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.33',
            'Sistem Berbasis Pengetahuan',
            'Knowledge-Based Systems',
            '006.33 Knowledge-Based Systems/Sistem Berbasis Pengetahuan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini wxpert systems, sistem pakar"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.33 Knowledge-Based Systems/Sistem Berbasis Pengetahuan"}]'::jsonb,
            25,
            'Sytems (Sistem)
Kelaskan di sini wxpert systems, sistem pakar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.37',
            'Visi Komputer',
            'Computer Vision',
            '006.37 Computer Vision/Visi Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.37 Computer Vision/Visi Komputer"}]'::jsonb,
            25,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.4',
            'Pola Pengenalan Komputer',
            'Computer Pattern Recognition',
            '006.4 Computer Pattern Recognition/Pola Pengenalan Komputer',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.4 Computer Pattern Recognition/Pola Pengenalan Komputer"}]'::jsonb,
            25,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.42',
            'Pola Pengenalan Optik',
            'Optical Pattern Recognition',
            '006.42 Optical Pattern Recognition/Pola Pengenalan Optik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini optical character recognition/OCR, handwriting recognition"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.42 Optical Pattern Recognition/Pola Pengenalan Optik"}]'::jsonb,
            25,
            'Sytems (Sistem)
Kelaskan di sini optical character recognition/OCR, handwriting recognition'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.45',
            'Pola Pengenalan Akustik',
            'Accoustical Pattern Recognition',
            '006.45 Accoustical Pattern Recognition/Pola Pengenalan Akustik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini speech recognition"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.45 Accoustical Pattern Recognition/Pola Pengenalan Akustik"}]'::jsonb,
            25,
            'Sytems (Sistem)
Kelaskan di sini speech recognition'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.5',
            'Suara Digital',
            'Digital Audio',
            '006.5 Digital Audio/Suara Digital',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"see_also","text":"Lihat juga mulai 776 untuk seni komputer dan seni digital"},{"type":"see_also","text":"Lihat juga 781.3 aspek komputer dalam komposisi musik"},{"type":"see_also","text":"Lihat juga 786.7 untuk komputer sebagai alat musik"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.5 Digital Audio/Suara Digital"}]'::jsonb,
            25,
            'Sytems (Sistem)
Lihat juga mulai 776 untuk seni komputer dan seni digital
Lihat juga 781.3 aspek komputer dalam komposisi musik
Lihat juga 786.7 untuk komputer sebagai alat musik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.54',
            'Suara Buatan',
            'Speech Synthesis',
            '006.54 Speech Synthesis/Suara Buatan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.54 Speech Synthesis/Suara Buatan"}]'::jsonb,
            25,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.6',
            'Grafika Komputer, Komputer Grafis',
            'Computer Graphics',
            '006.6 Computer Graphics/Grafika Komputer, Komputer Grafis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini image manipulation/manipulasi gambar"},{"type":"inclusion_note","text":"Termasuk desain grafis komputer"},{"type":"see_also","text":"Lihat juga 604.2 untuk menggambar grafika teknik"},{"type":"see_also","text":"Lihat juga 740 untuk seni grafika"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":25,"raw_title":"006.6 Computer Graphics/Grafika Komputer, Komputer Grafis"}]'::jsonb,
            25,
            'Sytems (Sistem)
Kelaskan di sini image manipulation/manipulasi gambar
Termasuk desain grafis komputer
Lihat juga 604.2 untuk menggambar grafika teknik
Lihat juga 740 untuk seni grafika'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.62'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.62',
            'Perangkat Keras untuk Komputer Grafis',
            'Hardware for Computer Graphics',
            '006.62 Hardware for Computer Graphics/Perangkat Keras untuk Komputer Grafis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini scanner, plotter"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.62 Hardware for Computer Graphics/Perangkat Keras untuk Komputer Grafis"}]'::jsonb,
            26,
            'Sytems (Sistem)
Kelaskan di sini scanner, plotter'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.66'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.66',
            'Pemrograman untuk Komputer Grafis',
            'Programming for Computer Graphics',
            '006.66 Programming for Computer Graphics/Pemrograman untuk Komputer Grafis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini adobe effect, adobe photoshop, gimp, dan lain-lain"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.66 Programming for Computer Graphics/Pemrograman untuk Komputer Grafis"}]'::jsonb,
            26,
            'Sytems (Sistem)
Kelaskan di sini adobe effect, adobe photoshop, gimp, dan lain-lain'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.7',
            'Sistem Multimedia, Video Interaktif',
            'Multimedia Systems, Interactive Video',
            '006.7 Multimedia Systems, Interactive Video/Sistem Multimedia, Video Interaktif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini hypermedia, video conference/konferensi video"},{"type":"example","text":"Contoh: Zoom, Google Meeting"},{"type":"see_also","text":"Lihat juga 004.678 untuk mesin pencari Google"},{"type":"see_also","text":"Lihat juga 776.4 untuk multimedia dalam seni komputer"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.7 Multimedia Systems, Interactive Video/Sistem Multimedia, Video Interaktif"}]'::jsonb,
            26,
            'Sytems (Sistem)
Kelaskan di sini hypermedia, video conference/konferensi video
Contoh: Zoom, Google Meeting
Lihat juga 004.678 untuk mesin pencari Google
Lihat juga 776.4 untuk multimedia dalam seni komputer'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.74',
            'Markup Languages',
            'Markup Languages',
            '006.74 Markup Languages/Markup Languages',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini cascading style sheets/CSS, XML"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.74 Markup Languages/Markup Languages"}]'::jsonb,
            26,
            'Sytems (Sistem)
Kelaskan di sini cascading style sheets/CSS, XML'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.75',
            'Sistem Multimedia Tipe Tertentu',
            'Specific Types of Multimedia Systems',
            '006.75 Specific Types of Multimedia Systems/Sistem Multimedia Tipe Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":26,"raw_title":"006.75 Specific Types of Multimedia Systems/Sistem Multimedia Tipe Tertentu"}]'::jsonb,
            26,
            'Sytems (Sistem)'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.76'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.76',
            'Pengembangan Perangkat Lunak, Pemrograman Internet',
            'Software Development, Internet Programming',
            '006.76 Software Development, Internet Programming/Pengembangan Perangkat Lunak, Pemrograman Internet',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini web programming/pemrograman web/pemrograman jaringan, web application framework, web development"},{"type":"inclusion_note","text":"Termasuk pemrograman HTML, pemrograman PHP, hypertext, web design/desain web, website development/pembuatan website, pengembangan"},{"type":"note","text":"website"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"006.76 Software Development, Internet Programming/Pengembangan Perangkat Lunak, Pemrograman Internet"}]'::jsonb,
            27,
            'Sytems (Sistem)
Kelaskan di sini web programming/pemrograman web/pemrograman jaringan, web application framework, web development
Termasuk pemrograman HTML, pemrograman PHP, hypertext, web design/desain web, website development/pembuatan website, pengembangan
website'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.78'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.78',
            'Layanan Web',
            'Web Services',
            '006.78 Web Services/Layanan Web',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini web hosting"},{"type":"exclusion_note","text":"Jangan gunakan untuk web server; kelaskan di nomor 004.36"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"006.78 Web Services/Layanan Web"}]'::jsonb,
            27,
            'Sytems (Sistem)
Kelaskan di sini web hosting
Jangan gunakan untuk web server; kelaskan di nomor 004.36'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '006.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '006.8',
            'Realitas Virtual, Realitas Maya',
            'Augmented and Virtual Reality',
            '006.8 Augmented and Virtual Reality/Realitas Virtual, Realitas Maya',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '006' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sytems (Sistem)"},{"type":"scope_note","text":"Kelaskan di sini metaverse/meta semesta"}]'::jsonb,
            '[{"pdf_file":"Kelas 000-009.pdf","pdf_page":27,"raw_title":"006.8 Augmented and Virtual Reality/Realitas Virtual, Realitas Maya"}]'::jsonb,
            27,
            'Sytems (Sistem)
Kelaskan di sini metaverse/meta semesta'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.1 - 010.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.1 - 010.9',
            'Subdivisi Standar dari Bibliografi',
            NULL,
            '010.1 - 010.9 Subdivisi Standar dari Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.1 - 010.9 Subdivisi Standar dari Bibliografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.21'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.21',
            'Bibliometrika, Bibliometrik',
            NULL,
            '010.21 Bibliometrika, Bibliometrik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Statistik bibliografi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.21 Bibliometrika, Bibliometrik"}]'::jsonb,
            1,
            'Statistik bibliografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.3',
            'Kamus Bibliografi, Ensiklopedia Bibliografi, Konkordans Bibliografi',
            NULL,
            '010.3 Kamus Bibliografi, Ensiklopedia Bibliografi, Konkordans Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.3 Kamus Bibliografi, Ensiklopedia Bibliografi, Konkordans Bibliografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.4',
            'Bibliografi dengan Topik Khusus',
            NULL,
            '010.4 Bibliografi dengan Topik Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.4 Bibliografi dengan Topik Khusus"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.5',
            'Terbitan Berseri Bibliografi, Terbitan Berkala Bibliografi',
            NULL,
            '010.5 Terbitan Berseri Bibliografi, Terbitan Berkala Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Majalah bibliografi, jurnal bibliografi, buletin bibliografi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.5 Terbitan Berseri Bibliografi, Terbitan Berkala Bibliografi"}]'::jsonb,
            1,
            'Majalah bibliografi, jurnal bibliografi, buletin bibliografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.42',
            'Bibliografi Analitis, Bibliografi Deskriptif',
            NULL,
            '010.42 Bibliografi Analitis, Bibliografi Deskriptif',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Karya komprehensif tentang bibliografi historis dan bibliografi analitis masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.42 Bibliografi Analitis, Bibliografi Deskriptif"}]'::jsonb,
            1,
            'Karya komprehensif tentang bibliografi historis dan bibliografi analitis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.44',
            'Bibliografi Sistematis',
            NULL,
            '010.44 Bibliografi Sistematis',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Kompilasi bibliografi masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.44 Bibliografi Sistematis"}]'::jsonb,
            1,
            'Kompilasi bibliografi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.9',
            'Sejarah Bibliografi, Lokasi Geografis Tertentu Bibliografi',
            NULL,
            '010.9 Sejarah Bibliografi, Lokasi Geografis Tertentu Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.9 Sejarah Bibliografi, Lokasi Geografis Tertentu Bibliografi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '010.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '010.92',
            'Bibliografer, Biografi Ahli Bibliografi',
            NULL,
            '010.92 Bibliografer, Biografi Ahli Bibliografi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '010.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Nomor opsional: 920.1 biografi ahli bibliografi."},{"type":"note","text":"Bibliografi Umum dan Katalog Umum"}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":1,"raw_title":"010.92 Bibliografer, Biografi Ahli Bibliografi"}]'::jsonb,
            1,
            'Nomor opsional: 920.1 biografi ahli bibliografi.
Bibliografi Umum dan Katalog Umum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.1',
            'Bibliografi Universal, Katalog Universal',
            NULL,
            '011.1 Bibliografi Universal, Katalog Universal',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"exclusion_note","text":"Jangan digunakan untuk katalog induk perpustakaan; kelaskan di 021.642."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.1 Bibliografi Universal, Katalog Universal"}]'::jsonb,
            2,
            'Jangan digunakan untuk katalog induk perpustakaan; kelaskan di 021.642.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.2',
            'Bibliografi Umum Berbahasa Tertentu, Katalog Umum Berbahasa Tertentu',
            NULL,
            '011.2 Bibliografi Umum Berbahasa Tertentu, Katalog Umum Berbahasa Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Tambahkan pada nomor dasar 011.2 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: bibliografi umum dalam bahasa Rusia 011.29171."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.2 Bibliografi Umum Berbahasa Tertentu, Katalog Umum Berbahasa Tertentu"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 011.2 notasi 2 - 9 dari Tabel 6 .
Contoh: bibliografi umum dalam bahasa Rusia 011.29171.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.3',
            'Bibliografi Umum dengan Bentuk Tertentu, Katalog Umum dengan Bentuk Tertentu',
            NULL,
            '011.3 Bibliografi Umum dengan Bentuk Tertentu, Katalog Umum dengan Bentuk Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi dalam bentuk elektronik, katalog dalam bentuk elektronik masuk ke kelas ini."},{"type":"note","text":"Begitu juga buku elektronik, e-book."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.3 Bibliografi Umum dengan Bentuk Tertentu, Katalog Umum dengan Bentuk Tertentu"}]'::jsonb,
            2,
            'Bibliografi dalam bentuk elektronik, katalog dalam bentuk elektronik masuk ke kelas ini.
Begitu juga buku elektronik, e-book.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.38'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.38',
            'Diskografi Umum',
            NULL,
            '011.38 Diskografi Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"exclusion_note","text":"Jangan digunakan untuk diskografi musik; kelaskan di 016.780266."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.38 Diskografi Umum"}]'::jsonb,
            2,
            'Jangan digunakan untuk diskografi musik; kelaskan di 016.780266.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.4',
            'Bibliografi dengan Karakteristik Khusus, Katalog dengan Karakteristik Khusus',
            NULL,
            '011.4 Bibliografi dengan Karakteristik Khusus, Katalog dengan Karakteristik Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi dan katalog inkunabula, bibliografi dan katalog buku langka masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.4 Bibliografi dengan Karakteristik Khusus, Katalog dengan Karakteristik Khusus"}]'::jsonb,
            2,
            'Bibliografi dan katalog inkunabula, bibliografi dan katalog buku langka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.5',
            'Bibliografi Penerbitan Khusus, Katalog Penerbitan Khusus',
            NULL,
            '011.5 Bibliografi Penerbitan Khusus, Katalog Penerbitan Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi khusus, katalog khusus masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":2,"raw_title":"011.5 Bibliografi Penerbitan Khusus, Katalog Penerbitan Khusus"}]'::jsonb,
            2,
            'Bibliografi khusus, katalog khusus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.52'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.52',
            'Bibliografi Penerbitan Organisasi Internasional, Katalog Penerbitan Organisasi Internasional',
            NULL,
            '011.52 Bibliografi Penerbitan Organisasi Internasional, Katalog Penerbitan Organisasi Internasional',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.52 Bibliografi Penerbitan Organisasi Internasional, Katalog Penerbitan Organisasi Internasional"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.53',
            'Bibliografi Penerbitan Pemerintah, Katalog Penerbitan Pemerintah',
            NULL,
            '011.53 Bibliografi Penerbitan Pemerintah, Katalog Penerbitan Pemerintah',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.53 Bibliografi Penerbitan Pemerintah, Katalog Penerbitan Pemerintah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.54',
            'Bibliografi Penerbitan Perguruan Tinggi, Katalog Penerbitan Perguruan Tinggi',
            NULL,
            '011.54 Bibliografi Penerbitan Perguruan Tinggi, Katalog Penerbitan Perguruan Tinggi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.54 Bibliografi Penerbitan Perguruan Tinggi, Katalog Penerbitan Perguruan Tinggi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.55',
            'Bibliografi Penerbitan Organisasi Swasta, Katalog Penerbitan Organisasi Swasta',
            NULL,
            '011.55 Bibliografi Penerbitan Organisasi Swasta, Katalog Penerbitan Organisasi Swasta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.55 Bibliografi Penerbitan Organisasi Swasta, Katalog Penerbitan Organisasi Swasta"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.6',
            'Bibliografi Umum dan Katalog Umum dari Karya untuk Jenis Pemakai Tertentu, Bibliografi Umum dan Katalog Umum',
            NULL,
            '011.6 Bibliografi Umum dan Katalog Umum dari Karya untuk Jenis Pemakai Tertentu, Bibliografi Umum dan Katalog Umum',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"dari Karya untuk Jenis Perpustakaan Tertentu"}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.6 Bibliografi Umum dan Katalog Umum dari Karya untuk Jenis Pemakai Tertentu, Bibliografi Umum dan Katalog Umum"}]'::jsonb,
            3,
            'dari Karya untuk Jenis Perpustakaan Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.7',
            'Bibliografi Umum dengan Konten Tertentu, Katalog Umum dengan Konten Tertentu',
            NULL,
            '011.7 Bibliografi Umum dengan Konten Tertentu, Katalog Umum dengan Konten Tertentu',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.7 Bibliografi Umum dengan Konten Tertentu, Katalog Umum dengan Konten Tertentu"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.73',
            'Bibliografi Umum tentang Buku-buku Terbaik, Katalog Umum tentang Buku-buku Terbaik',
            NULL,
            '011.73 Bibliografi Umum tentang Buku-buku Terbaik, Katalog Umum tentang Buku-buku Terbaik',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi buku terlaris, katalog buku terlaris masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.73 Bibliografi Umum tentang Buku-buku Terbaik, Katalog Umum tentang Buku-buku Terbaik"}]'::jsonb,
            3,
            'Bibliografi buku terlaris, katalog buku terlaris masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.75'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.75',
            'Bibliografi Umum dan Katalog Umum tentang Tesis, Bibliografi Umum dan Katalog Umum tentang Disertasi',
            NULL,
            '011.75 Bibliografi Umum dan Katalog Umum tentang Tesis, Bibliografi Umum dan Katalog Umum tentang Disertasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Bibliografi dan katalog skripsi, bibliografi dan katalog laporan penelitian ilmiah masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.75 Bibliografi Umum dan Katalog Umum tentang Tesis, Bibliografi Umum dan Katalog Umum tentang Disertasi"}]'::jsonb,
            3,
            'Bibliografi dan katalog skripsi, bibliografi dan katalog laporan penelitian ilmiah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '011.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '011.8',
            'Bibliografi Karya Kelompok Pengarang Khusus, Katalog Karya Kelompok Pengarang Khusus',
            NULL,
            '011.8 Bibliografi Karya Kelompok Pengarang Khusus, Katalog Karya Kelompok Pengarang Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '011' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Tambahkan pada nomor dasar 001.8 dengan mengikuti angka 08 notasi 081 - 089 dari Tabel 1 ."},{"type":"example","text":"Contoh: bibliografi karya pengarang wanita 011.82 (bukan 011.8082)."},{"type":"note","text":"Bibliografi dan Katalog Perorangan, Karya Anonim dan Psedonim, Karya dari Wilayah Tertentu, Bibliografi dan"},{"type":"note","text":"Katalog Subjek Tertentu dan dari Koleksi Tertentu"}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":3,"raw_title":"011.8 Bibliografi Karya Kelompok Pengarang Khusus, Katalog Karya Kelompok Pengarang Khusus"}]'::jsonb,
            3,
            'Tambahkan pada nomor dasar 001.8 dengan mengikuti angka 08 notasi 081 - 089 dari Tabel 1 .
Contoh: bibliografi karya pengarang wanita 011.82 (bukan 011.8082).
Bibliografi dan Katalog Perorangan, Karya Anonim dan Psedonim, Karya dari Wilayah Tertentu, Bibliografi dan
Katalog Subjek Tertentu dan dari Koleksi Tertentu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '017.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '017.3',
            'Katalog Lelang',
            NULL,
            '017.3 Katalog Lelang',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '017' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"017.3 Katalog Lelang"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '017.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '017.4',
            'Katalog Penjualan',
            NULL,
            '017.4 Katalog Penjualan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '017' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Katalog barang, katalog perdagangan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 010-019.pdf","pdf_page":5,"raw_title":"017.4 Katalog Penjualan"}]'::jsonb,
            5,
            'Katalog barang, katalog perdagangan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.1 - 020.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.1 - 020.9',
            'Subdivisi Standar Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.1 - 020.9 Subdivisi Standar Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'pending_human_verification',
            'pending',
            TRUE,
            FALSE,
            '[]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.1 - 020.9 Subdivisi Standar Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '020.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '020.1',
            'Filsafat dan Teori Perpustakaan dan Ilmu Informasi',
            NULL,
            '020.1 Filsafat dan Teori Perpustakaan dan Ilmu Informasi',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '020' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'pending_human_verification',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"note","text":"Psikologi perpustakaan masuk ke kelas ini."}]'::jsonb,
            '[{"pdf_file":"Kelas 020-029.pdf","pdf_page":1,"raw_title":"020.1 Filsafat dan Teori Perpustakaan dan Ilmu Informasi"}]'::jsonb,
            1,
            'Psikologi perpustakaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;


    RAISE NOTICE 'Bagian 1 (Entri 1-228) BERHASIL DIIMPOR (Diunggah: %, Dilewati: %).', v_inserted_count, v_skipped_count;
END $$;
