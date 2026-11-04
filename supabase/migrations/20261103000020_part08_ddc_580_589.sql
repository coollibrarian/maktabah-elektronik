-- ====================================================================
-- Maktabah Elektronik — DDC 580–589 (Tanaman / Botani) (Bagian 08 dari 09)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580',
            'Ilmu Tumbuhan, Tanaman, Botani, Flora',
            NULL,
            '580 Ilmu Tumbuhan, Tanaman, Botani, Flora',
            2,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '500' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Botani: Ilmu yang mempelajari tentang tumbuhan, Ilmu yang mempelajari tentang tanaman."},{"type":"note","text":"Karya interdisipliner tentang tumbuhan, karya interdisipliner tentang tanaman masuk ke kelas ini."},{"type":"note","text":"Karya-karya tentang tumbuh-tumbuhan embryophyta/embriopita, tracheophytes/traceopita, spermatophyta/spermatopita, angiospermae,"},{"type":"note","text":"vegetasi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580 Ilmu Tumbuhan, Tanaman, Botani, Flora"}]'::jsonb,
            1,
            'Botani: Ilmu yang mempelajari tentang tumbuhan, Ilmu yang mempelajari tentang tanaman.
Karya interdisipliner tentang tumbuhan, karya interdisipliner tentang tanaman masuk ke kelas ini.
Karya-karya tentang tumbuh-tumbuhan embryophyta/embriopita, tracheophytes/traceopita, spermatophyta/spermatopita, angiospermae,
vegetasi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.1',
            'Filsafat dan Teori Botani',
            NULL,
            '580.1 Filsafat dan Teori Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Filsafat dan teori Ilmu tumbuhan, filsafat dan teori Ilmu tanaman, filsafat dan teori flora masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580.1 Filsafat dan Teori Botani"}]'::jsonb,
            1,
            'Filsafat dan teori Ilmu tumbuhan, filsafat dan teori Ilmu tanaman, filsafat dan teori flora masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.1 - 580.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.1 - 580.9',
            'Subdivisi Standar dari Ilmu Tumbuhan',
            NULL,
            '580.1 - 580.9 Subdivisi Standar dari Ilmu Tumbuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580.1 - 580.9 Subdivisi Standar dari Ilmu Tumbuhan"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.3',
            'Kamus Botani, Ensiklopedia Botani, Konkordans Botani',
            NULL,
            '580.3 Kamus Botani, Ensiklopedia Botani, Konkordans Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Kamus tumbuhan, ensiklopedia tumbuhan, kondordans tumbuhan, kamus tanaman, ensiklopedia tanaman, konkordans tanaman masuk"},{"type":"note","text":"ke kelas ini."},{"type":"note","text":"Begitu juga kamus flora, ensiklopedia flora, konkordans flora."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580.3 Kamus Botani, Ensiklopedia Botani, Konkordans Botani"}]'::jsonb,
            1,
            'Kamus tumbuhan, ensiklopedia tumbuhan, kondordans tumbuhan, kamus tanaman, ensiklopedia tanaman, konkordans tanaman masuk
ke kelas ini.
Begitu juga kamus flora, ensiklopedia flora, konkordans flora.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.5',
            'Terbitan Berseri Botani, Terbitan Berkala Umum Botani',
            NULL,
            '580.5 Terbitan Berseri Botani, Terbitan Berkala Umum Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Majalah tumbuhan, jurnal tumbuhan, buletin tumbuhan, majalah tanaman, jurnal tanaman, buletin tanaman masuk ke kelas ini."},{"type":"note","text":"Begitu juga majalah botani, jurnal botani, majalah flora, jurnal flora, buletin flora."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.5 Terbitan Berseri Botani, Terbitan Berkala Umum Botani"}]'::jsonb,
            2,
            'Majalah tumbuhan, jurnal tumbuhan, buletin tumbuhan, majalah tanaman, jurnal tanaman, buletin tanaman masuk ke kelas ini.
Begitu juga majalah botani, jurnal botani, majalah flora, jurnal flora, buletin flora.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.6',
            'Organisasi dan Manajemen Botani',
            NULL,
            '580.6 Organisasi dan Manajemen Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Organisasi dan manajemen ilmu tumbuhan, organisasi dan manajemen ilmu tanaman, organisasi dan manajemen flora masuk ke kelas"},{"type":"note","text":"ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.6 Organisasi dan Manajemen Botani"}]'::jsonb,
            2,
            'Organisasi dan manajemen ilmu tumbuhan, organisasi dan manajemen ilmu tanaman, organisasi dan manajemen flora masuk ke kelas
ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.7',
            'Pendidikan Botani, Pelatihan Botani',
            NULL,
            '580.7 Pendidikan Botani, Pelatihan Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Pendidikan ilmu tumbuhan, pendidikan ilmu tanaman, pendidikan flora, pelatihan ilmu tumbuhan, pelatihan ilmu tanaman, pelatihan flora"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.7 Pendidikan Botani, Pelatihan Botani"}]'::jsonb,
            2,
            'Pendidikan ilmu tumbuhan, pendidikan ilmu tanaman, pendidikan flora, pelatihan ilmu tumbuhan, pelatihan ilmu tanaman, pelatihan flora
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.25'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.25',
            'Direktori Botani',
            NULL,
            '580.25 Direktori Botani',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Direktori ilmu tumbuhan, direktori ilmu tanaman, direktori flora masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580.25 Direktori Botani"}]'::jsonb,
            1,
            'Direktori ilmu tumbuhan, direktori ilmu tanaman, direktori flora masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.92',
            'Ahli Botani, Ahli Ilmu Tumbuhan',
            NULL,
            '580.92 Ahli Botani, Ahli Ilmu Tumbuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Nomor opsional: 925.8 biografi ahli botani, biografi ahli ilmu tumbuhan."},{"type":"note","text":"Ahli ilmu tanaman, ahli flora masuk ke kelas ini."},{"type":"note","text":"Topik Tertentu tentang Perkembangan Tumbuhan"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"580.92 Ahli Botani, Ahli Ilmu Tumbuhan"}]'::jsonb,
            3,
            'Nomor opsional: 925.8 biografi ahli botani, biografi ahli ilmu tumbuhan.
Ahli ilmu tanaman, ahli flora masuk ke kelas ini.
Topik Tertentu tentang Perkembangan Tumbuhan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.285'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.285',
            'Pengolahan dan Analisa Data Botani, Pengolahan dan Analisa Data Ilmu Tumbuhan',
            NULL,
            '580.285 Pengolahan dan Analisa Data Botani, Pengolahan dan Analisa Data Ilmu Tumbuhan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Proses komputerisasi botani, proses komputerisasi ilmu tumbuhan, proses komputerisasi ilmu tanaman, proses komputerisasi flora"},{"type":"note","text":"masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":1,"raw_title":"580.285 Pengolahan dan Analisa Data Botani, Pengolahan dan Analisa Data Ilmu Tumbuhan"}]'::jsonb,
            1,
            'Proses komputerisasi botani, proses komputerisasi ilmu tumbuhan, proses komputerisasi ilmu tanaman, proses komputerisasi flora
masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581',
            'Topik Tertentu tentang Perkembangan Tumbuhan, Topik Tertentu tentang Perkembangan Tanaman',
            NULL,
            '581 Topik Tertentu tentang Perkembangan Tumbuhan, Topik Tertentu tentang Perkembangan Tanaman',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan nontaksonomik khusus, tanaman nontaksonomik khusus masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581 Topik Tertentu tentang Perkembangan Tumbuhan, Topik Tertentu tentang Perkembangan Tanaman"}]'::jsonb,
            3,
            'Tumbuhan nontaksonomik khusus, tanaman nontaksonomik khusus masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582',
            'Tumbuhan dengan Karakteristik Khusus , Tanaman dengan Karakteristik Khusus',
            NULL,
            '582 Tumbuhan dengan Karakteristik Khusus , Tanaman dengan Karakteristik Khusus',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan berbunga, tanaman berbunga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"582 Tumbuhan dengan Karakteristik Khusus , Tanaman dengan Karakteristik Khusus"}]'::jsonb,
            4,
            'Tumbuhan berbunga, tanaman berbunga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583',
            'Magnoliopsida, Dikotil',
            NULL,
            '583 Magnoliopsida, Dikotil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Dikotil: tumbuhan berbiji ganda, tanaman berbiji ganda."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"583 Magnoliopsida, Dikotil"}]'::jsonb,
            5,
            'Dikotil: tumbuhan berbiji ganda, tanaman berbiji ganda.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584',
            'Liliopsida, Monokotil',
            NULL,
            '584 Liliopsida, Monokotil',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Monokotil: tumbuhan berbiji tunggal, tanaman berbiji tunggal."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584 Liliopsida, Monokotil"}]'::jsonb,
            8,
            'Monokotil: tumbuhan berbiji tunggal, tanaman berbiji tunggal.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585',
            'Pinofita, Gymnospermae, Coniferales',
            NULL,
            '585 Pinofita, Gymnospermae, Coniferales',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Gymnosperm: tumbuhan berbiji telanjang, tanaman berbiji telanjang."},{"type":"note","text":"Pinicae masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585 Pinofita, Gymnospermae, Coniferales"}]'::jsonb,
            9,
            'Gymnosperm: tumbuhan berbiji telanjang, tanaman berbiji telanjang.
Pinicae masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '586'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '586',
            'Kriptogamia',
            NULL,
            '586 Kriptogamia',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Kriptogamia: tumbuhan tidak berbiji, tanaman tidak berbiji."},{"type":"note","text":"Pteridofita"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"586 Kriptogamia"}]'::jsonb,
            10,
            'Kriptogamia: tumbuhan tidak berbiji, tanaman tidak berbiji.
Pteridofita'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '587'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '587',
            'Pteridofita',
            NULL,
            '587 Pteridofita',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Pteridophyta: tumbuhan yang berkembang biak dengan spora, tanaman yang berkembang biak dengan spora."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"587 Pteridofita"}]'::jsonb,
            10,
            'Pteridophyta: tumbuhan yang berkembang biak dengan spora, tanaman yang berkembang biak dengan spora.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '588'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '588',
            'Bryophyta',
            NULL,
            '588 Bryophyta',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"588 Bryophyta"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '589'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '589',
            'Tidak digunakan',
            NULL,
            '589 Tidak digunakan',
            3,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'deprecated',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"589 Tidak digunakan"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.72'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.72',
            'Riset Penelitian Botani, Riset Penelitian Tumbuhan, Riset Penelitian Tanaman, Riset Penelitian Flora',
            NULL,
            '580.72 Riset Penelitian Botani, Riset Penelitian Tumbuhan, Riset Penelitian Tanaman, Riset Penelitian Flora',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Eksperimen botani, eksperimen tumbuhan, eksperimen tanaman, eksperimen flora, percobaan botani, percobaan tumbuhan, percobaan"},{"type":"note","text":"tanaman, percobaan flora masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.72 Riset Penelitian Botani, Riset Penelitian Tumbuhan, Riset Penelitian Tanaman, Riset Penelitian Flora"}]'::jsonb,
            2,
            'Eksperimen botani, eksperimen tumbuhan, eksperimen tanaman, eksperimen flora, percobaan botani, percobaan tumbuhan, percobaan
tanaman, percobaan flora masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.73'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.73',
            'Kebun Botani, Kebun Raya',
            NULL,
            '580.73 Kebun Botani, Kebun Raya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tambahkan nomor dasar 580.73 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: kebun botani di Jerman 580.7343."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.73 Kebun Botani, Kebun Raya"}]'::jsonb,
            2,
            'Tambahkan nomor dasar 580.73 notasi 1 - 9 dari Tabel 2 .
Contoh: kebun botani di Jerman 580.7343.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.74'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.74',
            'Museum Botani, Koleksi Botani, Pameran Botani',
            NULL,
            '580.74 Museum Botani, Koleksi Botani, Pameran Botani',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580.7' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Museum tumbuhan, museum tanaman, koleksi tumbuhan, koleksi tanaman, pameran tumbuhan, pameran tanaman masuk ke kelas ini."},{"type":"note","text":"Herbarium/koleksi tanaman yang dikeringkan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"580.74 Museum Botani, Koleksi Botani, Pameran Botani"}]'::jsonb,
            3,
            'Museum tumbuhan, museum tanaman, koleksi tumbuhan, koleksi tanaman, pameran tumbuhan, pameran tanaman masuk ke kelas ini.
Herbarium/koleksi tanaman yang dikeringkan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.3',
            'Genetika dan Evolusi Tumbuhan, Genetika dan Evolusi Tanaman',
            NULL,
            '581.3 Genetika dan Evolusi Tumbuhan, Genetika dan Evolusi Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.3 Genetika dan Evolusi Tumbuhan, Genetika dan Evolusi Tanaman"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.4',
            'Adaptasi Tumbuhan, Adaptasi Tanaman',
            NULL,
            '581.4 Adaptasi Tumbuhan, Adaptasi Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.4 Adaptasi Tumbuhan, Adaptasi Tanaman"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.6',
            'Jenis-jenis Tumbuhan Nontaksonomik, Jenis-jenis Tanaman Nontaksonomik',
            NULL,
            '581.6 Jenis-jenis Tumbuhan Nontaksonomik, Jenis-jenis Tanaman Nontaksonomik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan yang bernilai ekonomis, tumbuhan beracun, tanaman beracun masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.6 Jenis-jenis Tumbuhan Nontaksonomik, Jenis-jenis Tanaman Nontaksonomik"}]'::jsonb,
            3,
            'Tumbuhan yang bernilai ekonomis, tumbuhan beracun, tanaman beracun masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.7',
            'Ekologi Tumbuhan, Ekologi Tanaman',
            NULL,
            '581.7 Ekologi Tumbuhan, Ekologi Tanaman',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.7 Ekologi Tumbuhan, Ekologi Tanaman"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.9',
            'Tumbuhan di Lokasi Tertentu, Tanaman di Lokasi Tertentu, Flora di Lokasi Tertentu',
            NULL,
            '581.9 Tumbuhan di Lokasi Tertentu, Tanaman di Lokasi Tertentu, Flora di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Sejarah botani di lokasi tertentu, sejarah ilmu tumbuhan di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Begitu juga fitogeografi."},{"type":"note","text":"Tambahkan pada nomor dasar 581.9 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh Tabel 2 notasi 1 - 3: tumbuhan air tawar 581.916 untuk teratai, enceng gondok, dan lain-lain."},{"type":"example","text":"Contoh Tabel 2 notasi 3 - 9: tumbuhan di Argentina 581.982, sejarah botani di Papua Nugini 581.9953."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"581.9 Tumbuhan di Lokasi Tertentu, Tanaman di Lokasi Tertentu, Flora di Lokasi Tertentu"}]'::jsonb,
            4,
            'Sejarah botani di lokasi tertentu, sejarah ilmu tumbuhan di lokasi tertentu masuk ke kelas ini.
Begitu juga fitogeografi.
Tambahkan pada nomor dasar 581.9 notasi 1 - 9 dari Tabel 2 .
Contoh Tabel 2 notasi 1 - 3: tumbuhan air tawar 581.916 untuk teratai, enceng gondok, dan lain-lain.
Contoh Tabel 2 notasi 3 - 9: tumbuhan di Argentina 581.982, sejarah botani di Papua Nugini 581.9953.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.1',
            'Tumbuhan Berkayu, Tanaman Berkayu',
            NULL,
            '582.1 Tumbuhan Berkayu, Tanaman Berkayu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"582.1 Tumbuhan Berkayu, Tanaman Berkayu"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.2',
            'Magnoliidae, Pohon Berbunga',
            NULL,
            '583.2 Magnoliidae, Pohon Berbunga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Magnoliales, laurales, piperales, aristolochiales, nymphaeales masuk ke kelas ini."},{"type":"note","text":"Begitu juga refflesiacae, rafflrsiales, bunga rafflesia, bunga bangkai, bunga monster."},{"type":"note","text":"Begitu juga magnoliaceae, annonaceae, myristicaceae, winteraceae, cherimoya, lancewood, mace/pala, michelias, tulip, cinnamon/kayu"},{"type":"note","text":"manis."},{"type":"note","text":"Begitu juga chloranthaceae, hernandiaceae, monimiaceae, avocado/alpukat, sassafras, lauraceae, laurel/daun salam."},{"type":"note","text":"Begitu juga saururaceae, aristolochiaceae, ceratophyllaceae, piperaceae, pepper/merica/lada, hornwort, nymphaeaceae, water"},{"type":"note","text":"lily/bunga lily."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"583.2 Magnoliidae, Pohon Berbunga"}]'::jsonb,
            5,
            'Magnoliales, laurales, piperales, aristolochiales, nymphaeales masuk ke kelas ini.
Begitu juga refflesiacae, rafflrsiales, bunga rafflesia, bunga bangkai, bunga monster.
Begitu juga magnoliaceae, annonaceae, myristicaceae, winteraceae, cherimoya, lancewood, mace/pala, michelias, tulip, cinnamon/kayu
manis.
Begitu juga chloranthaceae, hernandiaceae, monimiaceae, avocado/alpukat, sassafras, lauraceae, laurel/daun salam.
Begitu juga saururaceae, aristolochiaceae, ceratophyllaceae, piperaceae, pepper/merica/lada, hornwort, nymphaeaceae, water
lily/bunga lily.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.3',
            'Ranunculidae, Pohon dengan Daun Terbagi-bagi',
            NULL,
            '583.3 Ranunculidae, Pohon dengan Daun Terbagi-bagi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Ranunculales, ranales, papaverales, rhoeadales, sarraceniales masuk ke kelas ini."},{"type":"note","text":"Begitu juga illiciales, nelumbonales, lotus, magnolia vine, anise/adas."},{"type":"note","text":"Begitu juga ranunculaceae, buttercup, berberidaceae, barberry, menispermaceae, podophyllaceae, aconites, anemones, clematises,"},{"type":"note","text":"columbines, delphiniums, celandine, monkshood."},{"type":"note","text":"Begitu juga papaveraceae, poppy, fumariaceae."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":6,"raw_title":"583.3 Ranunculidae, Pohon dengan Daun Terbagi-bagi"}]'::jsonb,
            6,
            'Ranunculales, ranales, papaverales, rhoeadales, sarraceniales masuk ke kelas ini.
Begitu juga illiciales, nelumbonales, lotus, magnolia vine, anise/adas.
Begitu juga ranunculaceae, buttercup, berberidaceae, barberry, menispermaceae, podophyllaceae, aconites, anemones, clematises,
columbines, delphiniums, celandine, monkshood.
Begitu juga papaveraceae, poppy, fumariaceae.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.4',
            'Hamamelididae',
            NULL,
            '583.4 Hamamelididae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Hamamelidales, urticales, fagales, betulades, juglandales masuk ke kelas ini."},{"type":"note","text":"Begitu juga hamamelididae, balanopales, casuarinales, cercidiphyllales, katsura, didymelales, bayberries, candleberry, platanacea,"},{"type":"note","text":"hazel, urticacea."},{"type":"note","text":"Begitu juga ironwood/kayuulin, nettle/jelatang, cannabaceae, moraceae, mulberry/murbai, ulmaceae, elm, figs, hackberries, hops,"},{"type":"note","text":"osage, pileas, ramie, hemps/rami, marijuana/mariyuana."},{"type":"note","text":"Begitu juga castaneoideae, chesnuts/kastanye, fagoideae, beeches, quercoideae, oaks/ek, cork oak, alders, filberts, hazelnut,"},{"type":"note","text":"betulaceae, hickories, pecans, butternut, walnut/kenari."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":6,"raw_title":"583.4 Hamamelididae"}]'::jsonb,
            6,
            'Hamamelidales, urticales, fagales, betulades, juglandales masuk ke kelas ini.
Begitu juga hamamelididae, balanopales, casuarinales, cercidiphyllales, katsura, didymelales, bayberries, candleberry, platanacea,
hazel, urticacea.
Begitu juga ironwood/kayuulin, nettle/jelatang, cannabaceae, moraceae, mulberry/murbai, ulmaceae, elm, figs, hackberries, hops,
osage, pileas, ramie, hemps/rami, marijuana/mariyuana.
Begitu juga castaneoideae, chesnuts/kastanye, fagoideae, beeches, quercoideae, oaks/ek, cork oak, alders, filberts, hazelnut,
betulaceae, hickories, pecans, butternut, walnut/kenari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.5',
            'Caryophyllidae',
            NULL,
            '583.5 Caryophyllidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Caryophyllales, cactales, polygonales masuk ke kelas ini."},{"type":"note","text":"Begitu juga plumbaginales, theligonales, thrifits, beets, bougainvilleas/bougenvil, carnations/anyelir, lithops, spinach/bayam,"},{"type":"note","text":"portulaceae, purslane/krokot."},{"type":"note","text":"Begitu juga cactaceae, cactus/kaktus, dock, rhubarbs, sorrel, polygonaceae, buckwheat."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":6,"raw_title":"583.5 Caryophyllidae"}]'::jsonb,
            6,
            'Caryophyllales, cactales, polygonales masuk ke kelas ini.
Begitu juga plumbaginales, theligonales, thrifits, beets, bougainvilleas/bougenvil, carnations/anyelir, lithops, spinach/bayam,
portulaceae, purslane/krokot.
Begitu juga cactaceae, cactus/kaktus, dock, rhubarbs, sorrel, polygonaceae, buckwheat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.6',
            'Dilleniidae',
            NULL,
            '583.6 Dilleniidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Theales, violales, passiflorales, begoniales, tamaricales, cucurbitales, capparales, salicales, ebenales, primulales, diapensiales,"},{"type":"note","text":"thymelaleales, malvales, euphorbiales, moringaceae masuk ke kelas ini."},{"type":"note","text":"Begitu juga ebony, papaya/pepaya, maypop, ercales, ebenaceae, primulaceae, malvaceae, begonias/begonia, cucumber/mentimun,"},{"type":"note","text":"melon, pumpkin/labu, squash, watermelon/semangka."},{"type":"note","text":"Begitu juga dilleniales, paeoniales/peony, tamaricaceae, cabbage/kubis, mustard/mustar, salicaceae, cottonwoods/kapas, kapok/kapuk,"},{"type":"note","text":"salix, blueberry, cranberries, buah kiwi, cacao/kakao, biji cokelat, balsa, jute/yute, cola/kola, lime/limau, cassava/singkong, maniocs/ubi"},{"type":"note","text":"kayu, castor-oil/minyak biji jarak, croton/puring."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":6,"raw_title":"583.6 Dilleniidae"}]'::jsonb,
            6,
            'Theales, violales, passiflorales, begoniales, tamaricales, cucurbitales, capparales, salicales, ebenales, primulales, diapensiales,
thymelaleales, malvales, euphorbiales, moringaceae masuk ke kelas ini.
Begitu juga ebony, papaya/pepaya, maypop, ercales, ebenaceae, primulaceae, malvaceae, begonias/begonia, cucumber/mentimun,
melon, pumpkin/labu, squash, watermelon/semangka.
Begitu juga dilleniales, paeoniales/peony, tamaricaceae, cabbage/kubis, mustard/mustar, salicaceae, cottonwoods/kapas, kapok/kapuk,
salix, blueberry, cranberries, buah kiwi, cacao/kakao, biji cokelat, balsa, jute/yute, cola/kola, lime/limau, cassava/singkong, maniocs/ubi
kayu, castor-oil/minyak biji jarak, croton/puring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.7',
            'Rosidae',
            NULL,
            '583.7 Rosidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Saxifragales, rosales, fabales, nepenthales, myrtales masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang tumbuhan karnivora masuk ke kelas ini."},{"type":"note","text":"Karya komprehensif tentang mangrove, karya komprehensif tentang bakau masuk ke kelas ini."},{"type":"note","text":"Begitu juga currant/kismis, ribes, almond, apple/apel, apricots/aprikot, blackberries, cherries/ceri, peaches/persik , pears/pir, plum,"},{"type":"note","text":"rubus, spireas, strawberry, pimento."},{"type":"note","text":"Begitu juga rosaceae, roses/mawar, eucalyptus/eukaliptus, alfalfa, peanuts/kacang, beans/kacang buncis, tamarind, soybean/kedelai,"},{"type":"note","text":"clove/cengkih, guavas/jambu, jambu biji."},{"type":"note","text":"Begitu juga rutales, sapindales, geraniales, mahogany, balm/balsam, citrus/sitrun, orange/jeruk, lemon, mango/mangga."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":7,"raw_title":"583.7 Rosidae"}]'::jsonb,
            7,
            'Saxifragales, rosales, fabales, nepenthales, myrtales masuk ke kelas ini.
Karya komprehensif tentang tumbuhan karnivora masuk ke kelas ini.
Karya komprehensif tentang mangrove, karya komprehensif tentang bakau masuk ke kelas ini.
Begitu juga currant/kismis, ribes, almond, apple/apel, apricots/aprikot, blackberries, cherries/ceri, peaches/persik , pears/pir, plum,
rubus, spireas, strawberry, pimento.
Begitu juga rosaceae, roses/mawar, eucalyptus/eukaliptus, alfalfa, peanuts/kacang, beans/kacang buncis, tamarind, soybean/kedelai,
clove/cengkih, guavas/jambu, jambu biji.
Begitu juga rutales, sapindales, geraniales, mahogany, balm/balsam, citrus/sitrun, orange/jeruk, lemon, mango/mangga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.8',
            'Rosidae Jenis Lainnya',
            NULL,
            '583.8 Rosidae Jenis Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Connarales, celastrales, rhamnales, oleales, santalales, proteales masuk ke kelas ini."},{"type":"note","text":"Begitu juga cornaceae, ivy, araliaceae, ginseng, sarsaparilla, oleaceae, parsley, celastraceae, jujubes, opiliaceae, viscaceae,"},{"type":"note","text":"proteaceae, waratah."},{"type":"note","text":"Begitu juga olive/zaitun, jasmine/melati."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":7,"raw_title":"583.8 Rosidae Jenis Lainnya"}]'::jsonb,
            7,
            'Connarales, celastrales, rhamnales, oleales, santalales, proteales masuk ke kelas ini.
Begitu juga cornaceae, ivy, araliaceae, ginseng, sarsaparilla, oleaceae, parsley, celastraceae, jujubes, opiliaceae, viscaceae,
proteaceae, waratah.
Begitu juga olive/zaitun, jasmine/melati.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '583.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '583.9',
            'Asteridae',
            NULL,
            '583.9 Asteridae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '583' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Dipsacales, gentianales, polemoniales, scrophulariales, lamiales, campalunales, asterales masuk ke kelas ini."},{"type":"note","text":"Begitu juga calycerales, rubiaceae, plumeria, personales, cinchonas, valerian, biji kopi, asterales, lamiaceae, basil, lavender, teak,"},{"type":"note","text":"thymes, vervain, asteraceae, compositae."},{"type":"note","text":"Begitu juga aster, dahlia, dandelion, sunflower/bunga matahari, mint/menthol, kentang, bengkuang."},{"type":"note","text":"Begitu juga jati, sengon."},{"type":"note","text":"Liliopsida, Monokotil"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":7,"raw_title":"583.9 Asteridae"}]'::jsonb,
            7,
            'Dipsacales, gentianales, polemoniales, scrophulariales, lamiales, campalunales, asterales masuk ke kelas ini.
Begitu juga calycerales, rubiaceae, plumeria, personales, cinchonas, valerian, biji kopi, asterales, lamiaceae, basil, lavender, teak,
thymes, vervain, asteraceae, compositae.
Begitu juga aster, dahlia, dandelion, sunflower/bunga matahari, mint/menthol, kentang, bengkuang.
Begitu juga jati, sengon.
Liliopsida, Monokotil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.3',
            'Liliidae',
            NULL,
            '584.3 Liliidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Liliaceae, alliaceae, amaryllidaceae, triuridales, iridales, zingiberales masuk ke kelas ini."},{"type":"note","text":"Begitu juga lilies/lily, saffron, iridaceae, cannaceae, garlics, leeks, onion/bawang, agavaceae, ginger/jahe, daffodil, narcissus."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.3 Liliidae"}]'::jsonb,
            8,
            'Liliaceae, alliaceae, amaryllidaceae, triuridales, iridales, zingiberales masuk ke kelas ini.
Begitu juga lilies/lily, saffron, iridaceae, cannaceae, garlics, leeks, onion/bawang, agavaceae, ginger/jahe, daffodil, narcissus.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.4',
            'Orchidales',
            NULL,
            '584.4 Orchidales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Vanili, anggrek masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.4 Orchidales"}]'::jsonb,
            8,
            'Vanili, anggrek masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.5',
            'Arecidae',
            NULL,
            '584.5 Arecidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Pohon kelapa, nipa, palem, sawit, rotan masuk ke kelas ini."},{"type":"note","text":"Begitu juga trembesi, lamtoro, akasia."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.5 Arecidae"}]'::jsonb,
            8,
            'Pohon kelapa, nipa, palem, sawit, rotan masuk ke kelas ini.
Begitu juga trembesi, lamtoro, akasia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.6',
            'Cyclanthales, Arales, Pandanales, Typhales',
            NULL,
            '584.6 Cyclanthales, Arales, Pandanales, Typhales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Cyclanthaceae, araceae, pandanaceae, typhaceae masuk ke kelas ini."},{"type":"note","text":"Begitu juga pandan."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.6 Cyclanthales, Arales, Pandanales, Typhales"}]'::jsonb,
            8,
            'Cyclanthaceae, araceae, pandanaceae, typhaceae masuk ke kelas ini.
Begitu juga pandan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.7',
            'Alismidae',
            NULL,
            '584.7 Alismidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Alismales, hydrocharitales, najadales masuk ke kelas ini."},{"type":"note","text":"Begitu juga alismaceae, pondweed."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.7 Alismidae"}]'::jsonb,
            8,
            'Alismales, hydrocharitales, najadales masuk ke kelas ini.
Begitu juga alismaceae, pondweed.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.8',
            'Commelinidae',
            NULL,
            '584.8 Commelinidae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Juncales, cyperales, bromeliales, commelinales, eriocaulales masuk ke kelas ini."},{"type":"note","text":"Begitu juga restionales, thurniaceae."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":8,"raw_title":"584.8 Commelinidae"}]'::jsonb,
            8,
            'Juncales, cyperales, bromeliales, commelinales, eriocaulales masuk ke kelas ini.
Begitu juga restionales, thurniaceae.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.9',
            'Poales, Graminales, Graminae, Rumput-rumputan',
            NULL,
            '584.9 Poales, Graminales, Graminae, Rumput-rumputan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Bambuseae, bambu, poaceae, panicoideae masuk ke kelas ini."},{"type":"note","text":"Pinofita, Gymnospermae"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"584.9 Poales, Graminales, Graminae, Rumput-rumputan"}]'::jsonb,
            9,
            'Bambuseae, bambu, poaceae, panicoideae masuk ke kelas ini.
Pinofita, Gymnospermae'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.2',
            'Pinaceae, Pinus, Cemara',
            NULL,
            '585.2 Pinaceae, Pinus, Cemara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Karya komprehensif tentang cedar, karya komprehensif tentang pinus, karya komprehensif tentang cemara masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.2 Pinaceae, Pinus, Cemara"}]'::jsonb,
            9,
            'Karya komprehensif tentang cedar, karya komprehensif tentang pinus, karya komprehensif tentang cemara masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.3',
            'Padocarpaceae',
            NULL,
            '585.3 Padocarpaceae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.3 Padocarpaceae"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.4',
            'Cupressaceae, Cypress',
            NULL,
            '585.4 Cupressaceae, Cypress',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.4 Cupressaceae, Cypress"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.5',
            'Taxodiaceae',
            NULL,
            '585.5 Taxodiaceae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.5 Taxodiaceae"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.6',
            'Taxales',
            NULL,
            '585.6 Taxales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.6 Taxales"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.7',
            'Ginkgoales',
            NULL,
            '585.7 Ginkgoales',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.7 Ginkgoales"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.8',
            'Gneticae',
            NULL,
            '585.8 Gneticae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.8 Gneticae"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '585.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '585.9',
            'Cycads, Cycadaceae',
            'Cycadales',
            '585.9 Cycadales/Cycads, Cycadaceae',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '585' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"585.9 Cycadales/Cycads, Cycadaceae"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '587.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '587.2',
            'Sphenopsida, Tumbuhan Ekor Kuda, Tanaman Ekor Kuda',
            NULL,
            '587.2 Sphenopsida, Tumbuhan Ekor Kuda, Tanaman Ekor Kuda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '587' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"587.2 Sphenopsida, Tumbuhan Ekor Kuda, Tanaman Ekor Kuda"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '587.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '587.3',
            'Polypodiopsida, Tumbuhan Pakis, Tanaman Pakis',
            NULL,
            '587.3 Polypodiopsida, Tumbuhan Pakis, Tanaman Pakis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '587' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan paku-pakuan, tanaman paku-pakuan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"587.3 Polypodiopsida, Tumbuhan Pakis, Tanaman Pakis"}]'::jsonb,
            10,
            'Tumbuhan paku-pakuan, tanaman paku-pakuan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '587.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '587.4',
            'Psilopsida, Tumbuhan Kumis Kucing, Tanaman Kumis Kucing',
            NULL,
            '587.4 Psilopsida, Tumbuhan Kumis Kucing, Tanaman Kumis Kucing',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '587' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"587.4 Psilopsida, Tumbuhan Kumis Kucing, Tanaman Kumis Kucing"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '587.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '587.9',
            'Lycopsida',
            NULL,
            '587.9 Lycopsida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '587' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"587.9 Lycopsida"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '588.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '588.2',
            'Bryopsida, Musci',
            NULL,
            '588.2 Bryopsida, Musci',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Lumut masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"588.2 Bryopsida, Musci"}]'::jsonb,
            10,
            'Lumut masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '588.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '588.3',
            'Hepatopsida',
            NULL,
            '588.3 Hepatopsida',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '588' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":10,"raw_title":"588.3 Hepatopsida"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '580.73598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '580.73598',
            'Kebun Botani di Indonesia',
            NULL,
            '580.73598 Kebun Botani di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '580.73' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tambahkan pada nomor dasar 580.73 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: Kebun Raya Bogor 580.735982412."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":2,"raw_title":"580.73598 Kebun Botani di Indonesia"}]'::jsonb,
            2,
            'Tambahkan pada nomor dasar 580.73 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: Kebun Raya Bogor 580.735982412.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.48'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.48',
            'Tumbuhan Daun-daunan, Tanaman Daun-daunan',
            NULL,
            '581.48 Tumbuhan Daun-daunan, Tanaman Daun-daunan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.48 Tumbuhan Daun-daunan, Tanaman Daun-daunan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.68'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.68',
            'Tumbuhan Langka, Tanaman Langka',
            NULL,
            '581.68 Tumbuhan Langka, Tanaman Langka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581.6' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan yang sudah punah, tanaman yang sudah punah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.68 Tumbuhan Langka, Tanaman Langka"}]'::jsonb,
            3,
            'Tumbuhan yang sudah punah, tanaman yang sudah punah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.464'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.464',
            'Tumbuhan Buah-buahan, Tanaman Buah-buahan',
            NULL,
            '581.464 Tumbuhan Buah-buahan, Tanaman Buah-buahan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":3,"raw_title":"581.464 Tumbuhan Buah-buahan, Tanaman Buah-buahan"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '581.9598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '581.9598',
            'Tumbuhan di Indonesia, Tanaman di Indonesia, Flora di Indonesia',
            NULL,
            '581.9598 Tumbuhan di Indonesia, Tanaman di Indonesia, Flora di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '581.9' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan khas Indonesia, tanaman khas Indonesia masuk ke kelas ini."},{"type":"note","text":"Sejarah botani di Indonesia, sejarah ilmu tumbuhan di Indonesia masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 581.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: tumbuhan di kota Bandung 581.95982432, tanaman di kota Malang 581.95982822."},{"type":"note","text":"Tumbuhan dengan Karakteristik Khusus"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"581.9598 Tumbuhan di Indonesia, Tanaman di Indonesia, Flora di Indonesia"}]'::jsonb,
            4,
            'Tumbuhan khas Indonesia, tanaman khas Indonesia masuk ke kelas ini.
Sejarah botani di Indonesia, sejarah ilmu tumbuhan di Indonesia masuk ke kelas ini.
Tambahkan pada nomor dasar 581.9 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: tumbuhan di kota Bandung 581.95982432, tanaman di kota Malang 581.95982822.
Tumbuhan dengan Karakteristik Khusus'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.12',
            'Tumbuhan Herbal, Tanaman Herbal',
            NULL,
            '582.12 Tumbuhan Herbal, Tanaman Herbal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tanaman obat, tumbuhan obat, tumbuhan jamu, tanaman jamu, apotek hidup masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"582.12 Tumbuhan Herbal, Tanaman Herbal"}]'::jsonb,
            4,
            'Tanaman obat, tumbuhan obat, tumbuhan jamu, tanaman jamu, apotek hidup masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.13',
            'Bunga',
            NULL,
            '582.13 Bunga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Karya interdisipliner tentang bunga, bunga-bungaan masuk ke kelas ini."},{"type":"note","text":"Begitu juga bunga liar, puspa."},{"type":"exclusion_note","text":"Jangan digunakan untuk bunga rafflesia, bunga bangkai, bunga monster, bunga lily; kelaskan di 583.2."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"582.13 Bunga"}]'::jsonb,
            5,
            'Karya interdisipliner tentang bunga, bunga-bungaan masuk ke kelas ini.
Begitu juga bunga liar, puspa.
Jangan digunakan untuk bunga rafflesia, bunga bangkai, bunga monster, bunga lily; kelaskan di 583.2.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.16',
            'Pohon',
            NULL,
            '582.16 Pohon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Karya komprehensif tentang pohon, pepohonan, pohon-pohonan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"582.16 Pohon"}]'::jsonb,
            5,
            'Karya komprehensif tentang pohon, pepohonan, pohon-pohonan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.17',
            'Semak',
            NULL,
            '582.17 Semak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Karya komprehensif tentang semak-belukar masuk ke kelas ini."},{"type":"note","text":"Begitu juga tumbuhan perdu, tanaman perdu."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"582.17 Semak"}]'::jsonb,
            5,
            'Karya komprehensif tentang semak-belukar masuk ke kelas ini.
Begitu juga tumbuhan perdu, tanaman perdu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.18',
            'Tumbuhan Merambat, Tanaman Merambat, Tumbuhan Menjalar, Tanaman Menjalar',
            NULL,
            '582.18 Tumbuhan Merambat, Tanaman Merambat, Tumbuhan Menjalar, Tanaman Menjalar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tumbuhan merayap, tanaman merayap masuk ke kelas ini."},{"type":"note","text":"Magnoliopsida, Dikotil"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":5,"raw_title":"582.18 Tumbuhan Merambat, Tanaman Merambat, Tumbuhan Menjalar, Tanaman Menjalar"}]'::jsonb,
            5,
            'Tumbuhan merayap, tanaman merayap masuk ke kelas ini.
Magnoliopsida, Dikotil'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '582.1209598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '582.1209598',
            'Tumbuhan Herbal di Indonesia, Tanaman Herbal di Indonesia',
            NULL,
            '582.1209598 Tumbuhan Herbal di Indonesia, Tanaman Herbal di Indonesia',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '582.12' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"},{"type":"note","text":"Tanaman obat, tumbuhan obat, tumbuhan jamu, tanaman jamu, apotek hidup dari Indonesia masuk ke kelas ini."},{"type":"example","text":"Contoh: myrmecodia/sarang semut, rosella, ling zhe/daun dewa, buah merah, curcuma/temu lawak, pace/mengkudu, habbatussauda,"},{"type":"note","text":"habatus sauda/jintan hitam, sambiloto, daun sirih, pegagan, dan lain-lain."}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":4,"raw_title":"582.1209598 Tumbuhan Herbal di Indonesia, Tanaman Herbal di Indonesia"}]'::jsonb,
            4,
            'Tanaman obat, tumbuhan obat, tumbuhan jamu, tanaman jamu, apotek hidup dari Indonesia masuk ke kelas ini.
Contoh: myrmecodia/sarang semut, rosella, ling zhe/daun dewa, buah merah, curcuma/temu lawak, pace/mengkudu, habbatussauda,
habatus sauda/jintan hitam, sambiloto, daun sirih, pegagan, dan lain-lain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '584.84'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '584.84',
            'Papyrus',
            NULL,
            '584.84 Papyrus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '584.8' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Ilmu Tumbuhan, Botani"}]'::jsonb,
            '[{"file":"Kelas 580-589.pdf","page":9,"raw_title":"584.84 Papyrus"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 580–589 (Tanaman / Botani) Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
