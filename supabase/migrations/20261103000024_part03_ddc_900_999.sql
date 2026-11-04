-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 4–4 [927.2 … 944.06] (Bagian 03 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.2',
            'Biografi Arsitek dan Ahli Arsitektur',
            NULL,
            '927.2 Biografi Arsitek dan Ahli Arsitektur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 720.92 arsitek, ahli arsitektur."},{"type":"note","text":"Tambahkan pada nomor dasar 927.2 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi arsitek dari Texas 927.2764 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":25,"raw_title":"927.2 Biografi Arsitek dan Ahli Arsitektur"}]'::jsonb,
            25,
            'Nomor opsional: 720.92 arsitek, ahli arsitektur.
Tambahkan pada nomor dasar 927.2 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi arsitek dari Texas 927.2764 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.3',
            'Biografi Ahli Seni Patung dan Seni Plastik',
            NULL,
            '927.3 Biografi Ahli Seni Patung dan Seni Plastik',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi pematung, biografi pemahat, biografi perupa masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi pematung dan pemahat dari Mesir Kuno 927.332 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":25,"raw_title":"927.3 Biografi Ahli Seni Patung dan Seni Plastik"}]'::jsonb,
            25,
            'Biografi pematung, biografi pemahat, biografi perupa masuk ke kelas ini.
Tambahkan pada nomor dasar 927.3 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi pematung dan pemahat dari Mesir Kuno 927.332 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.4',
            'Biografi Ahli Seni Grafika dan Seni Dekoratif',
            NULL,
            '927.4 Biografi Ahli Seni Grafika dan Seni Dekoratif',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 740.92 ahli seni grafika dan seni dekoratif."},{"type":"note","text":"Biografi ahli seni grafika saja, biografi ahli seni dekoratif saja, atau untuk keduanya masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi ahli desain grafis, biografi ahli seni instalasi."},{"type":"note","text":"Tambahkan pada nomor dasar 927.4 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli seni grafika dan seni dekoratif dari Vermont 927.4743 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":25,"raw_title":"927.4 Biografi Ahli Seni Grafika dan Seni Dekoratif"}]'::jsonb,
            25,
            'Nomor opsional: 740.92 ahli seni grafika dan seni dekoratif.
Biografi ahli seni grafika saja, biografi ahli seni dekoratif saja, atau untuk keduanya masuk ke kelas ini.
Begitu juga biografi ahli desain grafis, biografi ahli seni instalasi.
Tambahkan pada nomor dasar 927.4 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli seni grafika dan seni dekoratif dari Vermont 927.4743 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.5',
            'Biografi Pelukis dan Ahli Seni Lukis',
            NULL,
            '927.5 Biografi Pelukis dan Ahli Seni Lukis',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 759 pelukis, ahli seni lukis."},{"type":"note","text":"Tambahkan pada nomor dasar 927.5 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi pelukis dari Belanda 927.5492 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.5 Biografi Pelukis dan Ahli Seni Lukis"}]'::jsonb,
            26,
            'Nomor opsional: 759 pelukis, ahli seni lukis.
Tambahkan pada nomor dasar 927.5 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi pelukis dari Belanda 927.5492 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.6',
            'Biografi Ahli Percetakan dan Ahli Mencetak',
            NULL,
            '927.6 Biografi Ahli Percetakan dan Ahli Mencetak',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 769.92 ahli percetakan, ahli mencetak."},{"type":"note","text":"Biografi pengukir, biografi ahli ukir masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.6 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi ahli percetakan dari Munchen Jerman 927.643364 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.6 Biografi Ahli Percetakan dan Ahli Mencetak"}]'::jsonb,
            26,
            'Nomor opsional: 769.92 ahli percetakan, ahli mencetak.
Biografi pengukir, biografi ahli ukir masuk ke kelas ini.
Tambahkan pada nomor dasar 927.6 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi ahli percetakan dari Munchen Jerman 927.643364 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.7',
            'Biografi Ahli Fotografi dan Fotografer',
            NULL,
            '927.7 Biografi Ahli Fotografi dan Fotografer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 770.92 untuk ahli fotografi, biografi fotografer."},{"type":"note","text":"Biografi ahli sinematografi, biografi sinematografer, biografi ahli videografi, biografi videografer masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.7 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi fotografer dari Wales 927.7429 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":26,"raw_title":"927.7 Biografi Ahli Fotografi dan Fotografer"}]'::jsonb,
            26,
            'Nomor opsional: 770.92 untuk ahli fotografi, biografi fotografer.
Biografi ahli sinematografi, biografi sinematografer, biografi ahli videografi, biografi videografer masuk ke kelas ini.
Tambahkan pada nomor dasar 927.7 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi fotografer dari Wales 927.7429 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.8',
            'Biografi Musisi, Ahli Musik, dan Komposer',
            NULL,
            '927.8 Biografi Musisi, Ahli Musik, dan Komposer',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 780.92 musisi, ahli musik, komposer."},{"type":"note","text":"Biografi musikus, biografi pemusik masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 927.8 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi musikus dari Tennesse 927.8768 ."},{"type":"note","text":"Tambahkan pada nomor dasar 927.8 dengan mengikuti angka 7 dalam 780 - 789 ."},{"type":"example","text":"Contoh: biografi penyanyi 927.82 (bukan 927.782), biografi pemusik Rock 927.8166 (bukan 927.78166)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.8 Biografi Musisi, Ahli Musik, dan Komposer"}]'::jsonb,
            28,
            'Nomor opsional: 780.92 musisi, ahli musik, komposer.
Biografi musikus, biografi pemusik masuk ke kelas ini.
Tambahkan pada nomor dasar 927.8 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi musikus dari Tennesse 927.8768 .
Tambahkan pada nomor dasar 927.8 dengan mengikuti angka 7 dalam 780 - 789 .
Contoh: biografi penyanyi 927.82 (bukan 927.782), biografi pemusik Rock 927.8166 (bukan 927.78166).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.9',
            'Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan',
            NULL,
            '927.9 Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 790.92 ahli kegiatan rekreasional dan seni pertunjukan."},{"type":"note","text":"Tambahkan pada nomor dasar 927.9 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: biografi tokoh kegiatan rekreasional dan seni pertunjukan dari Venezuela 927.987 ."},{"type":"note","text":"Tambahkan pada nomor dasar 927.9 dengan mengikuti angka 7 dalam 790 - 799 ."},{"type":"example","text":"Contoh: biografi pemain film 927.9143 (bukan 927.79143), biografi pemain teater dan drama 927.92 (bukan 927.792), biografi atlet"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":28,"raw_title":"927.9 Biografi Tokoh Kegiatan Rekreasional dan Seni Pertunjukan"}]'::jsonb,
            28,
            'Nomor opsional: 790.92 ahli kegiatan rekreasional dan seni pertunjukan.
Tambahkan pada nomor dasar 927.9 notasi 3 - 9 dari Tabel 2 .
Contoh: biografi tokoh kegiatan rekreasional dan seni pertunjukan dari Venezuela 927.987 .
Tambahkan pada nomor dasar 927.9 dengan mengikuti angka 7 dalam 790 - 799 .
Contoh: biografi pemain film 927.9143 (bukan 927.79143), biografi pemain teater dan drama 927.92 (bukan 927.792), biografi atlet'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '927.0598'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '927.0598',
            'Biografi Seniman dan Ahli Kesenian dari Indonesia',
            NULL,
            '927.0598 Biografi Seniman dan Ahli Kesenian dari Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '927' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 927.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci."},{"type":"example","text":"Contoh: biografi seniman dari Kota Yogyakarta 927.0598275 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":24,"raw_title":"927.0598 Biografi Seniman dan Ahli Kesenian dari Indonesia"}]'::jsonb,
            24,
            'Tambahkan pada nomor dasar 927.0 notasi dari Tabel 2 Perluasan Wilayah Indonesia untuk lokasi yang lebih rinci.
Contoh: biografi seniman dari Kota Yogyakarta 927.0598275 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '928.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '928.1',
            'Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Amerika',
            NULL,
            '928.1 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Amerika',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '928' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi sejarawan Amerika masuk ke kelas ini."},{"type":"note","text":"Begitu juga biografi sastrawan, penyair, penulis, dan pengarang Amerika."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":29,"raw_title":"928.1 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Amerika"}]'::jsonb,
            29,
            'Biografi sejarawan Amerika masuk ke kelas ini.
Begitu juga biografi sastrawan, penyair, penulis, dan pengarang Amerika.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '928.2 - 928.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '928.2 - 928.9',
            'Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi dari Bahasa Tertentu',
            NULL,
            '928.2 - 928.9 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi dari Bahasa Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '928' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 928 notasi 2 - 9 dari Tabel 6 ."},{"type":"example","text":"Contoh: biografi sastrawan Inggris 928.21 , biografi sastrawan Melayu 928.9928 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":29,"raw_title":"928.2 - 928.9 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi dari Bahasa Tertentu"}]'::jsonb,
            29,
            'Tambahkan pada nomor dasar 928 notasi 2 - 9 dari Tabel 6 .
Contoh: biografi sastrawan Inggris 928.21 , biografi sastrawan Melayu 928.9928 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '928.99221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '928.99221',
            'Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Indonesia',
            NULL,
            '928.99221 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Indonesia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '928' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Nomor opsional: 959.80092 ahli sejarah Indonesia."},{"type":"note","text":"Nomor opsional: 928.1 biografi ahli sastra, biografi ahli sejarah, biografi ahli biografi, biografi ahli genealogi Indonesia."},{"type":"note","text":"Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Option B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa"},{"type":"note","text":"Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa."},{"type":"note","text":"Lebih direkomendasikan menggunakan 928.99221 untuk biografi ahli sastra, biografi ahli sejarah, biografi ahli biografi, biografi ahli"},{"type":"note","text":"genealogi Indonesia."},{"type":"note","text":"Biografi sejarawan Indonesia masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang biografi sastrawan, penyair, penulis, dan pengarang Indonesia."},{"type":"note","text":"Genealogi, Nama, Tanda Kehormatan"}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":29,"raw_title":"928.99221 Biografi Ahli Sastra, Biografi Ahli Sejarah, Biografi Ahli Biografi, Biografi Ahli Genealogi Indonesia"}]'::jsonb,
            29,
            'Nomor opsional: 959.80092 ahli sejarah Indonesia.
Nomor opsional: 928.1 biografi ahli sastra, biografi ahli sejarah, biografi ahli biografi, biografi ahli genealogi Indonesia.
Berdasarkan instruksi Tabel 6 DDC Edisi 23 halaman 728 Option B notasi -1 dapat digunakan untuk bahasa tertentu termasuk bahasa
Indonesia dan apabila notasi -1 digunakan untuk bahasa Indonesia maka gunakan notasi -91 untuk bahasa Indo-Eropa.
Lebih direkomendasikan menggunakan 928.99221 untuk biografi ahli sastra, biografi ahli sejarah, biografi ahli biografi, biografi ahli
genealogi Indonesia.
Biografi sejarawan Indonesia masuk ke kelas ini.
Begitu juga karya komprehensif tentang biografi sastrawan, penyair, penulis, dan pengarang Indonesia.
Genealogi, Nama, Tanda Kehormatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.1',
            'Genealogi, Silsilah',
            NULL,
            '929.1 Genealogi, Silsilah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Genealogi: ilmu yang mempelajari tentang silsilah."},{"type":"note","text":"Karya komprehensif tentang riset silsilah, penelitian silsilah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.1 Genealogi, Silsilah"}]'::jsonb,
            30,
            'Genealogi: ilmu yang mempelajari tentang silsilah.
Karya komprehensif tentang riset silsilah, penelitian silsilah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.2',
            'Sejarah Keluarga',
            NULL,
            '929.2 Sejarah Keluarga',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Biografi keluarga masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.2 Sejarah Keluarga"}]'::jsonb,
            30,
            'Biografi keluarga masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.3',
            'Sumber-sumber Genealogi',
            NULL,
            '929.3 Sumber-sumber Genealogi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Dokumen keluarga, catatan sensus, catatan sipil, catatan pengadilan, surat wasiat keluarga masuk ke kelas ini."},{"type":"note","text":"Begitu juga akta kelahiran, buku nikah, kartu keluarga, surat keterangan kelakuan baik/SKKB."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.3 Sumber-sumber Genealogi"}]'::jsonb,
            30,
            'Dokumen keluarga, catatan sensus, catatan sipil, catatan pengadilan, surat wasiat keluarga masuk ke kelas ini.
Begitu juga akta kelahiran, buku nikah, kartu keluarga, surat keterangan kelakuan baik/SKKB.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.4',
            'Nama-nama Perorangan, Nama-nama Pribadi',
            NULL,
            '929.4 Nama-nama Perorangan, Nama-nama Pribadi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya interdisipliner tentang nama; kelaskan di nomor 929.97 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.4 Nama-nama Perorangan, Nama-nama Pribadi"}]'::jsonb,
            31,
            'Jangan digunakan untuk karya interdisipliner tentang nama; kelaskan di nomor 929.97 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.5',
            'Catatan pada Makam dan Kuburan',
            NULL,
            '929.5 Catatan pada Makam dan Kuburan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Epithaps/tulisan di batu nisan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.5 Catatan pada Makam dan Kuburan"}]'::jsonb,
            31,
            'Epithaps/tulisan di batu nisan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.6',
            'Ilmu tentang Lambang dan Mahkota',
            NULL,
            '929.6 Ilmu tentang Lambang dan Mahkota',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Lambang negara, lambang kebangsaan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.6 Ilmu tentang Lambang dan Mahkota"}]'::jsonb,
            31,
            'Lambang negara, lambang kebangsaan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.7',
            'Gelar Bangsawan dan Kebangsawanan',
            NULL,
            '929.7 Gelar Bangsawan dan Kebangsawanan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Sejarah kebangsawanan, sejarah keluarga bangsawan masuk ke kelas ini."},{"type":"note","text":"Begitu juga keturunan raja, ningrat, dan gelar keningratan."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":31,"raw_title":"929.7 Gelar Bangsawan dan Kebangsawanan"}]'::jsonb,
            31,
            'Sejarah kebangsawanan, sejarah keluarga bangsawan masuk ke kelas ini.
Begitu juga keturunan raja, ningrat, dan gelar keningratan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.9',
            'Bentuk-bentuk Insignia dan Identifikasi',
            NULL,
            '929.9 Bentuk-bentuk Insignia dan Identifikasi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Identifikasi pribadi, identitas diri (kartu tanda penduduk/KTP, kartu nama, kartu pengenal), identifikasi kendaraan bermotor (pelat nomor,"},{"type":"note","text":"surat tanda nomor kendaraan/STNK, bukti kepemilikan kendaraan/BPKB) masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang segel."},{"type":"note","text":"Begitu juga emblem."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.9 Bentuk-bentuk Insignia dan Identifikasi"}]'::jsonb,
            32,
            'Identifikasi pribadi, identitas diri (kartu tanda penduduk/KTP, kartu nama, kartu pengenal), identifikasi kendaraan bermotor (pelat nomor,
surat tanda nomor kendaraan/STNK, bukti kepemilikan kendaraan/BPKB) masuk ke kelas ini.
Begitu juga karya komprehensif tentang segel.
Begitu juga emblem.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.33 - 929.39'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.33 - 929.39',
            'Sumber-sumber Genealogi di Lokasi Tertentu',
            NULL,
            '929.33 - 929.39 Sumber-sumber Genealogi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Catatan sensus di lokasi tertentu masuk ke kelas ini."},{"type":"note","text":"Tambahkan pada nomor dasar 929.3 notasi 3 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: sensus penduduk di Amerika Serikat 929.373 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.33 - 929.39 Sumber-sumber Genealogi di Lokasi Tertentu"}]'::jsonb,
            30,
            'Catatan sensus di lokasi tertentu masuk ke kelas ini.
Tambahkan pada nomor dasar 929.3 notasi 3 - 9 dari Tabel 2 .
Contoh: sensus penduduk di Amerika Serikat 929.373 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.73 - 929.79'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.73 - 929.79',
            'Kebangsawanan di Negara Eropa Lainnya',
            NULL,
            '929.73 - 929.79 Kebangsawanan di Negara Eropa Lainnya',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.7 dengan mengikuti angka 4 notasi 43 - 49 dari Tabel 2 ."},{"type":"example","text":"Contoh: anggota bangsawan Prancis 929.74 (bukan 929.744)."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.73 - 929.79 Kebangsawanan di Negara Eropa Lainnya"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 929.7 dengan mengikuti angka 4 notasi 43 - 49 dari Tabel 2 .
Contoh: anggota bangsawan Prancis 929.74 (bukan 929.744).'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.81'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.81',
            'Medali, Lencana, Tanda Jasa, Anugerah dan Penghargaan',
            NULL,
            '929.81 Medali, Lencana, Tanda Jasa, Anugerah dan Penghargaan',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.81 notasi 1 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: medali, lencana, dan tanda jasa di Jerman 929.8143 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.81 Medali, Lencana, Tanda Jasa, Anugerah dan Penghargaan"}]'::jsonb,
            32,
            'Tambahkan pada nomor dasar 929.81 notasi 1 - 9 dari Tabel 2 .
Contoh: medali, lencana, dan tanda jasa di Jerman 929.8143 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.88'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.88',
            'Tanda Tangan, Paraf',
            NULL,
            '929.88 Tanda Tangan, Paraf',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tanda tangan yang berhubungan dengan subjek tertentu ke dalam subjek masing-masing ditambah notasi -075 dari Tabel 1 ."},{"type":"example","text":"Contoh: tanda tangan pemain sepak bola 796.334075 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":32,"raw_title":"929.88 Tanda Tangan, Paraf"}]'::jsonb,
            32,
            'Tanda tangan yang berhubungan dengan subjek tertentu ke dalam subjek masing-masing ditambah notasi -075 dari Tabel 1 .
Contoh: tanda tangan pemain sepak bola 796.334075 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '929.107204 - 929.107209'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '929.107204 - 929.107209',
            'Riset Penelitian Genealogi di Lokasi Tertentu',
            NULL,
            '929.107204 - 929.107209 Riset Penelitian Genealogi di Lokasi Tertentu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '929' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'number_range',
            'verified',
            'pending',
            TRUE,
            FALSE,
            '[{"type":"group_header","text":"Biografi, Genealogi, Tanda Kehormatan"},{"type":"note","text":"Tambahkan pada nomor dasar 929.10720 notasi 4 - 9 dari Tabel 2 ."},{"type":"example","text":"Contoh: riset genealogi di Selandia Baru 929.1072093 ."}]'::jsonb,
            '[{"file":"Kelas 920-929.pdf","page":30,"raw_title":"929.107204 - 929.107209 Riset Penelitian Genealogi di Lokasi Tertentu"}]'::jsonb,
            30,
            'Tambahkan pada nomor dasar 929.10720 notasi 4 - 9 dari Tabel 2 .
Contoh: riset genealogi di Selandia Baru 929.1072093 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.12',
            'Zaman Paleolitikum, Zaman Batu Tua',
            NULL,
            '930.12 Zaman Paleolitikum, Zaman Batu Tua',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang zaman batu masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.12 Zaman Paleolitikum, Zaman Batu Tua"}]'::jsonb,
            3,
            'Karya komprehensif tentang zaman batu masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.13'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.13',
            'Zaman Mesolitikum, Zaman Batu Tengah',
            NULL,
            '930.13 Zaman Mesolitikum, Zaman Batu Tengah',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.13 Zaman Mesolitikum, Zaman Batu Tengah"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.14',
            'Zaman Neolitikum, Zaman Batu Muda',
            NULL,
            '930.14 Zaman Neolitikum, Zaman Batu Muda',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.14 Zaman Neolitikum, Zaman Batu Muda"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.15'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.15',
            'Zaman Tembaga dan Zaman Perunggu',
            NULL,
            '930.15 Zaman Tembaga dan Zaman Perunggu',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"3999 - 1000 SM masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.15 Zaman Tembaga dan Zaman Perunggu"}]'::jsonb,
            3,
            '3999 - 1000 SM masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.16'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.16',
            'Zaman Besi',
            NULL,
            '930.16 Zaman Besi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.16 Zaman Besi"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.072',
            'Riset Penelitian Sejarah Dunia Kuno',
            NULL,
            '930.072 Riset Penelitian Sejarah Dunia Kuno',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":1,"raw_title":"930.072 Riset Penelitian Sejarah Dunia Kuno"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.102'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.102',
            'Aneka Ragam Arkeologi',
            NULL,
            '930.102 Aneka Ragam Arkeologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.102 Aneka Ragam Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.103'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.103',
            'Kamus Arkeologi, Ensiklopedia Arkeologi, Konkordans Arkeologi',
            NULL,
            '930.103 Kamus Arkeologi, Ensiklopedia Arkeologi, Konkordans Arkeologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.103 Kamus Arkeologi, Ensiklopedia Arkeologi, Konkordans Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.105',
            'Terbitan Berseri Arkeologi, Terbitan Berkala Arkeologi',
            NULL,
            '930.105 Terbitan Berseri Arkeologi, Terbitan Berkala Arkeologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Majalah arkeologi, jurnal arkeologi, buletin arkeologi masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.105 Terbitan Berseri Arkeologi, Terbitan Berkala Arkeologi"}]'::jsonb,
            2,
            'Majalah arkeologi, jurnal arkeologi, buletin arkeologi masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.107'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.107',
            'Pendidikan Arkeologi, Pelatihan Arkeologi',
            NULL,
            '930.107 Pendidikan Arkeologi, Pelatihan Arkeologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":2,"raw_title":"930.107 Pendidikan Arkeologi, Pelatihan Arkeologi"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '930.109'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '930.109',
            'Sejarah Arkeologi, Lokasi Geografis Tertentu Arkeologi',
            NULL,
            '930.109 Sejarah Arkeologi, Lokasi Geografis Tertentu Arkeologi',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '930.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan."},{"type":"example","text":"Contoh: arkeologi di Indonesia 930.109598 , sejarah arkeologi di indonesia 930.109598 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":3,"raw_title":"930.109 Sejarah Arkeologi, Lokasi Geografis Tertentu Arkeologi"}]'::jsonb,
            3,
            'Tambahkan notasi dari Tabel 2 atau Tabel 2 Perluasan Wilayah Indonesia apabila diperlukan.
Contoh: arkeologi di Indonesia 930.109598 , sejarah arkeologi di indonesia 930.109598 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '931.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '931.01',
            'Sejarah Awal Cina Tiongkok Kuno sampai Tahun 1523 SM',
            NULL,
            '931.01 Sejarah Awal Cina Tiongkok Kuno sampai Tahun 1523 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '931' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"931.01 Sejarah Awal Cina Tiongkok Kuno sampai Tahun 1523 SM"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '931.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '931.02',
            'Sejarah Cina Tiongkok Kuno Periode Dinasti Shang, Periode Dinasti Yin, Tahun 1523 - 1028 SM',
            NULL,
            '931.02 Sejarah Cina Tiongkok Kuno Periode Dinasti Shang, Periode Dinasti Yin, Tahun 1523 - 1028 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '931' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"931.02 Sejarah Cina Tiongkok Kuno Periode Dinasti Shang, Periode Dinasti Yin, Tahun 1523 - 1028 SM"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '931.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '931.03',
            'Sejarah Cina Tiongkok Kuno Periode Dinasti Zhou, Periode Dinasti Chou, Tahun 1028 - 221 SM',
            NULL,
            '931.03 Sejarah Cina Tiongkok Kuno Periode Dinasti Zhou, Periode Dinasti Chou, Tahun 1028 - 221 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '931' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"931.03 Sejarah Cina Tiongkok Kuno Periode Dinasti Zhou, Periode Dinasti Chou, Tahun 1028 - 221 SM"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '931.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '931.04',
            'Sejarah Cina Tiongkok Kuno Periode Dinasti Qin, Periode Dinasti Ch''in, Periode Dinasti Jin, Periode Dinasti Chin,',
            NULL,
            '931.04 Sejarah Cina Tiongkok Kuno Periode Dinasti Qin, Periode Dinasti Ch''in, Periode Dinasti Jin, Periode Dinasti Chin,',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '931' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Tahun 221 SM - 420 M"},{"type":"note","text":"Sejarah Cina Tiongkok kuno periode Dinasti Han 202 SM - 220 M masuk ke kelas ini."},{"type":"note","text":"Begitu juga tiga kerajaan/sam kok. Begitu juga sejarah Tembok Besar Cina."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"931.04 Sejarah Cina Tiongkok Kuno Periode Dinasti Qin, Periode Dinasti Ch''in, Periode Dinasti Jin, Periode Dinasti Chin,"}]'::jsonb,
            4,
            'Tahun 221 SM - 420 M
Sejarah Cina Tiongkok kuno periode Dinasti Han 202 SM - 220 M masuk ke kelas ini.
Begitu juga tiga kerajaan/sam kok. Begitu juga sejarah Tembok Besar Cina.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.01',
            'Sejarah Awal Mesir Kuno sampai Tahun 332 SM',
            NULL,
            '932.01 Sejarah Awal Mesir Kuno sampai Tahun 332 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":4,"raw_title":"932.01 Sejarah Awal Mesir Kuno sampai Tahun 332 SM"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.021'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.021',
            'Sejarah Mesir Kuno Periode Helenistik, Tahun 332 - 30 SM',
            NULL,
            '932.021 Sejarah Mesir Kuno Periode Helenistik, Tahun 332 - 30 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Helenistik; kelaskan di 938 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.021 Sejarah Mesir Kuno Periode Helenistik, Tahun 332 - 30 SM"}]'::jsonb,
            5,
            'Jangan digunakan untuk sejarah Helenistik; kelaskan di 938 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.022'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.022',
            'Sejarah Mesir Kuno Periode Romawi, Tahun 30 SM - 324 M',
            NULL,
            '932.022 Sejarah Mesir Kuno Periode Romawi, Tahun 30 SM - 324 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Romawi; kelaskan di 937 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.022 Sejarah Mesir Kuno Periode Romawi, Tahun 30 SM - 324 M"}]'::jsonb,
            5,
            'Jangan digunakan untuk sejarah Romawi; kelaskan di 937 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.023'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.023',
            'Sejarah Mesir Kuno Periode Bizantium dan Koptik, Tahun 324 - 640 M',
            NULL,
            '932.023 Sejarah Mesir Kuno Periode Bizantium dan Koptik, Tahun 324 - 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"exclusion_note","text":"Jangan digunakan untuk karya komprehensif tentang sejarah Bizantium; kelaskan di 949.502 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.023 Sejarah Mesir Kuno Periode Bizantium dan Koptik, Tahun 324 - 640 M"}]'::jsonb,
            5,
            'Jangan digunakan untuk karya komprehensif tentang sejarah Bizantium; kelaskan di 949.502 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.105'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.105',
            'Sejarah Mesir Kuno Periode Tahun 1075 - 525 SM',
            NULL,
            '932.105 Sejarah Mesir Kuno Periode Tahun 1075 - 525 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesir kuno periode Dinasti Firaun ke-21 - 26 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.105 Sejarah Mesir Kuno Periode Tahun 1075 - 525 SM"}]'::jsonb,
            5,
            'Sejarah Mesir kuno periode Dinasti Firaun ke-21 - 26 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '932.106'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '932.106',
            'Sejarah Mesir Kuno Periode Persia dan Kerajaan Mesir Kuno Terakhir, Tahun 525 - 332 SM',
            NULL,
            '932.106 Sejarah Mesir Kuno Periode Persia dan Kerajaan Mesir Kuno Terakhir, Tahun 525 - 332 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '932' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Mesir kuno periode Dinasti Firaun ke-27 - 31 masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Persia; kelaskan di 935.05 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"932.106 Sejarah Mesir Kuno Periode Persia dan Kerajaan Mesir Kuno Terakhir, Tahun 525 - 332 SM"}]'::jsonb,
            5,
            'Sejarah Mesir kuno periode Dinasti Firaun ke-27 - 31 masuk ke kelas ini.
Jangan digunakan untuk sejarah Persia; kelaskan di 935.05 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933.01',
            'Sejarah Awal Palestina Setelah Keluarnya Bangsa Yahudi dari Mesir, Tahun 1225 SM',
            NULL,
            '933.01 Sejarah Awal Palestina Setelah Keluarnya Bangsa Yahudi dari Mesir, Tahun 1225 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"933.01 Sejarah Awal Palestina Setelah Keluarnya Bangsa Yahudi dari Mesir, Tahun 1225 SM"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933.02',
            'Sejarah Duabelas Suku Yahudi Bani Israel, Tahun 1225 - 922 SM',
            NULL,
            '933.02 Sejarah Duabelas Suku Yahudi Bani Israel, Tahun 1225 - 922 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Palestina kuno periode pemerintahan Saul, periode pemerintahan Daud, periode pemerintahan Sulaiman masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":5,"raw_title":"933.02 Sejarah Duabelas Suku Yahudi Bani Israel, Tahun 1225 - 922 SM"}]'::jsonb,
            5,
            'Sejarah Palestina kuno periode pemerintahan Saul, periode pemerintahan Daud, periode pemerintahan Sulaiman masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933.03',
            'Sejarah Palestina Kuno Periode Penjajahan Asing, Tahun 922 - 168 SM',
            NULL,
            '933.03 Sejarah Palestina Kuno Periode Penjajahan Asing, Tahun 922 - 168 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Palestina kuno periode penjajahan Assyiria, Persia, Babilonia, Helenistik masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Assyiria; kelaskan di 935.03 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Persia; kelaskan di 935.05 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Babilonia; kelaskan di 935.5 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Helenistik; kelaskan di 938 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"933.03 Sejarah Palestina Kuno Periode Penjajahan Asing, Tahun 922 - 168 SM"}]'::jsonb,
            6,
            'Sejarah Palestina kuno periode penjajahan Assyiria, Persia, Babilonia, Helenistik masuk ke kelas ini.
Jangan digunakan untuk sejarah Assyiria; kelaskan di 935.03 .
Jangan digunakan untuk sejarah Persia; kelaskan di 935.05 .
Jangan digunakan untuk sejarah Babilonia; kelaskan di 935.5 .
Jangan digunakan untuk sejarah Helenistik; kelaskan di 938 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933.04',
            'Sejarah Palestina Kuno Periode Hasmonean dan Maccabean, Tahun 168 - 63 SM',
            NULL,
            '933.04 Sejarah Palestina Kuno Periode Hasmonean dan Maccabean, Tahun 168 - 63 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"933.04 Sejarah Palestina Kuno Periode Hasmonean dan Maccabean, Tahun 168 - 63 SM"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '933.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '933.05',
            'Sejarah Palestina Kuno Periode Protektorat Romawi dan Kehancuran Yerusalem',
            NULL,
            '933.05 Sejarah Palestina Kuno Periode Protektorat Romawi dan Kehancuran Yerusalem',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '933' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Romawi; kelaskan di 937 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"933.05 Sejarah Palestina Kuno Periode Protektorat Romawi dan Kehancuran Yerusalem"}]'::jsonb,
            6,
            'Jangan digunakan untuk sejarah Romawi; kelaskan di 937 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.01',
            'Sejarah India Kuno Periode Sebelum Kebudayaan Arya, Tahun 1500 SM',
            NULL,
            '934.01 Sejarah India Kuno Periode Sebelum Kebudayaan Arya, Tahun 1500 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"934.01 Sejarah India Kuno Periode Sebelum Kebudayaan Arya, Tahun 1500 SM"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.02',
            'Sejarah India Kuno Periode Indo-Arya, Tahun 1500 - 600 SM',
            NULL,
            '934.02 Sejarah India Kuno Periode Indo-Arya, Tahun 1500 - 600 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah India kuno periode Vedic masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"934.02 Sejarah India Kuno Periode Indo-Arya, Tahun 1500 - 600 SM"}]'::jsonb,
            6,
            'Sejarah India kuno periode Vedic masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.03',
            'Sejarah India Kuno Periode Tahun 600 - 322 SM',
            NULL,
            '934.03 Sejarah India Kuno Periode Tahun 600 - 322 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"934.03 Sejarah India Kuno Periode Tahun 600 - 322 SM"}]'::jsonb,
            6,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.04',
            'Sejarah India Kuno Periode Dinasti Maurya, Tahun 322 - 185 SM',
            NULL,
            '934.04 Sejarah India Kuno Periode Dinasti Maurya, Tahun 322 - 185 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah India kuno periode Kerajaan Asoka masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":6,"raw_title":"934.04 Sejarah India Kuno Periode Dinasti Maurya, Tahun 322 - 185 SM"}]'::jsonb,
            6,
            'Sejarah India kuno periode Kerajaan Asoka masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.05',
            'Sejarah India Kuno Periode Tahun 185 SM - 318 M',
            NULL,
            '934.05 Sejarah India Kuno Periode Tahun 185 SM - 318 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.05 Sejarah India Kuno Periode Tahun 185 SM - 318 M"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.06',
            'Sejarah India Kuno Periode Dinasti Gupta, Tahun 318 - 500 M',
            NULL,
            '934.06 Sejarah India Kuno Periode Dinasti Gupta, Tahun 318 - 500 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.06 Sejarah India Kuno Periode Dinasti Gupta, Tahun 318 - 500 M"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.07',
            'Sejarah India Kuno Periode Tahun 500 - 647 M',
            NULL,
            '934.07 Sejarah India Kuno Periode Tahun 500 - 647 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah India kuno periode Kerajaan Harsha masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.07 Sejarah India Kuno Periode Tahun 500 - 647 M"}]'::jsonb,
            7,
            'Sejarah India kuno periode Kerajaan Harsha masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '934.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '934.9',
            'Sejarah India Kuno sampai Tahun 647 M',
            NULL,
            '934.9 Sejarah India Kuno sampai Tahun 647 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '934' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"934.9 Sejarah India Kuno sampai Tahun 647 M"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.01',
            'Sejarah Awal Mesopotamia sampai Tahun 1900 SM',
            NULL,
            '935.01 Sejarah Awal Mesopotamia sampai Tahun 1900 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935.01 Sejarah Awal Mesopotamia sampai Tahun 1900 SM"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.02',
            'Sejarah Mesopotamia Periode Tahun 1900 - 900 SM',
            NULL,
            '935.02 Sejarah Mesopotamia Periode Tahun 1900 - 900 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935.02 Sejarah Mesopotamia Periode Tahun 1900 - 900 SM"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.2',
            'Sejarah Iraq sampai Tahun 647',
            NULL,
            '935.2 Sejarah Iraq sampai Tahun 647',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Kurdi kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.2 Sejarah Iraq sampai Tahun 647"}]'::jsonb,
            8,
            'Sejarah Kurdi kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.03',
            'Sejarah Mesopotamia Periode Kerajaan Assyiria Tahun 900 - 625 SM',
            NULL,
            '935.03 Sejarah Mesopotamia Periode Kerajaan Assyiria Tahun 900 - 625 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935.03 Sejarah Mesopotamia Periode Kerajaan Assyiria Tahun 900 - 625 SM"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.04',
            'Sejarah Mesopotamia Periode Tahun 625 539 SM, Periode Raja Nebukadnezar II, Periode Kerajaan Khaldean',
            NULL,
            '935.04 Sejarah Mesopotamia Periode Tahun 625 539 SM, Periode Raja Nebukadnezar II, Periode Kerajaan Khaldean',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935.04 Sejarah Mesopotamia Periode Tahun 625 539 SM, Periode Raja Nebukadnezar II, Periode Kerajaan Khaldean"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.05',
            'Sejarah Mesopotamia Periode Kerajaan Persia Tahun 539 - 332 SM',
            NULL,
            '935.05 Sejarah Mesopotamia Periode Kerajaan Persia Tahun 539 - 332 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":7,"raw_title":"935.05 Sejarah Mesopotamia Periode Kerajaan Persia Tahun 539 - 332 SM"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.5',
            'Sejarah Babilonia sampai Tahun 647',
            NULL,
            '935.5 Sejarah Babilonia sampai Tahun 647',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.5 Sejarah Babilonia sampai Tahun 647"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.06',
            'Sejarah Mesopotamia Periode Helenistik Tahun 332 SM - 226 M',
            NULL,
            '935.06 Sejarah Mesopotamia Periode Helenistik Tahun 332 SM - 226 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.06 Sejarah Mesopotamia Periode Helenistik Tahun 332 SM - 226 M"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '935.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '935.7',
            'Sejarah Dataran Tinggi Iran sampai Tahun 647 M',
            NULL,
            '935.7 Sejarah Dataran Tinggi Iran sampai Tahun 647 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '935' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Persia sampai tahun 647 M masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"935.7 Sejarah Dataran Tinggi Iran sampai Tahun 647 M"}]'::jsonb,
            8,
            'Sejarah Persia sampai tahun 647 M masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.01',
            'Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia sampai Tahun 1000 SM',
            NULL,
            '936.01 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia sampai Tahun 1000 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"936.01 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia sampai Tahun 1000 SM"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.1',
            'Sejarah Kepulauan Britania Kuno sampai Tahun 410 M',
            NULL,
            '936.1 Sejarah Kepulauan Britania Kuno sampai Tahun 410 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.1 Sejarah Kepulauan Britania Kuno sampai Tahun 410 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.02',
            'Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 1000 - 200 SM',
            NULL,
            '936.02 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 1000 - 200 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":8,"raw_title":"936.02 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 1000 - 200 SM"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.2',
            'Sejarah Inggris dan Wales Kuno sampai Tahun 410 M',
            NULL,
            '936.2 Sejarah Inggris dan Wales Kuno sampai Tahun 410 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Inggris dan Wales kuno atau sejarah Inggris kuno saja masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.2 Sejarah Inggris dan Wales Kuno sampai Tahun 410 M"}]'::jsonb,
            9,
            'Sejarah Inggris dan Wales kuno atau sejarah Inggris kuno saja masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.03',
            'Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 200 SM - 499 M',
            NULL,
            '936.03 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 200 SM - 499 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.03 Sejarah Awal Eropa Barat Kuno dan Sejarah Semenanjung Italia Tahun 200 SM - 499 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.3'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.3',
            'Sejarah Jerman Kuno sampai Tahun 481 M',
            NULL,
            '936.3 Sejarah Jerman Kuno sampai Tahun 481 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":9,"raw_title":"936.3 Sejarah Jerman Kuno sampai Tahun 481 M"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.4',
            'Sejarah Celtic Kuno sampai Tahun 486',
            NULL,
            '936.4 Sejarah Celtic Kuno sampai Tahun 486',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.4 Sejarah Celtic Kuno sampai Tahun 486"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.6',
            'Sejarah Semenanjung Iberia Kuno sampai Tahun 415 M',
            NULL,
            '936.6 Sejarah Semenanjung Iberia Kuno sampai Tahun 415 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.6 Sejarah Semenanjung Iberia Kuno sampai Tahun 415 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.8',
            'Sejarah Skandinavia Kuno sampai Tahun 481 M',
            NULL,
            '936.8 Sejarah Skandinavia Kuno sampai Tahun 481 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.8 Sejarah Skandinavia Kuno sampai Tahun 481 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.92'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.92',
            'Sejarah Belanda Kuno sampai Tahun 486 M',
            NULL,
            '936.92 Sejarah Belanda Kuno sampai Tahun 486 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.92 Sejarah Belanda Kuno sampai Tahun 486 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.93'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.93',
            'Sejarah Belgia Kuno sampai Tahun 486 M',
            NULL,
            '936.93 Sejarah Belgia Kuno sampai Tahun 486 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.93 Sejarah Belgia Kuno sampai Tahun 486 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '936.94'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '936.94',
            'Sejarah Swiss Kuno sampai Tahun 486 M',
            NULL,
            '936.94 Sejarah Swiss Kuno sampai Tahun 486 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '936' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":10,"raw_title":"936.94 Sejarah Swiss Kuno sampai Tahun 486 M"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.01',
            'Sejarah Awal Semenanjung Italia sampai Tahun 510 SM, Periode Kerajaan Romawi Tahun 753 - 510 SM',
            NULL,
            '937.01 Sejarah Awal Semenanjung Italia sampai Tahun 510 SM, Periode Kerajaan Romawi Tahun 753 - 510 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang sejarah Kerajaan Romawi, karya komprehensif tentang sejarah Kerajaan Roma masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Republik Romawi; kelaskan di 937.02 . Jangan digunakan untuk sejarah Kekaisaran Romawi; kelaskan"},{"type":"note","text":"di 937.06 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.01 Sejarah Awal Semenanjung Italia sampai Tahun 510 SM, Periode Kerajaan Romawi Tahun 753 - 510 SM"}]'::jsonb,
            11,
            'Karya komprehensif tentang sejarah Kerajaan Romawi, karya komprehensif tentang sejarah Kerajaan Roma masuk ke kelas ini.
Jangan digunakan untuk sejarah Republik Romawi; kelaskan di 937.02 . Jangan digunakan untuk sejarah Kekaisaran Romawi; kelaskan
di 937.06 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.02',
            'Sejarah Semenanjung Italia Periode Republik Romawi Tahun 510 - 31 SM',
            NULL,
            '937.02 Sejarah Semenanjung Italia Periode Republik Romawi Tahun 510 - 31 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang Republik Romawi, karya komprehensif tentang Republik Roma masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kerajaan Romawi; kelaskan di 937.01 . Jangan digunakan untuk sejarah Kekaisaran Romawi; kelaskan"},{"type":"note","text":"di 937.06 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.02 Sejarah Semenanjung Italia Periode Republik Romawi Tahun 510 - 31 SM"}]'::jsonb,
            11,
            'Karya komprehensif tentang Republik Romawi, karya komprehensif tentang Republik Roma masuk ke kelas ini.
Jangan digunakan untuk sejarah Kerajaan Romawi; kelaskan di 937.01 . Jangan digunakan untuk sejarah Kekaisaran Romawi; kelaskan
di 937.06 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.03',
            'Sejarah Semenanjung Italia Periode Unifikasi Tahun 510 - 264 SM',
            NULL,
            '937.03 Sejarah Semenanjung Italia Periode Unifikasi Tahun 510 - 264 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.03 Sejarah Semenanjung Italia Periode Unifikasi Tahun 510 - 264 SM"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.04',
            'Perang Punik Tahun 264 - 146 M',
            NULL,
            '937.04 Perang Punik Tahun 264 - 146 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.04 Perang Punik Tahun 264 - 146 M"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.06',
            'Sejarah Semenanjung Italia Periode Kekaisaran Romawi Tahun 510 - 31 SM',
            NULL,
            '937.06 Sejarah Semenanjung Italia Periode Kekaisaran Romawi Tahun 510 - 31 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang sejarah Kekaisaran Roma, karya komprehensif tentang sejarah Kekaisaran Romawi masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kerajaan Romawi; kelaskan di 937.01 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Republik Romawi; kelaskan di 937.02 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.06 Sejarah Semenanjung Italia Periode Kekaisaran Romawi Tahun 510 - 31 SM"}]'::jsonb,
            11,
            'Karya komprehensif tentang sejarah Kekaisaran Roma, karya komprehensif tentang sejarah Kekaisaran Romawi masuk ke kelas ini.
Jangan digunakan untuk sejarah Kerajaan Romawi; kelaskan di 937.01 .
Jangan digunakan untuk sejarah Republik Romawi; kelaskan di 937.02 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '937.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '937.9',
            'Sejarah Sardinia Kuno sampai Tahun 453 M',
            NULL,
            '937.9 Sejarah Sardinia Kuno sampai Tahun 453 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '937' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":11,"raw_title":"937.9 Sejarah Sardinia Kuno sampai Tahun 453 M"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.01',
            'Sejarah Awal Yunani Kuno sampai Tahun 775 SM',
            NULL,
            '938.01 Sejarah Awal Yunani Kuno sampai Tahun 775 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.01 Sejarah Awal Yunani Kuno sampai Tahun 775 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.02',
            'Sejarah Yunani Kuno Periode Tahun 775 - 500 SM',
            NULL,
            '938.02 Sejarah Yunani Kuno Periode Tahun 775 - 500 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.02 Sejarah Yunani Kuno Periode Tahun 775 - 500 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.03',
            'Perang Persia Tahun 500 - 479 SM',
            NULL,
            '938.03 Perang Persia Tahun 500 - 479 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.03 Perang Persia Tahun 500 - 479 SM"},{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.03 Sejarah Yunani Kuno Periode Athena Tahun 479 - 431 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.04',
            'Perang Peloponnesia Tahun 431 - 404 SM',
            NULL,
            '938.04 Perang Peloponnesia Tahun 431 - 404 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.04 Perang Peloponnesia Tahun 431 - 404 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.06',
            'Sejarah Yunani Kuno Periode Sparta dan Thebes Tahun 404 - 362 SM',
            NULL,
            '938.06 Sejarah Yunani Kuno Periode Sparta dan Thebes Tahun 404 - 362 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.06 Sejarah Yunani Kuno Periode Sparta dan Thebes Tahun 404 - 362 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.07',
            'Sejarah Yunani Kuno Periode Macedonia Tahun 362 - 323 SM',
            NULL,
            '938.07 Sejarah Yunani Kuno Periode Macedonia Tahun 362 - 323 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Kerajaan Macedonia kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.07 Sejarah Yunani Kuno Periode Macedonia Tahun 362 - 323 SM"}]'::jsonb,
            12,
            'Sejarah Kerajaan Macedonia kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.08',
            'Sejarah Yunani Kuno Periode Helenistik Tahun 323 - 146 SM',
            NULL,
            '938.08 Sejarah Yunani Kuno Periode Helenistik Tahun 323 - 146 SM',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.08 Sejarah Yunani Kuno Periode Helenistik Tahun 323 - 146 SM"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '938.09'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '938.09',
            'Sejarah Yunani Kuno Periode Romawi Tahun 146 SM - 323 M',
            NULL,
            '938.09 Sejarah Yunani Kuno Periode Romawi Tahun 146 SM - 323 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '938' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"938.09 Sejarah Yunani Kuno Periode Romawi Tahun 146 SM - 323 M"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.1',
            'Sejarah Kepulauan Aegea Kuno sampai Tahun 323 M',
            NULL,
            '939.1 Sejarah Kepulauan Aegea Kuno sampai Tahun 323 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Creta/Kreta sampai tahun 323 M masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"939.1 Sejarah Kepulauan Aegea Kuno sampai Tahun 323 M"}]'::jsonb,
            12,
            'Sejarah Creta/Kreta sampai tahun 323 M masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.2',
            'Sejarah Asia Minor Kuno sampai Tahun 640 M',
            NULL,
            '939.2 Sejarah Asia Minor Kuno sampai Tahun 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Turki kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":12,"raw_title":"939.2 Sejarah Asia Minor Kuno sampai Tahun 640 M"}]'::jsonb,
            12,
            'Sejarah Turki kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.4'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.4',
            'Sejarah Timur Tengah Kuno sampai Tahun 640 M',
            NULL,
            '939.4 Sejarah Timur Tengah Kuno sampai Tahun 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.4 Sejarah Timur Tengah Kuno sampai Tahun 640 M"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.5',
            'Sejarah Kawasan Laut Hitam dan Kaukasia Kuno sampai Tahun 640 M',
            NULL,
            '939.5 Sejarah Kawasan Laut Hitam dan Kaukasia Kuno sampai Tahun 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah kawasan Laut Hitam dan Kaukasia atau sejarah kawasan Laut Hitam saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Kaukasia kuno saja; kelaskan di 939.53 ."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.5 Sejarah Kawasan Laut Hitam dan Kaukasia Kuno sampai Tahun 640 M"}]'::jsonb,
            13,
            'Sejarah kawasan Laut Hitam dan Kaukasia atau sejarah kawasan Laut Hitam saja masuk ke kelas ini.
Jangan digunakan untuk sejarah Kaukasia kuno saja; kelaskan di 939.53 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.6',
            'Sejarah Asia Tengah Kuno sampai Tahun 640',
            NULL,
            '939.6 Sejarah Asia Tengah Kuno sampai Tahun 640',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Afghanistan kuno, sejarah Tajikistan kuno, sejarah Turkmenistan kuno, sejarah Uzbekistan kuno masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Mazandaran, Ariana, Bactria, Hyrcania, Margiana, Parthia, Sogdiana."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.6 Sejarah Asia Tengah Kuno sampai Tahun 640"}]'::jsonb,
            14,
            'Sejarah Afghanistan kuno, sejarah Tajikistan kuno, sejarah Turkmenistan kuno, sejarah Uzbekistan kuno masuk ke kelas ini.
Begitu juga sejarah Mazandaran, Ariana, Bactria, Hyrcania, Margiana, Parthia, Sogdiana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.7',
            'Sejarah Afrika Utara Kuno sampai Tahun 640',
            NULL,
            '939.7 Sejarah Afrika Utara Kuno sampai Tahun 640',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Karya komprehensif tentang sejarah Afrika kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":14,"raw_title":"939.7 Sejarah Afrika Utara Kuno sampai Tahun 640"}]'::jsonb,
            14,
            'Karya komprehensif tentang sejarah Afrika kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.8',
            'Sejarah Eropa Tenggara Kuno sampai Tahun 640 M',
            NULL,
            '939.8 Sejarah Eropa Tenggara Kuno sampai Tahun 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"},{"type":"note","text":"Sejarah Hungaria kuno, sejarah Semenanjung Balkan kuno masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":15,"raw_title":"939.8 Sejarah Eropa Tenggara Kuno sampai Tahun 640 M"}]'::jsonb,
            15,
            'Sejarah Hungaria kuno, sejarah Semenanjung Balkan kuno masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '939.37'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '939.37',
            'Sejarah Siprus Kuno sampai Tahun 640 M',
            NULL,
            '939.37 Sejarah Siprus Kuno sampai Tahun 640 M',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '939' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Dunia Kuno sampai Tahun 499"}]'::jsonb,
            '[{"file":"Kelas 930-939.pdf","page":13,"raw_title":"939.37 Sejarah Siprus Kuno sampai Tahun 640 M"}]'::jsonb,
            13,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.12'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.12',
            'Sejarah Eropa Modern Tahun 500 - 799',
            NULL,
            '940.12 Sejarah Eropa Modern Tahun 500 - 799',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang Abad Kegelapan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.12 Sejarah Eropa Modern Tahun 500 - 799"}]'::jsonb,
            1,
            'Karya komprehensif tentang Abad Kegelapan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.14'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.14',
            'Sejarah Eropa Modern Periode Feodalisme, Tahun 800 - 1099',
            NULL,
            '940.14 Sejarah Eropa Modern Periode Feodalisme, Tahun 800 - 1099',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.14 Sejarah Eropa Modern Periode Feodalisme, Tahun 800 - 1099"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.17'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.17',
            'Sejarah Eropa Modern Tahun 1100 - 1453',
            NULL,
            '940.17 Sejarah Eropa Modern Tahun 1100 - 1453',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.17 Sejarah Eropa Modern Tahun 1100 - 1453"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.18'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.18',
            'Sejarah Eropa Modern Periode Perang Salib',
            NULL,
            '940.18 Sejarah Eropa Modern Periode Perang Salib',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.18 Sejarah Eropa Modern Periode Perang Salib"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.19'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.19',
            'Sejarah Eropa Modern Tahun 1300 - 1453',
            NULL,
            '940.19 Sejarah Eropa Modern Tahun 1300 - 1453',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.1' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa modern pada akhir Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.19 Sejarah Eropa Modern Tahun 1300 - 1453"}]'::jsonb,
            2,
            'Sejarah Eropa modern pada akhir Abad Pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.32'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.32',
            'Sejarah Diplomasi pada Perang Dunia I',
            NULL,
            '940.32 Sejarah Diplomasi pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.3' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Blok Sekutu, Blok Sentral, dan negara-negara netral pada Perang Dunia I masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.32 Sejarah Diplomasi pada Perang Dunia I"}]'::jsonb,
            3,
            'Blok Sekutu, Blok Sentral, dan negara-negara netral pada Perang Dunia I masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.41'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.41',
            'Operasi dan Unit pada Perang Dunia I',
            NULL,
            '940.41 Operasi dan Unit pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Operasi militer pada Perang Dunia I masuk ke kelas ini."},{"type":"note","text":"Begitu juga operasi darat pada Perang Dunia I."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.41 Operasi dan Unit pada Perang Dunia I"}]'::jsonb,
            3,
            'Operasi militer pada Perang Dunia I masuk ke kelas ini.
Begitu juga operasi darat pada Perang Dunia I.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.42'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.42',
            'Perang Darat Tahun 1914 - 1916',
            NULL,
            '940.42 Perang Darat Tahun 1914 - 1916',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Dan pertempuran darat tahun 1914 - 1916 pada Perang Dunia I masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.42 Perang Darat Tahun 1914 - 1916"}]'::jsonb,
            4,
            'Dan pertempuran darat tahun 1914 - 1916 pada Perang Dunia I masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.43'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.43',
            'Perang Darat Tahun 1918 - 1918',
            NULL,
            '940.43 Perang Darat Tahun 1918 - 1918',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Dan pertempuran darat tahun 1917 - 1918 pada Perang Dunia I masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.43 Perang Darat Tahun 1918 - 1918"}]'::jsonb,
            4,
            'Dan pertempuran darat tahun 1917 - 1918 pada Perang Dunia I masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.44'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.44',
            'Operasi Udara pada Perang Dunia I',
            NULL,
            '940.44 Operasi Udara pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Pertempuran udara dan pertahanan anti serangan udara pada Perang Dunia I masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk operasi laut saja; kelaskan di 940.45 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.44 Operasi Udara pada Perang Dunia I"}]'::jsonb,
            4,
            'Pertempuran udara dan pertahanan anti serangan udara pada Perang Dunia I masuk ke kelas ini.
Jangan digunakan untuk operasi laut saja; kelaskan di 940.45 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.45'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.45',
            'Operasi Laut pada Perang Dunia I',
            NULL,
            '940.45 Operasi Laut pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Pertempuran laut pada Perang Dunia I masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.45 Operasi Laut pada Perang Dunia I"}]'::jsonb,
            4,
            'Pertempuran laut pada Perang Dunia I masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.53'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.53',
            'Perang Dunia II Tahun 1939 - 1945',
            NULL,
            '940.53 Perang Dunia II Tahun 1939 - 1945',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang sejarah Perang Dunia II masuk ke kelas ini."},{"type":"note","text":"Begitu juga konflik Sino-Jepang tahun 1937 - 1945."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.53 Perang Dunia II Tahun 1939 - 1945"}]'::jsonb,
            4,
            'Karya komprehensif tentang sejarah Perang Dunia II masuk ke kelas ini.
Begitu juga konflik Sino-Jepang tahun 1937 - 1945.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.54'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.54',
            'Sejarah Militer pada Perang Dunia II',
            NULL,
            '940.54 Sejarah Militer pada Perang Dunia II',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":5,"raw_title":"940.54 Sejarah Militer pada Perang Dunia II"}]'::jsonb,
            5,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.55'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.55',
            'Sejarah Eropa Tahun 1945 - 1999',
            NULL,
            '940.55 Sejarah Eropa Tahun 1945 - 1999',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Eropa periode Perang Dingin masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.55 Sejarah Eropa Tahun 1945 - 1999"}]'::jsonb,
            7,
            'Sejarah Eropa periode Perang Dingin masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.56'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.56',
            'Sejarah Eropa mulai Tahun 2000',
            NULL,
            '940.56 Sejarah Eropa mulai Tahun 2000',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.5' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"940.56 Sejarah Eropa mulai Tahun 2000"}]'::jsonb,
            7,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.072'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.072',
            'Riset Penelitian Sejarah Eropa Modern',
            NULL,
            '940.072 Riset Penelitian Sejarah Eropa Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.07' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":1,"raw_title":"940.072 Riset Penelitian Sejarah Eropa Modern"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.284'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.284',
            'Revolusi 1848',
            NULL,
            '940.284 Revolusi 1848',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.28' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.284 Revolusi 1848"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.401'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.401',
            'Strategi pada Perang Dunia I',
            NULL,
            '940.401 Strategi pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.401 Strategi pada Perang Dunia I"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.402'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.402',
            'Mobilisasi pada Perang Dunia I',
            NULL,
            '940.402 Mobilisasi pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":3,"raw_title":"940.402 Mobilisasi pada Perang Dunia I"}]'::jsonb,
            3,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.472'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.472',
            'Tawanan pada Perang Dunia I',
            NULL,
            '940.472 Tawanan pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.472 Tawanan pada Perang Dunia I"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.475'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.475',
            'Layanan Medis dan Layanan Sosial pada Perang Dunia I',
            NULL,
            '940.475 Layanan Medis dan Layanan Sosial pada Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.475 Layanan Medis dan Layanan Sosial pada Perang Dunia I"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.488'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.488',
            'Propaganda Perang Dunia I',
            NULL,
            '940.488 Propaganda Perang Dunia I',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.4' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":4,"raw_title":"940.488 Propaganda Perang Dunia I"}]'::jsonb,
            4,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.2532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.2532',
            'Perang Suksesi Austria, Tahun 1740 - 1748',
            NULL,
            '940.2532 Perang Suksesi Austria, Tahun 1740 - 1748',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Austria; kelaskan di 943.6 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.2532 Perang Suksesi Austria, Tahun 1740 - 1748"}]'::jsonb,
            2,
            'Jangan digunakan untuk sejarah Austria; kelaskan di 943.6 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '940.2534'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '940.2534',
            'Perang Tujuh Tahun, Tahun 1756 - 1763',
            NULL,
            '940.2534 Perang Tujuh Tahun, Tahun 1756 - 1763',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '940.253' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":2,"raw_title":"940.2534 Perang Tujuh Tahun, Tahun 1756 - 1763"}]'::jsonb,
            2,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.1',
            'Skotlandia, Sejarah Skotlandia',
            NULL,
            '941.1 Skotlandia, Sejarah Skotlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Skotlandia modern mulai tahun 1057 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":7,"raw_title":"941.1 Skotlandia, Sejarah Skotlandia"}]'::jsonb,
            7,
            'Sejarah Skotlandia modern mulai tahun 1057 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.5'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.5',
            'Irlandia, Sejarah Irlandia',
            NULL,
            '941.5 Irlandia, Sejarah Irlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.5 Irlandia, Sejarah Irlandia"}]'::jsonb,
            8,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.6',
            'Irlandia Utara, Sejarah Irlandia Utara',
            NULL,
            '941.6 Irlandia Utara, Sejarah Irlandia Utara',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Irlandia Utara modern mulai tahun 1800, Pemerintahan Irlandia tahun 1920 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Irlandia Utara periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.6 Irlandia Utara, Sejarah Irlandia Utara"}]'::jsonb,
            8,
            'Sejarah Irlandia Utara modern mulai tahun 1800, Pemerintahan Irlandia tahun 1920 masuk ke kelas ini.
Begitu juga sejarah Irlandia Utara periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.7',
            'Republik Irlandia, Sejarah Republik Irlandia',
            NULL,
            '941.7 Republik Irlandia, Sejarah Republik Irlandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Republik Irlandia modern mulai tahun 1800, periode Irlandia Merdeka tahun 1922 - 1937, periode Eire tahun 1937 - 1949"},{"type":"note","text":"masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Republik Irlandia periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.7 Republik Irlandia, Sejarah Republik Irlandia"}]'::jsonb,
            8,
            'Sejarah Republik Irlandia modern mulai tahun 1800, periode Irlandia Merdeka tahun 1922 - 1937, periode Eire tahun 1937 - 1949
masuk ke kelas ini.
Begitu juga sejarah Republik Irlandia periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.8',
            'Leinster, Sejarah Leinster',
            NULL,
            '941.8 Leinster, Sejarah Leinster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Leinster modern mulai tahun 1800 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Leinster periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":8,"raw_title":"941.8 Leinster, Sejarah Leinster"}]'::jsonb,
            8,
            'Sejarah Leinster modern mulai tahun 1800 masuk ke kelas ini.
Begitu juga sejarah Leinster periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '941.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '941.9',
            'Munster, Sejarah Munster',
            NULL,
            '941.9 Munster, Sejarah Munster',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '941' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Munster modern mulai tahun 1800 masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Munster periode sekarang."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"941.9 Munster, Sejarah Munster"}]'::jsonb,
            9,
            'Sejarah Munster modern mulai tahun 1800 masuk ke kelas ini.
Begitu juga sejarah Munster periode sekarang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.01',
            'Sejarah Inggris dan Wales sampai Tahun 1066',
            NULL,
            '942.01 Sejarah Inggris dan Wales sampai Tahun 1066',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.01 Sejarah Inggris dan Wales sampai Tahun 1066"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.02',
            'Sejarah Inggris dan Wales Periode Norman Tahun 1066 - 1154',
            NULL,
            '942.02 Sejarah Inggris dan Wales Periode Norman Tahun 1066 - 1154',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.02 Sejarah Inggris dan Wales Periode Norman Tahun 1066 - 1154"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.03',
            'Sejarah Inggris dan Wales Periode Plantagenet Tahun 1154 - 1399',
            NULL,
            '942.03 Sejarah Inggris dan Wales Periode Plantagenet Tahun 1154 - 1399',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Inggris dan Wales pada Abad Pertengahan masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.03 Sejarah Inggris dan Wales Periode Plantagenet Tahun 1154 - 1399"}]'::jsonb,
            9,
            'Sejarah Inggris dan Wales pada Abad Pertengahan masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.04',
            'Sejarah Inggris dan Wales Periode Lancaster dan York Tahun 1399 - 1485',
            NULL,
            '942.04 Sejarah Inggris dan Wales Periode Lancaster dan York Tahun 1399 - 1485',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Perang Mawar tahun 1455 - 1485 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.04 Sejarah Inggris dan Wales Periode Lancaster dan York Tahun 1399 - 1485"}]'::jsonb,
            9,
            'Perang Mawar tahun 1455 - 1485 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.05',
            'Sejarah Inggris dan Wales Periode Tudor Tahun 1485 - 1603',
            NULL,
            '942.05 Sejarah Inggris dan Wales Periode Tudor Tahun 1485 - 1603',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":9,"raw_title":"942.05 Sejarah Inggris dan Wales Periode Tudor Tahun 1485 - 1603"}]'::jsonb,
            9,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.06',
            'Sejarah Inggris dan Wales Periode Stuart dan Periode Persemakmuran Tahun 1603 - 1714',
            NULL,
            '942.06 Sejarah Inggris dan Wales Periode Stuart dan Periode Persemakmuran Tahun 1603 - 1714',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"942.06 Sejarah Inggris dan Wales Periode Stuart dan Periode Persemakmuran Tahun 1603 - 1714"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.07',
            'Sejarah Inggris dan Wales Periode Hanover Tahun 1714 - 1837',
            NULL,
            '942.07 Sejarah Inggris dan Wales Periode Hanover Tahun 1714 - 1837',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"942.07 Sejarah Inggris dan Wales Periode Hanover Tahun 1714 - 1837"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '942.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '942.08',
            'Sejarah Sejarah Inggris dan Wales Periode Victoria dan Windsor mulai Tahun 1837',
            NULL,
            '942.08 Sejarah Sejarah Inggris dan Wales Periode Victoria dan Windsor mulai Tahun 1837',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '942' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"942.08 Sejarah Sejarah Inggris dan Wales Periode Victoria dan Windsor mulai Tahun 1837"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.01',
            'Sejarah Jerman sampai Tahun 843',
            NULL,
            '943.01 Sejarah Jerman sampai Tahun 843',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943.01 Sejarah Jerman sampai Tahun 843"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.1'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.1',
            'Jerman Timur, Sejarah Jerman Timur',
            NULL,
            '943.1 Jerman Timur, Sejarah Jerman Timur',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":12,"raw_title":"943.1 Jerman Timur, Sejarah Jerman Timur"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.02',
            'Sejarah Jerman Periode Kekaisaran Romawi Suci Tahun 843 - 1519',
            NULL,
            '943.02 Sejarah Jerman Periode Kekaisaran Romawi Suci Tahun 843 - 1519',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman pada Abad Pertengahan masuk ke kelas ini."},{"type":"note","text":"Begitu juga sejarah Jerman setelah Traktat Verdun tahun 843."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943.02 Sejarah Jerman Periode Kekaisaran Romawi Suci Tahun 843 - 1519"}]'::jsonb,
            10,
            'Sejarah Jerman pada Abad Pertengahan masuk ke kelas ini.
Begitu juga sejarah Jerman setelah Traktat Verdun tahun 843.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.2'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.2',
            'Saxony dan Thuringia, Sejarah Saxony dan Thuringia',
            NULL,
            '943.2 Saxony dan Thuringia, Sejarah Saxony dan Thuringia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":12,"raw_title":"943.2 Saxony dan Thuringia, Sejarah Saxony dan Thuringia"}]'::jsonb,
            12,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.03',
            'Sejarah Jerman Periode Reformasi dan Kontra-Reformasi Tahun 1519 - 1618',
            NULL,
            '943.03 Sejarah Jerman Periode Reformasi dan Kontra-Reformasi Tahun 1519 - 1618',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":10,"raw_title":"943.03 Sejarah Jerman Periode Reformasi dan Kontra-Reformasi Tahun 1519 - 1618"}]'::jsonb,
            10,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.04',
            'Sejarah Jerman Periode Tahun 1618 - 1705',
            NULL,
            '943.04 Sejarah Jerman Periode Tahun 1618 - 1705',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.04 Sejarah Jerman Periode Tahun 1618 - 1705"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.05',
            'Sejarah Jerman Periode Tahun 1705 - 1790',
            NULL,
            '943.05 Sejarah Jerman Periode Tahun 1705 - 1790',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.05 Sejarah Jerman Periode Tahun 1705 - 1790"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.06',
            'Konfederasi Rhine Tahun 1790 - 1815',
            NULL,
            '943.06 Konfederasi Rhine Tahun 1790 - 1815',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.06 Konfederasi Rhine Tahun 1790 - 1815"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.6'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.6',
            'Austria dan Liechtenstein, Sejarah Austria Modern dan Liechtenstein Modern',
            NULL,
            '943.6 Austria dan Liechtenstein, Sejarah Austria Modern dan Liechtenstein Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Austria dan Liechtenstein atau Austria saja masuk ke kelas ini."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Leichtenstein saja; kelaskan di 943.648 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":13,"raw_title":"943.6 Austria dan Liechtenstein, Sejarah Austria Modern dan Liechtenstein Modern"}]'::jsonb,
            13,
            'Austria dan Liechtenstein atau Austria saja masuk ke kelas ini.
Jangan digunakan untuk sejarah Leichtenstein saja; kelaskan di 943.648 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.07'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.07',
            'Konfederasi Jerman Tahun 1815 - 1866',
            NULL,
            '943.07 Konfederasi Jerman Tahun 1815 - 1866',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Jerman abad 19 masuk ke kelas ini."},{"type":"note","text":"Begitu juga karya komprehensif tentang Prussia."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.07 Konfederasi Jerman Tahun 1815 - 1866"}]'::jsonb,
            11,
            'Sejarah Jerman abad 19 masuk ke kelas ini.
Begitu juga karya komprehensif tentang Prussia.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.7'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.7',
            'Republik Ceko dan Slovakia, Sejarah Republik Ceko dan Slovakia',
            NULL,
            '943.7 Republik Ceko dan Slovakia, Sejarah Republik Ceko dan Slovakia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Republik Ceko saja; kelaskan di 943.71 ."},{"type":"exclusion_note","text":"Jangan digunakan untuk sejarah Slovakia saja; kelaskan di 943.73 ."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":13,"raw_title":"943.7 Republik Ceko dan Slovakia, Sejarah Republik Ceko dan Slovakia"}]'::jsonb,
            13,
            'Jangan digunakan untuk sejarah Republik Ceko saja; kelaskan di 943.71 .
Jangan digunakan untuk sejarah Slovakia saja; kelaskan di 943.73 .'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.08'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.08',
            'Sejarah Jerman mulai Tahun 1866',
            NULL,
            '943.08 Sejarah Jerman mulai Tahun 1866',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":11,"raw_title":"943.08 Sejarah Jerman mulai Tahun 1866"}]'::jsonb,
            11,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.8'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.8',
            'Polandia, Sejarah Polandia',
            NULL,
            '943.8 Polandia, Sejarah Polandia',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":14,"raw_title":"943.8 Polandia, Sejarah Polandia"}]'::jsonb,
            14,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '943.9'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '943.9',
            'Hungaria, Sejarah Hungaria Modern',
            NULL,
            '943.9 Hungaria, Sejarah Hungaria Modern',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '943' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":15,"raw_title":"943.9 Hungaria, Sejarah Hungaria Modern"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.01'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.01',
            'Sejarah Prancis sampai Tahun 987',
            NULL,
            '944.01 Sejarah Prancis sampai Tahun 987',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":15,"raw_title":"944.01 Sejarah Prancis sampai Tahun 987"}]'::jsonb,
            15,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.02'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.02',
            'Sejarah Prancis pada Abad Pertengahan Tahun 987 - 1589',
            NULL,
            '944.02 Sejarah Prancis pada Abad Pertengahan Tahun 987 - 1589',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":16,"raw_title":"944.02 Sejarah Prancis pada Abad Pertengahan Tahun 987 - 1589"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.03'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.03',
            'Sejarah Prancis Periode Pemerintahan Bourbon Tahun 1589 - 1789',
            NULL,
            '944.03 Sejarah Prancis Periode Pemerintahan Bourbon Tahun 1589 - 1789',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":16,"raw_title":"944.03 Sejarah Prancis Periode Pemerintahan Bourbon Tahun 1589 - 1789"}]'::jsonb,
            16,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.04'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.04',
            'Revolusi Prancis, Sejarah Prancis Periode Revolusi Tahun 1789 - 1804',
            NULL,
            '944.04 Revolusi Prancis, Sejarah Prancis Periode Revolusi Tahun 1789 - 1804',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Karya komprehensif tentang Revolusi Prancis masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":16,"raw_title":"944.04 Revolusi Prancis, Sejarah Prancis Periode Revolusi Tahun 1789 - 1804"}]'::jsonb,
            16,
            'Karya komprehensif tentang Revolusi Prancis masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.05'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.05',
            'Periode Kekaisaran Prancis Pertama Tahun 1804 - 1815',
            NULL,
            '944.05 Periode Kekaisaran Prancis Pertama Tahun 1804 - 1815',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Prancis periode pemerintahan Kaisar Napoleon I tahun 1804 - 1814 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":16,"raw_title":"944.05 Periode Kekaisaran Prancis Pertama Tahun 1804 - 1815"}]'::jsonb,
            16,
            'Sejarah Prancis periode pemerintahan Kaisar Napoleon I tahun 1804 - 1814 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '944.06'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '944.06',
            'Sejarah Prancis Periode Restorasi Tahun 1815 - 1848',
            NULL,
            '944.06 Sejarah Prancis Periode Restorasi Tahun 1815 - 1848',
            4,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '944' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Sejarah Eropa"},{"type":"note","text":"Sejarah Prancis abad 19 masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 940-949.pdf","page":16,"raw_title":"944.06 Sejarah Prancis Periode Restorasi Tahun 1815 - 1848"}]'::jsonb,
            16,
            'Sejarah Prancis abad 19 masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 4–4 [927.2 … 944.06] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
