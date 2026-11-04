-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [912.5984782 … 915.986] (Bagian 10 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984782'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984782',
            'Peta Jeneponto, Atlas Jeneponto',
            NULL,
            '912.5984782 Peta Jeneponto, Atlas Jeneponto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,"},{"type":"note","text":"Tarowang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984782 Peta Jeneponto, Atlas Jeneponto"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Bangkala, Tamalatea, Binamu, Batang, Kelara, Bangkala Barat, Bontoramba, Turatea, Arungkeke, Rumbia,
Tarowang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984783'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984783',
            'Peta Bantaeng, Atlas Bantaeng',
            NULL,
            '912.5984783 Peta Bantaeng, Atlas Bantaeng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598478' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":71,"raw_title":"912.5984783 Peta Bantaeng, Atlas Bantaeng"}]'::jsonb,
            71,
            'Begitu juga peta/atlas Bantaeng, Eremerasa, Tompo Bulu, Pajukukang, Uluere, Gantarang Keke, Sinoa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984791'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984791',
            'Peta Sinjai, Atlas Sinjai',
            NULL,
            '912.5984791 Peta Sinjai, Atlas Sinjai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe,"},{"type":"note","text":"Pulau Sembilan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.5984791 Peta Sinjai, Atlas Sinjai"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Sinjai Barat, Sinjai Selatan, Sinjai Timur, Sinjai Tengah, Sinjai Utara, Bulupoddo, Sinjai Borong, Tellu Limpoe,
Pulau Sembilan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984792'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984792',
            'Peta Bulukumba, Atlas Bulukumba',
            NULL,
            '912.5984792 Peta Bulukumba, Atlas Bulukumba',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.5984792 Peta Bulukumba, Atlas Bulukumba"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Gantorang, Ujung Bulu, Bonto Bahari, Bonto Tiro, Herlang, Kajang, Bulukumpa, Kindang, Ujungloe, Rilauale.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984793'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984793',
            'Peta Kepulauan Selayar, Atlas Kepulauan Selayar',
            NULL,
            '912.5984793 Peta Kepulauan Selayar, Atlas Kepulauan Selayar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598479' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,"},{"type":"note","text":"Pasilambena, Pasimasunggu Timur, Buki."},{"type":"note","text":"Peta Sulawesi Tenggara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.5984793 Peta Kepulauan Selayar, Atlas Kepulauan Selayar"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Benteng, Bontoharu, Bontomatene, Bontomanai, Bontosikuyu, Pasimasunggu, Pasimarannu, Taka Bonerate,
Pasilambena, Pasimasunggu Timur, Buki.
Peta Sulawesi Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984811',
            'Peta Kolaka Utara, Atlas Kolaka Utara',
            NULL,
            '912.5984811 Peta Kolaka Utara, Atlas Kolaka Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue"},{"type":"note","text":"Utara, Porehu, Tolala, Tiwu, Katoi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.5984811 Peta Kolaka Utara, Atlas Kolaka Utara"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Lasusua, Pakue, Batu Putih, Rante Angin, Kodeoha, Ngapa, Wawo, Lambai, Watunohu, Pakue Tengah, Pakue
Utara, Porehu, Tolala, Tiwu, Katoi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984812',
            'Peta Konawe Utara, Atlas Konawe Utara',
            NULL,
            '912.5984812 Peta Konawe Utara, Atlas Konawe Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598481' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":72,"raw_title":"912.5984812 Peta Konawe Utara, Atlas Konawe Utara"}]'::jsonb,
            72,
            'Begitu juga peta/atlas Asera, Wiwirano, Langgikima, Molawe, Lasolo, Lembo, Sawa, Oheo, Andowia, Motui.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984821',
            'Peta Kolaka, Atlas Kolaka',
            NULL,
            '912.5984821 Peta Kolaka, Atlas Kolaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984821 Peta Kolaka, Atlas Kolaka"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Wundulako, Kolaka, Pomalaa, Watubangga, Wolo, Baula, Latambaga, Tanggetada, Samaturu, Toari, Polinggona.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984822',
            'Peta Kolaka Timur, Atlas Kolaka Timur',
            NULL,
            '912.5984822 Peta Kolaka Timur, Atlas Kolaka Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984822 Peta Kolaka Timur, Atlas Kolaka Timur"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Tirawuta, Loea, Ladongi, Poli Polia, Lambandia, Lalolae, Mowewe, Uluiwoi, Tinondo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984823',
            'Peta Konawe, Atlas Konawe',
            NULL,
            '912.5984823 Peta Konawe, Atlas Konawe',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598482' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,"},{"type":"note","text":"Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984823 Peta Konawe, Atlas Konawe"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Lambuya, Unaaha, Wawotobi, Pondidaha, Sampara, Abuki, Soropia, Tongauna, Latoma, Puriala, Uepai,
Wonggeduku, Besulutu, Bondoala, Routa, Anggaberi, Meluhu, Amonggedo, Asinua, Konawe, Kapoiala, Lalonggasumeeto, Onembute.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984831',
            'Peta Kendari, Atlas Kendari',
            NULL,
            '912.5984831 Peta Kendari, Atlas Kendari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984831 Peta Kendari, Atlas Kendari"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Mandonga, Kendari, Baruga, Poasia, Kendari Barat, Abeli, Wua-Wua, Kadia, Puuwatu, Kambu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984832',
            'Peta Konawe Selatan, Atlas Konawe Selatan',
            NULL,
            '912.5984832 Peta Konawe Selatan, Atlas Konawe Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti,"},{"type":"note","text":"Lalembuu, Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984832 Peta Konawe Selatan, Atlas Konawe Selatan"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Tinanggea, Angata, Andoolo, Palangga, Landono, Lainea, Konda, Ranomeeto, Kolono, Moramo, Laonti,
Lalembuu, Benua, Palangga Selatan, Mowila, Moramo Utara, Buke, Wolasi, Laeya, Baito, Basala, Ranomeeta Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984833',
            'Peta Bombana, Atlas Bombana',
            NULL,
            '912.5984833 Peta Bombana, Atlas Bombana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu"},{"type":"note","text":"Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep."},{"type":"note","text":"Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984833 Peta Bombana, Atlas Bombana"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Poleang, Poleang Timur, Rarowatu, Rumbia, Kabaena, Kabaena Timur, Poleang Barat, Mata Oleo, Rarowatu
Utara, Poleang Utara, Poleang Selatan, Poleang Tenggara, Kabaena Selatan, Kabaena Barat, Kabaena Utara, Kabaena Tengah, Kep.
Masaloka Raya, Rumbia Tengah, Poleang Tengah, Tontonunu, Lantari Jaya, Mata Usu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984834',
            'Peta Konawe Kepulauan, Atlas Konawe Kepulauan',
            NULL,
            '912.5984834 Peta Konawe Kepulauan, Atlas Konawe Kepulauan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598483' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan,"},{"type":"note","text":"Wawonii Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":73,"raw_title":"912.5984834 Peta Konawe Kepulauan, Atlas Konawe Kepulauan"}]'::jsonb,
            73,
            'Begitu juga peta/atlas Wawonii Barat, Wawonii Utara, Wawonii Timur Laut, Wawonii Timur, Wawonii Tenggara, Wawonii Selatan,
Wawonii Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984841',
            'Peta Muna, Atlas Muna',
            NULL,
            '912.5984841 Peta Muna, Atlas Muna',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,"},{"type":"note","text":"Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,"},{"type":"note","text":"Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,"},{"type":"note","text":"Tiworo Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.5984841 Peta Muna, Atlas Muna"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Maginti, Tiworo Tengah, Tiworo Kepulauan, Sewergadi, Kusambi, Napabalano, Maligano, Wakorumba Selatan,
Lasalepa, Batalaiwaru, Katobu, Duruka, Lohia, Watopute, Kontunaga, Barangka, Lawa, Kabangka, Kabawo, Parigi, Bone, Tongkuno,
Pasir Putih, Kontu Kowuna, Marobo, Tongkuno Selatan, Pasi Kolaga, Batukara, Wa Daga, Napano Kusambi, Towea, Tiworo Selatan,
Tiworo Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984842',
            'Peta Buton Utara, Atlas Buton Utara',
            NULL,
            '912.5984842 Peta Buton Utara, Atlas Buton Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598484' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.5984842 Peta Buton Utara, Atlas Buton Utara"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Kulisusu, Kambowa, Bonegunu, Kulisusu Barat, Kulisusu Utara, Wakorumba Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984851',
            'Peta Buton, Atlas Buton',
            NULL,
            '912.5984851 Peta Buton, Atlas Buton',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,"},{"type":"note","text":"Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,"},{"type":"note","text":"Siompu Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.5984851 Peta Buton, Atlas Buton"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Mawasangka, Mawasanga Timur, Lakudo, Gu, Batauga, Sampolawa, Pasarwajo, Telaga Raya, Kadatua, Siompu,
Batu Atas, Kapontori, Lasalimu, Lasalimu Selatan, Mawasangka Tengah, Sangia Wambulu, Siotapina, Wolowa, Wabula, Lapandewa,
Siompu Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984852',
            'Peta Bau Bau, Atlas Bau Bau',
            NULL,
            '912.5984852 Peta Bau Bau, Atlas Bau Bau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.5984852 Peta Bau Bau, Atlas Bau Bau"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Betoambiri, Wolio, Sora Walio, Bungi, Kokalukuna, Murhum, Lea-Lea, Batupoaro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5984853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5984853',
            'Peta Wakatobi, Atlas Wakatobi',
            NULL,
            '912.5984853 Peta Wakatobi, Atlas Wakatobi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598485' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo"},{"type":"note","text":"Binongko."},{"type":"note","text":"Peta Kepulauan Maluku"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":74,"raw_title":"912.5984853 Peta Wakatobi, Atlas Wakatobi"}]'::jsonb,
            74,
            'Begitu juga peta/atlas Wangi-Wangi, Kaledupa, Tomia, Binongko, Wangi Wangi Selatan, Kaledupa Selatan, Tomia Timur, Togo
Binongko.
Peta Kepulauan Maluku'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985211',
            'Peta Buru, Atlas Buru',
            NULL,
            '912.5985211 Peta Buru, Atlas Buru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985211 Peta Buru, Atlas Buru"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Namlea, Air Buaya, Waeapo, Waplau, Batabual, Lolong Guba, Waelata, Fena Leisela, Teluk Kaiely, Lilialy.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985212',
            'Peta Buru Selatan, Atlas Buru Selatan',
            NULL,
            '912.5985212 Peta Buru Selatan, Atlas Buru Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598521' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985212 Peta Buru Selatan, Atlas Buru Selatan"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Namrole, Waesama, Ambalau, Kepala Madan, Leksula, Fena Fafan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985221',
            'Peta Seram Bagian Barat, Atlas Seram Bagian Barat',
            NULL,
            '912.5985221 Peta Seram Bagian Barat, Atlas Seram Bagian Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan"},{"type":"note","text":"Manipa, Taniwel Timur, Elpaputih."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985221 Peta Seram Bagian Barat, Atlas Seram Bagian Barat"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Kairatu, Seram Barat, Taniwel, Huamual Belakang, Amalatu, Inamosol, Kairatu Barat, Huamual, Kepulauan
Manipa, Taniwel Timur, Elpaputih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985222',
            'Peta Ambon, Atlas Ambon',
            NULL,
            '912.5985222 Peta Ambon, Atlas Ambon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985222 Peta Ambon, Atlas Ambon"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Nusaniwe, Sirimau, Baguala, Teluk Ambon, Leitimur Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985223'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985223',
            'Peta Maluku Tengah, Atlas Maluku Tengah',
            NULL,
            '912.5985223 Peta Maluku Tengah, Atlas Maluku Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut,"},{"type":"note","text":"Kota Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua"},{"type":"note","text":"Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":75,"raw_title":"912.5985223 Peta Maluku Tengah, Atlas Maluku Tengah"}]'::jsonb,
            75,
            'Begitu juga peta/atlas Amahai, Teon Nila Serua, Seram Utara, Banda, Tehoru, Saparua, Pulau Haruku, Salahutu, Leihitu, Nusa Laut,
Kota Masohi, Seram Utara Barat, Teluk Elpaputih, Leihitu Barat, Telutih, Seram Utara Timur Seti, Seram Utara Timur Kobi, Saparua
Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985224'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985224',
            'Peta Seram Bagian Timur, Atlas Seram Bagian Timur',
            NULL,
            '912.5985224 Peta Seram Bagian Timur, Atlas Seram Bagian Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598522' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor,"},{"type":"note","text":"Gorom Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.5985224 Peta Seram Bagian Timur, Atlas Seram Bagian Timur"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Bula, Seram Timur, Werinama, Pulau Gorong, Wakate, Tutuk Tolu, Siwalalat, Kilmury, Pulau Panjang, Teor,
Gorom Timur, Bula Barat, Kian Darat, Siriatun Wida Timur, Teluk Waru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985231',
            'Peta Maluku Barat Daya, Atlas Maluku Barat Daya',
            NULL,
            '912.5985231 Peta Maluku Barat Daya, Atlas Maluku Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,"},{"type":"note","text":"Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,"},{"type":"note","text":"Kisar Utama."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.5985231 Peta Maluku Barat Daya, Atlas Maluku Barat Daya"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Moa Lakor, Damer, Mndona Hiera, Pulau-Pulau Babar, Pulau-Pulau Babar Timur, Wetar, Pulau-pulau Terselatan,
Pulau Leti, Pulau Masela, Dawelor Dawera, Pulau Wetang, Pulau Lakor, Wetar Utara, Wetar Barat, Wetar Timur, Kepulauan Romang,
Kisar Utama.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985232',
            'Peta Maluku Tenggara Barat, Atlas Maluku Tenggara Barat',
            NULL,
            '912.5985232 Peta Maluku Tenggara Barat, Atlas Maluku Tenggara Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598523' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin,"},{"type":"note","text":"Nirunmas, Molu Maru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.5985232 Peta Maluku Tenggara Barat, Atlas Maluku Tenggara Barat"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Tanimbar Selatan, Selaru, Wer Tamrian, Wer Maktian, Tanimbar Utara, Yaru, Wuar Labobar, Kormomolin,
Nirunmas, Molu Maru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985241',
            'Peta Maluku Tenggara, Atlas Maluku Tenggara',
            NULL,
            '912.5985241 Peta Maluku Tenggara, Atlas Maluku Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat"},{"type":"note","text":"Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.5985241 Peta Maluku Tenggara, Atlas Maluku Tenggara"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Kei Kecil, Kei Besar, Kei Besar Selatan, Kei Besar Utara Timur, Kei Kecil Timur, Kei Kecil Barat, Manyeuw, Hoat
Sorbay, Kei Besar Utara Barat, Kei Besar Selatan Barat, Kei Kecil Timur Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985242',
            'Peta Tual, Atlas Tual',
            NULL,
            '912.5985242 Peta Tual, Atlas Tual',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":76,"raw_title":"912.5985242 Peta Tual, Atlas Tual"}]'::jsonb,
            76,
            'Begitu juga peta/atlas Pulau Dullah Utara, Pulau Dullah Selatan, Tayando Tam, Pulau-Pulau Kur, Kur Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985243',
            'Peta Kepulauan Aru, Atlas Kepulauan Aru',
            NULL,
            '912.5985243 Peta Kepulauan Aru, Atlas Kepulauan Aru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598524' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru"},{"type":"note","text":"Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara."},{"type":"note","text":"Peta Maluku Utara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.5985243 Peta Kepulauan Aru, Atlas Kepulauan Aru"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Pulau-Pulau Aru, Aru Selatan, Aru Tengah, Aru Utara, Aru Utara Timur Batuley, Sir-Sir, Aru Tengah Timur, Aru
Tengah Selatan, Aru Selatan Timur, Aru Selatan Utara.
Peta Maluku Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985411',
            'Peta Kepulauan Sula, Atlas Kepulauan Sula',
            NULL,
            '912.5985411 Peta Kepulauan Sula, Atlas Kepulauan Sula',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan,"},{"type":"note","text":"Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.5985411 Peta Kepulauan Sula, Atlas Kepulauan Sula"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Mangoli Timur, Sanana, Sulabesi Barat, Mangoli Barat, Sulabesi Tengah, Sulabesi Timur, Sulabesi Selatan,
Mangoli Utara Timur, Mangoli Tengah, Mangoli Selatan, Mangoli Utara, Taliabu Timur, Taliabu Selatan, Sanana Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985412',
            'Peta Pulau Taliabu, Atlas Pulau Taliabu',
            NULL,
            '912.5985412 Peta Pulau Taliabu, Atlas Pulau Taliabu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598541' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.5985412 Peta Pulau Taliabu, Atlas Pulau Taliabu"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Taliabu Barat, Taliabu Barat Laut, Lede, Taliabu Utara, Taliabu Timur Selatan, Taliabu, Tabona.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985421',
            'Peta Halmahera Selatan, Atlas Halmahera Selatan',
            NULL,
            '912.5985421 Peta Halmahera Selatan, Atlas Halmahera Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian"},{"type":"note","text":"Barat, Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan"},{"type":"note","text":"Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,"},{"type":"note","text":"Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.5985421 Peta Halmahera Selatan, Atlas Halmahera Selatan"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Pulau Makian, Kayoa, Gane Timur, Gane Barat, Obi Selatan, Obi, Bacan Timur, Bacan, Bacan Barat, Makian
Barat, Kayoa Barat, Kayoa Selatan, Kayoa Utara, Bacan Barat Utara, Kasiruta Barat, Kasiruta Timur, Bacan Selatan, Kepulauan
Botanglomang, Mandioli Selatan, Mandioli Utara, Bacan Timur Selatan, Bacan Timur Tengah, Gane Barat Selatan, Gane Barat Utara,
Kepulauan Jorongga, Gane Timur Selatan, Gane Timur Tengah, Obi Barat, Obi Timur, Obi Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985422',
            'Peta Tidore, Atlas Tidore',
            NULL,
            '912.5985422 Peta Tidore, Atlas Tidore',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":77,"raw_title":"912.5985422 Peta Tidore, Atlas Tidore"}]'::jsonb,
            77,
            'Begitu juga peta/atlas Tidore, Oba Utara, Oba, Tidore Selatan, Tidore Utara, Oba Tengah, Oba Selatan, Tidore Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985423',
            'Peta Ternate, Atlas Ternate',
            NULL,
            '912.5985423 Peta Ternate, Atlas Ternate',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598542' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,"},{"type":"note","text":"Pulau Hiri."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985423 Peta Ternate, Atlas Ternate"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Pulau Ternate, Kota Ternate Selatan, Kota Ternate Utara, Pulau Moti, Pulau Batang Dua, Kota Ternate Tengah,
Pulau Hiri.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985431',
            'Peta Halmahera Timur, Atlas Halmahera Timur',
            NULL,
            '912.5985431 Peta Halmahera Timur, Atlas Halmahera Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba"},{"type":"note","text":"Utara, Kota Maba."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985431 Peta Halmahera Timur, Atlas Halmahera Timur"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Wasile, Maba, Maba Selatan, Wasile Selatan, Wasile Tengah, Wasile Utara, Wasile Timur, Maba Tengah, Maba
Utara, Kota Maba.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985432',
            'Peta Halmahera Tengah, Atlas Halmahera Tengah',
            NULL,
            '912.5985432 Peta Halmahera Tengah, Atlas Halmahera Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598543' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985432 Peta Halmahera Tengah, Atlas Halmahera Tengah"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Weda, Patani, Pulau Gebe, Weda Utara, Weda Selatan, Patani Utara, Weda Tengah, Patani Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985441',
            'Peta Halmahera Barat, Atlas Halmahera Barat',
            NULL,
            '912.5985441 Peta Halmahera Barat, Atlas Halmahera Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985441 Peta Halmahera Barat, Atlas Halmahera Barat"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Jailolo, Loloda, Ibu, Sahu, Jailolo Selatan, Jailolo Timur, Ibu Utara, Ibu Selatan, Sahu Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985442',
            'Peta Halmahera Utara, Atlas Halmahera Utara',
            NULL,
            '912.5985442 Peta Halmahera Utara, Atlas Halmahera Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo"},{"type":"note","text":"Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985442 Peta Halmahera Utara, Atlas Halmahera Utara"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Galela, Tobelo, Tobelo Selatan, Kao, Malifut, Loloda Utara, Tobelo Utara, Tobelo Tengah, Tobelo Timur, Tobelo
Barat, Galela Barat, Galela Utara, Galela Selatan, Loloda Kepulauan, Kao Utara, Kao Barat, Kao Teluk.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5985443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5985443',
            'Peta Pulau Morotai, Atlas Pulau Morotai',
            NULL,
            '912.5985443 Peta Pulau Morotai, Atlas Pulau Morotai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598544' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur."},{"type":"note","text":"Peta Kepulauan Nusa Tenggara"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":78,"raw_title":"912.5985443 Peta Pulau Morotai, Atlas Pulau Morotai"}]'::jsonb,
            78,
            'Begitu juga peta/atlas Morotai Selatan, Morotai Selatan Barat, Morotai Jaya, Morotai Utara, Morotai Timur.
Peta Kepulauan Nusa Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986211',
            'Peta Jembrana, Atlas Jembrana',
            NULL,
            '912.5986211 Peta Jembrana, Atlas Jembrana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Negara, Mendoyo, Pekutatan, Melaya, Jembrana."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986211 Peta Jembrana, Atlas Jembrana"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Negara, Mendoyo, Pekutatan, Melaya, Jembrana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986212',
            'Peta Bulelen, Atlas Buleleng',
            NULL,
            '912.5986212 Peta Bulelen, Atlas Buleleng',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598621' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986212 Peta Bulelen, Atlas Buleleng"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Gerokgak, Seririt, Busung biu, Banjar, Sukasada, Buleleng, Sawan, Kubutambahan, Tejakula.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986221',
            'Peta Denpasar, Atlas Denpasar',
            NULL,
            '912.5986221 Peta Denpasar, Atlas Denpasar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986221 Peta Denpasar, Atlas Denpasar"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Denpasar Selatan, Denpasar Timur, Denpasar Barat, Denpasar Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986222',
            'Peta Tabanan, Atlas Tabanan',
            NULL,
            '912.5986222 Peta Tabanan, Atlas Tabanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598622' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986222 Peta Tabanan, Atlas Tabanan"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Selemadeg, Salamadeg Timur, Salemadeg Barat, Kerambitan, Tabanan, Kediri, Marga, Penebel, Baturiti, Pupuan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986231'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986231',
            'Peta Badung, Atlas Badung',
            NULL,
            '912.5986231 Peta Badung, Atlas Badung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986231 Peta Badung, Atlas Badung"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Kuta, Mengwi, Abiansemal, Petang, KutaSelatan, Kuta Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986232',
            'Peta Gianyar, Atlas Gianyar',
            NULL,
            '912.5986232 Peta Gianyar, Atlas Gianyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598623' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":79,"raw_title":"912.5986232 Peta Gianyar, Atlas Gianyar"}]'::jsonb,
            79,
            'Begitu juga peta/atlas Sukawati, Blahbatuh, Gianyar, Tampaksiring, Ubud, Tegalallang, Payangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986241',
            'Peta Klungkung, Atlas Klungkung',
            NULL,
            '912.5986241 Peta Klungkung, Atlas Klungkung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nusa Penida, Banjarangkan, Klungkung, Dawan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986241 Peta Klungkung, Atlas Klungkung"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Nusa Penida, Banjarangkan, Klungkung, Dawan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986242',
            'Peta Karangasem, Atlas Karangasem',
            NULL,
            '912.5986242 Peta Karangasem, Atlas Karangasem',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986242 Peta Karangasem, Atlas Karangasem"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Rendang, Sidemen, Manggis, Karangasem, Abang, Bebandem, Selat, Kubu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986243',
            'Peta Bangli, Atlas Bangli',
            NULL,
            '912.5986243 Peta Bangli, Atlas Bangli',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598624' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Susut, Bangli, Tembuku, Kintamani."},{"type":"note","text":"Peta Nusa Tenggara Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986243 Peta Bangli, Atlas Bangli"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Susut, Bangli, Tembuku, Kintamani.
Peta Nusa Tenggara Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986511'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986511',
            'Peta Mataram, Atlas Mataram',
            NULL,
            '912.5986511 Peta Mataram, Atlas Mataram',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986511 Peta Mataram, Atlas Mataram"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Ampenan, Mataram, Cakranegara, Sekarbela, Selaprang, Sandubaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986512'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986512',
            'Peta Lombok Barat, Atlas Lombok Barat',
            NULL,
            '912.5986512 Peta Lombok Barat, Atlas Lombok Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986512 Peta Lombok Barat, Atlas Lombok Barat"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Gerung, Kediri, Narmada, Sekotong, Labuapi, Gunungsari, Lingsar, Lembar, Batu Layar, Kuripan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986513'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986513',
            'Peta Lombok Tengah, Atlas Lombok Tengah',
            NULL,
            '912.5986513 Peta Lombok Tengah, Atlas Lombok Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah,"},{"type":"note","text":"Praya Barat Daya, Batukliang Utara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":80,"raw_title":"912.5986513 Peta Lombok Tengah, Atlas Lombok Tengah"}]'::jsonb,
            80,
            'Begitu juga peta/atlas Praya, Jonggat, Batukliang, Pujut, Praya Barat, Praya Timur, Janapria, Pringgarata, Kopang, Praya Tengah,
Praya Barat Daya, Batukliang Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986514'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986514',
            'Peta Lombok Utara, Atlas Lombok Utara',
            NULL,
            '912.5986514 Peta Lombok Utara, Atlas Lombok Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung, Gangga, Kayangan, Bayan, Pemenang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986514 Peta Lombok Utara, Atlas Lombok Utara"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Tanjung, Gangga, Kayangan, Bayan, Pemenang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986515'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986515',
            'Peta Lombok Timur, Atlas Lombok Timur',
            NULL,
            '912.5986515 Peta Lombok Timur, Atlas Lombok Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598651' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,"},{"type":"note","text":"Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986515 Peta Lombok Timur, Atlas Lombok Timur"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Keruak, Sakra, Terara, Sikur, Masbagik, Sukamulia, Selong, Pringgabaya, Aikmel, Sambelia, Montong Gading,
Pringgasela, Suralaga, Wanasaba, Sembalun, Suwela, Labuhan Haji, Sakra Timur, Sakra Barat, Jerowaru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986521'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986521',
            'Peta Sumbawa, Atlas Sumbawa',
            NULL,
            '912.5986521 Peta Sumbawa, Atlas Sumbawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas"},{"type":"note","text":"Barat, Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986521 Peta Sumbawa, Atlas Sumbawa"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Lunyuk, Alas, Utan, Batu Lanteh, Sumbawa, Moyo Hilir, Moyo Hulu, Ropang, Lape, Plampang, Empang, Alas
Barat, Labuhan Badas, Labangka, Buer, Rhee, Unter Iwes, Moyo Utara, Maronge, Tarano, Lopok, Lenangguar, Orong Telu, Lantung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986522'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986522',
            'Peta Sumbawa Barat, Atlas Sumbawa Barat',
            NULL,
            '912.5986522 Peta Sumbawa Barat, Atlas Sumbawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598652' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986522 Peta Sumbawa Barat, Atlas Sumbawa Barat"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Jereweh, Taliwang, Seteluk, Sekongkang, Brang Rea, Poto Tano, Brang Ene, Maluk.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986531'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986531',
            'Peta Dompu, Atlas Dompu',
            NULL,
            '912.5986531 Peta Dompu, Atlas Dompu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986531 Peta Dompu, Atlas Dompu"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Dompu, Kempo, Hu''u, Kilo, Woja, Pekat, Manggalewa, Pajo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986532'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986532',
            'Peta Kota Bima, Atlas Kota Bima',
            NULL,
            '912.5986532 Peta Kota Bima, Atlas Kota Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":81,"raw_title":"912.5986532 Peta Kota Bima, Atlas Kota Bima"}]'::jsonb,
            81,
            'Begitu juga peta/atlas Rasanae Barat, Rasanae Timur, Asakota, Raba, Mpunda.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986533'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986533',
            'Peta Kabupaten Bima, Atlas Kabupaten Bima',
            NULL,
            '912.5986533 Peta Kabupaten Bima, Atlas Kabupaten Bima',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598653' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,"},{"type":"note","text":"Tambora, Soromandi, Parado, Lambitu, Palibelo."},{"type":"note","text":"Peta Nusa Tenggara Timur"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.5986533 Peta Kabupaten Bima, Atlas Kabupaten Bima"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Monta, Bolo, Woha, Belo, Wawo, Sape, Wera, Donggo, Sanggar, Ambalawi, Langgudu, Lambu, Madapangga,
Tambora, Soromandi, Parado, Lambitu, Palibelo.
Peta Nusa Tenggara Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986811',
            'Peta Sumba Barat, Atlas Sumba Barat',
            NULL,
            '912.5986811 Peta Sumba Barat, Atlas Sumba Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.5986811 Peta Sumba Barat, Atlas Sumba Barat"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Tana Righu, Loli, Wanokaka, Lamboya, Kota Waikabubak, Laboya Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986812',
            'Peta Sumba Tengah, Atlas Sumba Tengah',
            NULL,
            '912.5986812 Peta Sumba Tengah, Atlas Sumba Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.5986812 Peta Sumba Tengah, Atlas Sumba Tengah"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Katiku Tana, Umbu Ratu Nggay Barat, Mamboro, Umbu Ratu Nggay, Katiku Tana Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986813',
            'Peta Sumba Barat Daya, Atlas Sumba Barat Daya',
            NULL,
            '912.5986813 Peta Sumba Barat Daya, Atlas Sumba Barat Daya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota"},{"type":"note","text":"Tambolaka, Wewewa Tengah, Kodi Balaghar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.5986813 Peta Sumba Barat Daya, Atlas Sumba Barat Daya"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Loura, Wewewa Utara, Wewewa Timur, Wewewa Barat, Wewewa Selatan, Kodi Bangedo, Kodi, Kodi Utara, Kota
Tambolaka, Wewewa Tengah, Kodi Balaghar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986814',
            'Peta Sumba Timur, Atlas Sumba Timur',
            NULL,
            '912.5986814 Peta Sumba Timur, Atlas Sumba Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598681' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga"},{"type":"note","text":"Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala"},{"type":"note","text":"Hamu Lingu, Kanatang, Ngadu Ngala, Mahu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":82,"raw_title":"912.5986814 Peta Sumba Timur, Atlas Sumba Timur"}]'::jsonb,
            82,
            'Begitu juga peta/atlas Kota Waingapu, Haharu, Lewa, Nggaha Ori Angu, Tabundung, Pinu Pahar, Pandawai, Umalulu, Rindi, Pahunga
Lodu, Wulla Waijelu, Paberiwai, Karera, Kahungu Eti, Matawai La Pawu, Kambera, Kambata Mapambuhang, Lewa Tidahu, Katala
Hamu Lingu, Kanatang, Ngadu Ngala, Mahu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986821',
            'Peta Manggarai, Atlas Manggarai',
            NULL,
            '912.5986821 Peta Manggarai, Atlas Manggarai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok"},{"type":"note","text":"Barat, Cibal Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986821 Peta Manggarai, Atlas Manggarai"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Wae Rii, Ruteng, Satar Mese, Cibal, Reok, Langke Rembong, Satar Mese Barat, Rahong Utara, Lelak, Reok
Barat, Cibal Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986822',
            'Peta Manggarai Barat, Atlas Manggarai Barat',
            NULL,
            '912.5986822 Peta Manggarai Barat, Atlas Manggarai Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986822 Peta Manggarai Barat, Atlas Manggarai Barat"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Macang Pacar, Kuwus, Lembor, Sano Nggoang, Komodo, Boleng, Welak, Ndoso, Lembor Selatan, Mbeliling.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986823',
            'Peta Manggarai Timur, Atlas Manggarai Timur',
            NULL,
            '912.5986823 Peta Manggarai Timur, Atlas Manggarai Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598682' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar"},{"type":"note","text":"Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986823 Peta Manggarai Timur, Atlas Manggarai Timur"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Borong, Poco Ranaka, Lamba Leda, Sambi Rampas, Elar, Kota Komba, Rana Mese, Poco Ranaka Timur, Elar
Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986831',
            'Peta Ngada, Atlas Ngada',
            NULL,
            '912.5986831 Peta Ngada, Atlas Ngada',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa"},{"type":"note","text":"Barat, Inerie."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986831 Peta Ngada, Atlas Ngada"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Aimere, Golewa, Bajawa, Soa, Riung, Jerebuu, Riung Barat, Bajawa Utara, Wolomeze, Golewa Selatan, Golewa
Barat, Inerie.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986832',
            'Peta Nagekeo, Atlas Nagekeo',
            NULL,
            '912.5986832 Peta Nagekeo, Atlas Nagekeo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986832 Peta Nagekeo, Atlas Nagekeo"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Aesesa, Nangaroro, Boawae, Mauponggo, Wolowae, Keo Tengah, Aesesa Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986833',
            'Peta Ende, Atlas Ende',
            NULL,
            '912.5986833 Peta Ende, Atlas Ende',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598683' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,"},{"type":"note","text":"Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986833 Peta Ende, Atlas Ende"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Nangapanda, Pulau Ende, Ende, Ende Selatan, Ndona, Detusoko, Wewaria, Wolowaru, Wolojita, Maurole,
Maukaro, Lio Timur, Kota Baru, Kelimutu, Detukeli, Ndona Timur, Ndori, Ende Utara, Ende Tengah, Ende Timur, Lepembusu, Kelisoke.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986841',
            'Peta Sikka, Atlas Sikka',
            NULL,
            '912.5986841 Peta Sikka, Atlas Sikka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok"},{"type":"note","text":"Barat, Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":83,"raw_title":"912.5986841 Peta Sikka, Atlas Sikka"}]'::jsonb,
            83,
            'Begitu juga peta/atlas Paga, Mego, Lela, Nita, Alok, Palue, Nelle, Talibura, Waigete, Kewapante, Bola, Magepanda, Waiblama, Alok
Barat, Alok Timur, Koting, Tana Wawo, Hewokloang, Kangae, Doreng, Mapitara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986842',
            'Peta Flores Timur, Atlas Flores Timur',
            NULL,
            '912.5986842 Peta Flores Timur, Atlas Flores Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598684' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan"},{"type":"note","text":"Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor"},{"type":"note","text":"Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.5986842 Peta Flores Timur, Atlas Flores Timur"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Wulanggitang, Titehena, Larantuka, Ile Mandiri, Tanjung Bunga, Solor Barat, Solor Timur, Adonara Barat, Wotan
Ulumando, Adonara Timur, Kelubagolit, Witihama, Ile Boleng, Demon Pagong, Lewolema, Ile Bura, Adonara, Adonara Tengah, Solor
Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986851',
            'Peta Lembata, Atlas Lembata',
            NULL,
            '912.5986851 Peta Lembata, Atlas Lembata',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.5986851 Peta Lembata, Atlas Lembata"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Naga Wutung, Atadei, Ile Ape, Lebatukan, Nubatukan, Omesuri, Buyasuri, Wulandoni, Ile Ape Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986852',
            'Peta Alor, Atlas Alor',
            NULL,
            '912.5986852 Peta Alor, Atlas Alor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598685' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur"},{"type":"note","text":"Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.5986852 Peta Alor, Atlas Alor"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Teluk Mutiara, Alor Barat Laut, Alor Barat Daya, Alor Selatan, Alor Timur, Pantar, Alor Tengah Utara, Alor Timur
Laut, Pantar Barat, Kabola, Pulau Pura, Mataru, Pureman, Pantar Timur, Lembur, Pantar Tengah, Pantar Baru Laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986861',
            'Peta Rote Ndao, Atlas Rote Ndao',
            NULL,
            '912.5986861 Peta Rote Ndao, Atlas Rote Ndao',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan,"},{"type":"note","text":"Ndao Nuse, Landu Leko."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.5986861 Peta Rote Ndao, Atlas Rote Ndao"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Rote Barat Daya, Rote Barat Laut, Lobalain, Rote Tengah, Pantai Baru, Rote Timur, Rote Barat, Rote Selatan,
Ndao Nuse, Landu Leko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986862',
            'Peta Kabupaten Kupang, Atlas Kabupaten Kupang',
            NULL,
            '912.5986862 Peta Kabupaten Kupang, Atlas Kabupaten Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,"},{"type":"note","text":"Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat"},{"type":"note","text":"Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":84,"raw_title":"912.5986862 Peta Kabupaten Kupang, Atlas Kabupaten Kupang"}]'::jsonb,
            84,
            'Begitu juga peta/atlas Semau, Kupang Barat, Kupang Timur, Sulamu, Kupang Tengah, Amarasi, Fatuleu, Takari, Amfoang Selatan,
Amfoang Utara, Nekamese, Amarasi Barat, Amarasi Selatan, Amarasi Timur, Amabi Oefeto Timur, Amfoang Barat Daya, Amfoang Barat
Laut, Semau Selatan, Taebenu, Amabi Oefeto, Amfoang Timur, Fatuleu Barat, Fatuleu Tengah, Amfoang Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986863',
            'Peta Kota Kupang, Atlas Kota Kupang',
            NULL,
            '912.5986863 Peta Kota Kupang, Atlas Kota Kupang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986863 Peta Kota Kupang, Atlas Kota Kupang"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Alak, Maulafa, Kelapa Lima, Oebobo, Kota Raja, Kota Lama.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986864',
            'Peta Sabu Raijua, Atlas Sabu Raijua',
            NULL,
            '912.5986864 Peta Sabu Raijua, Atlas Sabu Raijua',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598686' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986864 Peta Sabu Raijua, Atlas Sabu Raijua"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Sabu Barat, Sabu Tengah, Sabu Timur, Sabu Liae, Hawu Mehara, Raijua.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986871',
            'Peta Timor Tengah Selatan, Atlas Timor Tengah Selatan',
            NULL,
            '912.5986871 Peta Timor Tengah Selatan, Atlas Timor Tengah Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,"},{"type":"note","text":"Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo"},{"type":"note","text":"Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986871 Peta Timor Tengah Selatan, Atlas Timor Tengah Selatan"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Kota Soe, Mollo Selatan, Mollo Utara, Amanuban Timur, Amanuban Tengah, Amanuban Selatan, Amanuba Barat,
Amanatun Utara, KI''E, Kuanfatu, Fatumnasi, Polen, Batu Putih, Boking, Toianas, Nunkolo, Oenino, Kolbano, Kotolin, Kualin, Mollo
Barat, Kok Baun, Noebana, Santian, Noebeba, Kuatnana, Fautmolo, Fatukopa, Mollo Tengah, Tobu, Numbena.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986872',
            'Peta Timor Tengah Utara, Atlas Timor Tengah Utara',
            NULL,
            '912.5986872 Peta Timor Tengah Utara, Atlas Timor Tengah Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,"},{"type":"note","text":"Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,"},{"type":"note","text":"Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986872 Peta Timor Tengah Utara, Atlas Timor Tengah Utara"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Miomafo Timur, Miomafo Barat, Biboki Selatan, Noemuti, Kota Kefamenanu, Biboki Utara, Biboki Anleu, Insana,
Insana Utara, Noemuti Timur, Miomaffo Tengah, Musi, Mutis, Bikomi Selatan, Bikomi Tengah, Bikomi Nilulat, Bikomi Utara, Naibenu,
Insana Fafinesu, Insana Barat, Insana Tengah, Biboki Tan Pah, Biboki Moenleu, Biboki Feotleu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986873',
            'Peta Belu, Atlas Belu',
            NULL,
            '912.5986873 Peta Belu, Atlas Belu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen,"},{"type":"note","text":"Lasiolat, Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986873 Peta Belu, Atlas Belu"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Lamaknen, Tasifeto Timur, Raihat, Tasifeto Barat, Kakuluk Mesak, Kota Atambua, Raimanuk, Laen Manen,
Lasiolat, Lamaknen Selatan, Atambua Barat, Atambua Selatan, Nanaet Duabesi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5986874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5986874',
            'Peta Malaka, Atlas Malaka',
            NULL,
            '912.5986874 Peta Malaka, Atlas Malaka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598687' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu,"},{"type":"note","text":"Botin Leo Bele, Kobalima Timur."},{"type":"note","text":"Peta Irian Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":85,"raw_title":"912.5986874 Peta Malaka, Atlas Malaka"}]'::jsonb,
            85,
            'Begitu juga peta/atlas Malaka Timur, Kobalimal, Malaka Tengah, Sasitamean, Malaka Barat, Reinhart, Wewiku, Weliman, Lo Kufeu,
Botin Leo Bele, Kobalima Timur.
Peta Irian Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988111',
            'Peta Mimika, Atlas Mimika',
            NULL,
            '912.5988111 Peta Mimika, Atlas Mimika',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala"},{"type":"note","text":"Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.5988111 Peta Mimika, Atlas Mimika"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Mimika Baru, Agimuga, Mimika Timur, Mimika Barat, Jita, Jila, Mimika Timur Jauh, Mimika Timur Tengah, Kuala
Kencana, Tembagapura, Mimika Barat Jauh, Mimika Barat Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988112',
            'Peta Nabire, Atlas Nabire',
            NULL,
            '912.5988112 Peta Nabire, Atlas Nabire',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat,"},{"type":"note","text":"Moora, Dipa, Menou."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.5988112 Peta Nabire, Atlas Nabire"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Nabire, Napan, Yaur, Uwapa, Wanggar, Siriwo, Makimi, Teluk Umar, Teluk Kimi, Yaro, Wapoga, Nabire Barat,
Moora, Dipa, Menou.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988113',
            'Peta Dogiyai, Atlas Dogiyai',
            NULL,
            '912.5988113 Peta Dogiyai, Atlas Dogiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598811' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,"},{"type":"note","text":"Dogiyai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.5988113 Peta Dogiyai, Atlas Dogiyai"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Kamu, Mapia, Piyaiye, Kamu Utara, Sukikai Selatan, Mapia Barat, Kamu Selatan, Kamu Timur, Mapia Tengah,
Dogiyai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988121',
            'Peta Paniai, Atlas Paniai',
            NULL,
            '912.5988121 Peta Paniai, Atlas Paniai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":86,"raw_title":"912.5988121 Peta Paniai, Atlas Paniai"}]'::jsonb,
            86,
            'Begitu juga peta/atlas Paniai Timur, Paniai Barat, Aradide, Bogabaida, Bibida, Dumadama, Siriwo, Kebo, Yatamo, Ekadide.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988122',
            'Peta Intan Jaya, Atlas Intan Jaya',
            NULL,
            '912.5988122 Peta Intan Jaya, Atlas Intan Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988122 Peta Intan Jaya, Atlas Intan Jaya"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Sugapa, Homeyo, Wandai, Biandoga, Agisiga, Hitadipa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988123',
            'Peta Deiyai, Atlas Deiyai',
            NULL,
            '912.5988123 Peta Deiyai, Atlas Deiyai',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598812' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988123 Peta Deiyai, Atlas Deiyai"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Tigi, Tigi Timur, Bowobado, Tigi Barat, Kapiraya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988131',
            'Peta Biak Numfor, Atlas Biak Numfor',
            NULL,
            '912.5988131 Peta Biak Numfor, Atlas Biak Numfor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,"},{"type":"note","text":"Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988131 Peta Biak Numfor, Atlas Biak Numfor"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Biak Kota, Biak Utara, Biak Timur, Numfor Barat, Numfor Timur, Biak Barat, Warsa, Padaido, Yendidori, Samofa,
Yawosi, Andey, Swandiwe, Bruyadori, Orkeri, Poiru, Aimando Padaido, Oridek, Bondifuar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988132',
            'Peta Supiori, Atlas Supiori',
            NULL,
            '912.5988132 Peta Supiori, Atlas Supiori',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598813' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988132 Peta Supiori, Atlas Supiori"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Supiori Selatan, Supiori Utara, Supiori Timur, Kepulauan Aruri, Supiori Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988141',
            'Peta Waropen, Atlas Waropen',
            NULL,
            '912.5988141 Peta Waropen, Atlas Waropen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988141 Peta Waropen, Atlas Waropen"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Waropen Bawah, Masirei, Risei Sayati, Urei Faisei, Inggerus, Kirihi, Oudate, Wapoga, Demba.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988142',
            'Peta Kepulauan Yapen, Atlas Kepulauan Yapen',
            NULL,
            '912.5988142 Peta Kepulauan Yapen, Atlas Kepulauan Yapen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598814' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,"},{"type":"note","text":"Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":87,"raw_title":"912.5988142 Peta Kepulauan Yapen, Atlas Kepulauan Yapen"}]'::jsonb,
            87,
            'Begitu juga peta/atlas Yapen Selatan, Yapen Barat, Yapen Timur, Angkaisera, Poom, Kosiwo, Yapen Utara, Raimbawi, Teluk Ampimoi,
Kepulauan Ambai, Wonawa, Windesi, Pulau Kurudu, Pulau Yerui.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988151',
            'Peta Puncak Jaya, Atlas Puncak Jaya',
            NULL,
            '912.5988151 Peta Puncak Jaya, Atlas Puncak Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988151 Peta Puncak Jaya, Atlas Puncak Jaya"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Mulia, Ilu, Fawi, Mewoluk, Yamo, Jigonikme, Torere, Tingginambut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988152',
            'Peta Puncak, Atlas Puncak',
            NULL,
            '912.5988152 Peta Puncak, Atlas Puncak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988152 Peta Puncak, Atlas Puncak"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Ilaga, Wangbe, Beoga, Doufo, Pogoma, Sinak, Agandugume, Gome.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988153'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988153',
            'Peta Tolikara, Atlas Tolikara',
            NULL,
            '912.5988153 Peta Tolikara, Atlas Tolikara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu,"},{"type":"note","text":"Konda/Kondaga, Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu,"},{"type":"note","text":"Geya, Egiam, Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam,"},{"type":"note","text":"Wugi, Danime, Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988153 Peta Tolikara, Atlas Tolikara"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Karubaga, Bokondini, Kanggime, Kembu, Goyage, Wunim, Wina, Umagi, Panaga, Woniki, Kubu,
Konda/Kondaga, Nelawi, Kuari, Bokoneri, Bewani, Komboneri, Nabunage, Gilubandu, Nunggawi, Gundagi, Numba, Timori, Dundu,
Geya, Egiam, Poganeri, Kamboneri, Airgaram, Wari/Taiyeve II, Dow, Tagineri, Yuneri, Wakuwo, Gika, Telenggeme, Anawi, Wenam,
Wugi, Danime, Tagime, Kai, Aweku, Bogonuk, Li Anogomma, Biuk, Yuko.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988154'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988154',
            'Peta Lanny Jaya, Atlas Lanny Jaya',
            NULL,
            '912.5988154 Peta Lanny Jaya, Atlas Lanny Jaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598815' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988154 Peta Lanny Jaya, Atlas Lanny Jaya"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Tiom, Pirime, Makki, Gamelia, Dimba, Melagineri, Balingga, Tiomneri, Kuyawage, Poga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988161',
            'Peta Jayawijaya, Atlas Jayawijaya',
            NULL,
            '912.5988161 Peta Jayawijaya, Atlas Jayawijaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga,"},{"type":"note","text":"Yalengga, Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku,"},{"type":"note","text":"Pisugi, Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba,"},{"type":"note","text":"Wame, Wesaput."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988161 Peta Jayawijaya, Atlas Jayawijaya"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Wamena, Kurulu, Asologaima, Hubikosi, Bolakme, Walelagama, Musatfak, Wolo, Asolokobal, Pelebaga,
Yalengga, Trikora, Napua, Walaik, Wouma, Hubikiak, Ibele, Taelarek, Itlay Hisage, Siepkosi, Usilimo, Wita Waya, Libarek, Wadangku,
Pisugi, Koragi, Tagime, Molagalome, Tagineri, Silo Karno Doga, Piramid, Muliama, Bugi, Bpiri, Welesi, Asotipo, Maima, Popugoba,
Wame, Wesaput.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988162',
            'Peta Mamberano Tengah, Atlas Mamberano Tengah',
            NULL,
            '912.5988162 Peta Mamberano Tengah, Atlas Mamberano Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kobagma, Kelila, Eragayam, Megambilis, Ilugwa."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":88,"raw_title":"912.5988162 Peta Mamberano Tengah, Atlas Mamberano Tengah"}]'::jsonb,
            88,
            'Begitu juga peta/atlas Kobagma, Kelila, Eragayam, Megambilis, Ilugwa.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988163'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988163',
            'Peta Yalimo, Atlas Yalimo',
            NULL,
            '912.5988163 Peta Yalimo, Atlas Yalimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Elelim, Apalapsili, Abenaho, Benawa, Welarek."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988163 Peta Yalimo, Atlas Yalimo"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Elelim, Apalapsili, Abenaho, Benawa, Welarek.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988164'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988164',
            'Peta Nduga, Atlas Nduga',
            NULL,
            '912.5988164 Peta Nduga, Atlas Nduga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598816' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,"},{"type":"note","text":"Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,"},{"type":"note","text":"Wutpaga, Nenggeagin, Krepkuri, Pasir Putih."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988164 Peta Nduga, Atlas Nduga"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Kenyam, Mapenduma, Yigi, Wosak, Geselma, Mugi, Mbuwa, Gearek, Koroptak, Kegayem, Paro, Mebarok,
Yenggelo, Kilmid, Alama, Yal, Mam, Dai, Nirkuri, Inikgal, Iniye, Mbulmu Yalma, Mbua Tengah, Embetpen, Kora, Wusi, Pija, Moba,
Wutpaga, Nenggeagin, Krepkuri, Pasir Putih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988171'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988171',
            'Peta Sarmi, Atlas Sarmi',
            NULL,
            '912.5988171 Peta Sarmi, Atlas Sarmi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur"},{"type":"note","text":"Bagian Barat, Bonggo Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988171 Peta Sarmi, Atlas Sarmi"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Sarmi, Tor Atas, Pantai Barat, Pantai Timur, Bonggo, Apawer Hulu, Sarmi Selatan, Sarmi Timur, Pantai Timur
Bagian Barat, Bonggo Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988172'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988172',
            'Peta Mamberano Raya, Atlas Mamberano Raya',
            NULL,
            '912.5988172 Peta Mamberano Raya, Atlas Mamberano Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,"},{"type":"note","text":"Benuki, Sawai."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988172 Peta Mamberano Raya, Atlas Mamberano Raya"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Mamberamo Tengah, Mamberamo Hulu, Rufaer, Mamberamo Tengah Timur, Mamberamo Hilir, Waropen Atas,
Benuki, Sawai.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988173'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988173',
            'Peta Kabupaten Jayapura, Atlas Kabupaten Jayapura',
            NULL,
            '912.5988173 Peta Kabupaten Jayapura, Atlas Kabupaten Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,"},{"type":"note","text":"Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988173 Peta Kabupaten Jayapura, Atlas Kabupaten Jayapura"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Sentani, Sentani Timur, Depapre, Sentani Barat, Kemtuk, Kemtuk Gresi, Nimboran, Nimbokrang, Unurun Guay,
Demta, Kaureh, Ebungfa, Waibu, Nambluong, Yapsi, Airu, Raveni Rara, Gresi Selatan, Yokari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988174'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988174',
            'Peta Kota Jayapura, Atlas Kota Jayapura',
            NULL,
            '912.5988174 Peta Kota Jayapura, Atlas Kota Jayapura',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988174 Peta Kota Jayapura, Atlas Kota Jayapura"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Jayapura Utara, Jayapura Selatan, Abepura, Muara Tami, Heram.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988175'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988175',
            'Peta Keerom, Atlas Keerom',
            NULL,
            '912.5988175 Peta Keerom, Atlas Keerom',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":89,"raw_title":"912.5988175 Peta Keerom, Atlas Keerom"}]'::jsonb,
            89,
            'Begitu juga peta/atlas Waris, Arso, Senggi, Web, Skanto, Arso Timur, Towe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988181'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988181',
            'Peta Asmat, Atlas Asmat',
            NULL,
            '912.5988181 Peta Asmat, Atlas Asmat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,"},{"type":"note","text":"Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.5988181 Peta Asmat, Atlas Asmat"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Agats, Atsj, Sawa Erma, Akat, Fayit, Pantai Kasuari, Suator, Suru-Suru, Kolf Braza, Unir Sirau, Joerat, Pulau Tiga,
Jetsy, Der Koumur, Kopay, Safan, Sirets, Ayip, Betebamu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988182'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988182',
            'Peta Yahukimo, Atlas Yahukimo',
            NULL,
            '912.5988182 Peta Yahukimo, Atlas Yahukimo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,"},{"type":"note","text":"Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,"},{"type":"note","text":"Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,"},{"type":"note","text":"Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.5988182 Peta Yahukimo, Atlas Yahukimo"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Kurima, Anggruk, Ninia, Silimo, Samenage, Nalca, Dekai, Obio, Suru Suru, Wusama, Amuma, Musaik, Pasema,
Hogio, Mugi, Soba, Werima, Tangma, Ukha, Panggema, Kosarek, Nipsan, Ubahak, Pronggoli, Walma, Yahuliambut, Hereapini, Ubalihi,
Talambo, Puldama, Endomen, Kona, Dirwemna, Holuon, Lolat, Soloikma, Sela, Korupun, Langda, Bomela, Suntamon, Seredela,
Sobaham, Kabianggama, Kwelemdua, Kwikma, Hilipuk, Duram, Yogosem, Kayo, Sumo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988183'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988183',
            'Peta Pegunungan Bintang, Atlas Pegunungan Bintang',
            NULL,
            '912.5988183 Peta Pegunungan Bintang, Atlas Pegunungan Bintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,"},{"type":"note","text":"Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,"},{"type":"note","text":"Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.5988183 Peta Pegunungan Bintang, Atlas Pegunungan Bintang"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Oksibil, Kiwirok, Okbibab, Iwur, Batom, Borme, Kiwirok Timur, Aboy, Pepera, Bime, Alemsom, Okbape, Kalomdol,
Oksop, Serambakon, Ok Aom, Kawor, Awinbon, Tarup, Okhika, Oksamol, Oklip, Okbemtau, Oksebang, Okbab, Batani, Weime, Murkim,
Mofinop, Jetfa, Teiraplu, Eipumek, Pamek, Nongme.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988191'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988191',
            'Peta Boven Digoel, Atlas Boven Digoel',
            NULL,
            '912.5988191 Peta Boven Digoel, Atlas Boven Digoel',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,"},{"type":"note","text":"Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.5988191 Peta Boven Digoel, Atlas Boven Digoel"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Mandobo, Mindiptana, Waropko, Kouh, Jair, Bomakia, Kombut, Iniyandit, Arimop, Fofi, Ambatkwi, Manggelum,
Firiwage, Yaniruma, Subur, Kombay, Ninati, Sesnuk, Ki, Kawagit.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988192'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988192',
            'Peta Mappi, Atlas Mappi',
            NULL,
            '912.5988192 Peta Mappi, Atlas Mappi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,"},{"type":"note","text":"Yakomi, Bamgi, Passue Bawah, Ti Zain."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":90,"raw_title":"912.5988192 Peta Mappi, Atlas Mappi"}]'::jsonb,
            90,
            'Begitu juga peta/atlas Obaa, Mambioman Bapai, Citak- Mitak, Edera, Haju, Assue, Kaibar, Passue, Minyamur, Venaha, Syahcame,
Yakomi, Bamgi, Passue Bawah, Ti Zain.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988193'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988193',
            'Peta Merauke, Atlas Merauke',
            NULL,
            '912.5988193 Peta Merauke, Atlas Merauke',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598819' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,"},{"type":"note","text":"Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab."},{"type":"note","text":"Peta Papua Barat"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.5988193 Peta Merauke, Atlas Merauke"}]'::jsonb,
            91,
            'Begitu juga peta/atlas Merauke, Muting, Okaba, Kimaam, Semangga, Tanah Miring, Jagebob, Sota, Ulilin, Elikobal, Kurik, Naukenjerai,
Animha, Malind, Tubang, Ngguti, Kaptel, Tabonji, Waan, Ilwayab.
Peta Papua Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988311',
            'Peta Raja Ampat, Atlas Raja Ampat',
            NULL,
            '912.5988311 Peta Raja Ampat, Atlas Raja Ampat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo"},{"type":"note","text":"Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,"},{"type":"note","text":"Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,"},{"type":"note","text":"Batanta Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.5988311 Peta Raja Ampat, Atlas Raja Ampat"}]'::jsonb,
            91,
            'Begitu juga peta/atlas Misool (Misool Utara), Waigeo Utara, Waigeo Selatan, Salawati Utara, Kepulauan Ayau, Misool Timur, Waigeo
Barat, Waigeo Timur, Teluk Mayalibit, Kofiau, Meos Mansar, Selat Sagawin, Misool Selatan, Warwarbomi, Waigeo Barat, Kepulauan,
Misool Barat, Kepulauan Sembilan, Kota Waisai, Tiplol Mayalibit, Batanta Utara, Salawati Barat, Salawati Tengah, Supnin, Ayau,
Batanta Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988312',
            'Peta Kabupaten Sorong, Atlas Kabupaten Sorong',
            NULL,
            '912.5988312 Peta Kabupaten Sorong, Atlas Kabupaten Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,"},{"type":"note","text":"Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.5988312 Peta Kabupaten Sorong, Atlas Kabupaten Sorong"}]'::jsonb,
            91,
            'Begitu juga peta/atlas Makbon, Beraur, Salawati, Seget, Aimas, Klamono, Sayosa, Segun, Mayamuk, Salawati Selatan, Klabot, Klawak,
Kwoor, Maudus, Mariat, Klayili, Klaso, Moisegen.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988313',
            'Peta Kota Sorong, Atlas Kota Sorong',
            NULL,
            '912.5988313 Peta Kota Sorong, Atlas Kota Sorong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":91,"raw_title":"912.5988313 Peta Kota Sorong, Atlas Kota Sorong"}]'::jsonb,
            91,
            'Begitu juga peta/atlas Sorong, Sorong Timur, Sorong Barat, Sorong Kepulauan, Sorong Utara, Sorong Manoi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988314'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988314',
            'Peta Tambraw, Atlas Tambraw',
            NULL,
            '912.5988314 Peta Tambraw, Atlas Tambraw',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988314 Peta Tambraw, Atlas Tambraw"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Fef, Miyah, Yembun, Kwoor, Sausapor, Abun, Syujak, Moraid, Kebar, Amberbaken, Senopi, Mubrani.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988315'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988315',
            'Peta Maybrat, Atlas Maybrat',
            NULL,
            '912.5988315 Peta Maybrat, Atlas Maybrat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara,"},{"type":"note","text":"Ayamaru Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur"},{"type":"note","text":"Selatan, Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988315 Peta Maybrat, Atlas Maybrat"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Aifat, Aifat Utara, Aifat Timur, Aifat Selatan, Aitinyo Barat, Aitinyo, Aitinyo Utara, Ayamaru, Ayamaru Utara,
Ayamaru Timur, Mare, Aifat Timur Tengah, Aifat Timur Jauh, Aifat Timur Selatan, Ayamaru Jaya, Ayamaru Selatan Jaya, Ayamaru Timur
Selatan, Ayamaru Utara Timur, Ayamaru Tengah, Ayamaru Barat, Aitinyo Tengah, Aitinyo Raya, Mare Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988316'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988316',
            'Peta Sorong Selatan, Atlas Sorong Selatan',
            NULL,
            '912.5988316 Peta Sorong Selatan, Atlas Sorong Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598831' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,"},{"type":"note","text":"Saifi, Fokour."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988316 Peta Sorong Selatan, Atlas Sorong Selatan"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Teminabuan, Inanwatan, Sawiat, Kokoda, Moswaren, Seremuk, Wayer, Kais, Konda, Matemani, Kokoda Utara,
Saifi, Fokour.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988321',
            'Peta Fakfak, Atlas Fakfak',
            NULL,
            '912.5988321 Peta Fakfak, Atlas Fakfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988321 Peta Fakfak, Atlas Fakfak"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Fakfak, Fakfak Barat, Fakfak Timur, Kokas, Fakfak Tengah, Karas, Bomberay, Kramongmongga, Teluk Patipi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988322',
            'Peta Teluk Bintuni, Atlas Teluk Bintuni',
            NULL,
            '912.5988322 Peta Teluk Bintuni, Atlas Teluk Bintuni',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,"},{"type":"note","text":"Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona"},{"type":"note","text":"Timur."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988322 Peta Teluk Bintuni, Atlas Teluk Bintuni"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Bintuni, Merdey, Babo, Aranday, Moskona Selatan, Moskona Utara, Wamesa, Fafurwar, Tembuni, Kuri, Manimeri,
Tuhiba, Dataran Beimes, Sumuri, Kaitaro, Aroba, Masyeta, Biscoop, Tomu, Kamundan, Weriagar, Moskona Barat, Meyado, Moskona
Timur.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988323',
            'Peta Manokwari, Atlas Manokwari',
            NULL,
            '912.5988323 Peta Manokwari, Atlas Manokwari',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,"},{"type":"note","text":"Tanah Rubuh, Sidey, Hink."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988323 Peta Manokwari, Atlas Manokwari"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Warmare, Prafi, Masni, Minyambouw, Manokwari Barat, Manokwari Timur, Manokwari Utara, Manokwari Selatan,
Tanah Rubuh, Sidey, Hink.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988324'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988324',
            'Peta Manokwari Selatan, Atlas Manokwari Selatan',
            NULL,
            '912.5988324 Peta Manokwari Selatan, Atlas Manokwari Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":92,"raw_title":"912.5988324 Peta Manokwari Selatan, Atlas Manokwari Selatan"}]'::jsonb,
            92,
            'Begitu juga peta/atlas Ransiki, Oransbari, Neney, Dataran Isim, Momi Waren, Tohota.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988325'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988325',
            'Peta Pegunungan Arfak, Atlas Pegunungan Arfak',
            NULL,
            '912.5988325 Peta Pegunungan Arfak, Atlas Pegunungan Arfak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":93,"raw_title":"912.5988325 Peta Pegunungan Arfak, Atlas Pegunungan Arfak"}]'::jsonb,
            93,
            'Begitu juga peta/atlas Anggi, Anggi Gida, Membey, Sururey, Didohu, Taige, Catubouw, Testega.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988331',
            'Peta Kaimana, Atlas Kaimana',
            NULL,
            '912.5988331 Peta Kaimana, Atlas Kaimana',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":93,"raw_title":"912.5988331 Peta Kaimana, Atlas Kaimana"}]'::jsonb,
            93,
            'Begitu juga peta/atlas Kaimana, Buruway, Teluk Arguni Atas, Teluk Etna, Kambrau, Teluk Arguni Bawah, Yamor.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.5988332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.5988332',
            'Peta Teluk Wondama, Atlas Teluk Wondama',
            NULL,
            '912.5988332 Peta Teluk Wondama, Atlas Teluk Wondama',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.598833' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,"},{"type":"note","text":"Nikiwar, Soug Jaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":93,"raw_title":"912.5988332 Peta Teluk Wondama, Atlas Teluk Wondama"}]'::jsonb,
            93,
            'Begitu juga peta/atlas Wasior, Windesi, Teluk Duairi, Wondiboy, Wamesa, Rumberpon, Naikere, Rasici, Kuri Wamesa, Roon, Roswar,
Nikiwar, Soug Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814111',
            'Peta Pekanbaru, Atlas Pekanbaru',
            NULL,
            '912.59814111 Peta Pekanbaru, Atlas Pekanbaru',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai,"},{"type":"note","text":"Tenayan Raya, Payung Sekaki, Rumbai Pesisir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.59814111 Peta Pekanbaru, Atlas Pekanbaru"}]'::jsonb,
            15,
            'Begitu juga peta/atlas Sukajadi, Pekanbaru Kota, Sail, Lima Puluh, Senapelan, Rumbai, Bukit Raya, Tampan, Marpoyan Damai,
Tenayan Raya, Payung Sekaki, Rumbai Pesisir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814112',
            'Peta Kampar, Atlas Kampar',
            NULL,
            '912.59814112 Peta Kampar, Atlas Kampar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981411' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri"},{"type":"note","text":"Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,"},{"type":"note","text":"Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.59814112 Peta Kampar, Atlas Kampar"}]'::jsonb,
            15,
            'Begitu juga peta/atlas Bangkinang, Kampar, Tambang, XIII Koto Kampar, Kuok, Siak Hulu, Kampar Kiri, Kampar Kiri Hilir, Kampar Kiri
Hulu, Tapung, Tapung Hilir, Tapung Hulu, Salo, Rumbio Jaya, Bangkinang Seberang, Perhentian Raja, Kampar Timur, Kampar Utara,
Kampar Kiri Tengah, Gunung Sahilan, Koto Kampar Hulu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814121',
            'Peta Pelalawan, Atlas Pelalawan',
            NULL,
            '912.59814121 Peta Pelalawan, Atlas Pelalawan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk"},{"type":"note","text":"Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.59814121 Peta Pelalawan, Atlas Pelalawan"}]'::jsonb,
            15,
            'Begitu juga peta/atlas Ukui, Pangkalan Kerinci, Pangkalan Kuras, Pangkalan Lesung, Langgam, Pelalawan, Kerumutan, Bunut, Teluk
Meranti, Kuala Kampar, Bandar Sei Kijang, Bandar Petalangan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814122',
            'Peta Siak, Atlas Siak',
            NULL,
            '912.59814122 Peta Siak, Atlas Siak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981412' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis,"},{"type":"note","text":"Lubuk Dalam, Sabak Auh, Mempura, Pusako."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.59814122 Peta Siak, Atlas Siak"}]'::jsonb,
            15,
            'Begitu juga peta/atlas Siak, Sungai Apit, Minas, Tualang, Sungai Mandau, Dayun, Kerinci Kanan, Bunga Raya, Koto Gasib, Kandis,
Lubuk Dalam, Sabak Auh, Mempura, Pusako.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814131',
            'Peta Bengkalis, Atlas Bengkalis',
            NULL,
            '912.59814131 Peta Bengkalis, Atlas Bengkalis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":15,"raw_title":"912.59814131 Peta Bengkalis, Atlas Bengkalis"}]'::jsonb,
            15,
            'Begitu juga peta/atlas Bengkalis, Bantan, Bukit Batu, Mandau, Rupat, Rupat Utara, Siak Kecil, Pinggir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814132',
            'Peta Kepulauan Meranti, Atlas Kepulauan Meranti',
            NULL,
            '912.59814132 Peta Kepulauan Meranti, Atlas Kepulauan Meranti',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981413' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik"},{"type":"note","text":"Putri Puyu, Rangsang Pesisir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.59814132 Peta Kepulauan Meranti, Atlas Kepulauan Meranti"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Tebing Tinggi, Rangsang Barat, Rangsang, Tebing Tinggi Barat, Merbau, Pulaumerbau, Tebing Tinggi Timur, Tasik
Putri Puyu, Rangsang Pesisir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814151'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814151',
            'Peta Indragiri Hulu, Atlas Indragiri Hulu',
            NULL,
            '912.59814151 Peta Indragiri Hulu, Atlas Indragiri Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala"},{"type":"note","text":"Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.59814151 Peta Indragiri Hulu, Atlas Indragiri Hulu"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Rengat, Rengat Barat, Kelayang, Pasir Penyu, Peranap, Siberida, Batang Cenaku, Batang Gangsal, Lirik, Kuala
Cenaku, Sungai Lala, Lubuk Batu Jaya, Rakit Kulim, Batang Peranap.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814152'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814152',
            'Peta Indragiri Hilir, Atlas Indragiri Hilir',
            NULL,
            '912.59814152 Peta Indragiri Hilir, Atlas Indragiri Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981415' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah"},{"type":"note","text":"Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai"},{"type":"note","text":"Batang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.59814152 Peta Indragiri Hilir, Atlas Indragiri Hilir"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Reteh, Enok, Kuala Indragiri, Tembilahan, Tempuling, Gaung Anak Serka, Mandah, Kateman, Keritang, Tanah
Merah, Batang Tuaka, Gaung, Tembilahan Hulu, Kemuning, Pelangiran, Teluk Belengkong, Pulau Burung, Concong, Kempas, Sungai
Batang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814161',
            'Peta Rokan Hilir, Atlas Rokan Hilir',
            NULL,
            '912.59814161 Peta Rokan Hilir, Atlas Rokan Hilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih"},{"type":"note","text":"Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.59814161 Peta Rokan Hilir, Atlas Rokan Hilir"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Kubu, Bangko, Tanah Putih, Rimba Melintang, Bagan Sinembah, Pasir Limau Kapas, Sinaboi, Pujud, Tanah Putih
Tanjung Melawan, Bangko Pusako, Simpang Kanan, Batu Hampar, Rantau Kopar, Pekaitan, Kubu Babussalam.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59814162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59814162',
            'Peta Rokan Hulu, Atlas Rokan Hulu',
            NULL,
            '912.59814162 Peta Rokan Hulu, Atlas Rokan Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981416' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,"},{"type":"note","text":"Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":16,"raw_title":"912.59814162 Peta Rokan Hulu, Atlas Rokan Hulu"}]'::jsonb,
            16,
            'Begitu juga peta/atlas Ujung Batu, Rokan IV Koto, Rambah, Tambusai, Kepenuhan, Kunto Darussalam, Rambah Samo, Rambah Hilir,
Tambusai Utara, Bangun Purba, Tandun, Kabun, Bonai Darussalam, Pagaran Tapah Darussalam, Kepenuhan Hulu, Pendalian IV Koto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816111'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816111',
            'Peta Ogan Komering Ulu, Atlas Ogan Komering Ulu',
            NULL,
            '912.59816111 Peta Ogan Komering Ulu, Atlas Ogan Komering Ulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk"},{"type":"note","text":"Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.59816111 Peta Ogan Komering Ulu, Atlas Ogan Komering Ulu"}]'::jsonb,
            20,
            'Begitu juga peta/atlas Sosoh Buay Rayap, Pengandonan, Peninjauan, Baturaja Barat, Baturaja Timur, Ulu Ogan, Semidang Aji, Lubuk
Batang, Lengkiti, Sinar Peninjauan, Lubuk Raja, Muara Jaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816112'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816112',
            'Peta Ogan Komering Ulu Timur, Atlas Ogan Komering Ulu Timur',
            NULL,
            '912.59816112 Peta Ogan Komering Ulu Timur, Atlas Ogan Komering Ulu Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,"},{"type":"note","text":"Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai"},{"type":"note","text":"Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":20,"raw_title":"912.59816112 Peta Ogan Komering Ulu Timur, Atlas Ogan Komering Ulu Timur"}]'::jsonb,
            20,
            'Begitu juga peta/atlas Martapura, Buay Madang, Belitang, Cempaka, Buay Pemuka Peliung, Madang Suku II, Madang Suku I,
Semendawai Suku III, Belitang II, Belitang III, Bunga Mayang, Buay Madang Timur, Madang Suku III, Semendawai Barat, Semendawai
Timur, Jayapura, Belitang Jaya, Belitang Madang Raya, Belitang Mulya, Buay Pemuka Bangsa Raja.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816113'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816113',
            'Peta Ogan Komering Ulu Selatan, Atlas Ogan Komering Ulu Selatan',
            NULL,
            '912.59816113 Peta Ogan Komering Ulu Selatan, Atlas Ogan Komering Ulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981611' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,"},{"type":"note","text":"Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,"},{"type":"note","text":"Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.59816113 Peta Ogan Komering Ulu Selatan, Atlas Ogan Komering Ulu Selatan"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Muara Dua, Pulau Beringin, Banding Agung, Muara Dua Kisam, Simpang, Buay Sandang Aji, Buay Runjung,
Mekakau Ilir, Buay Pemaca, Kisam Tinggi, Kisam Ilir, Buay Pematang Ribu Ranau Tengah, Warkuk Ranau Selatan, Runjung Agung,
Sungai Are, Sindang Danau, Buana Pemaca, Tiga Dihaji, Buay Rawan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816121'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816121',
            'Peta Pagar Alam, Atlas Pagar Alam',
            NULL,
            '912.59816121 Peta Pagar Alam, Atlas Pagar Alam',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.59816121 Peta Pagar Alam, Atlas Pagar Alam"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Pagar Alam Utara, Pagar Alam Selatan, Dempo Utara, Dempo Selatan, Dempo Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816122'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816122',
            'Peta Lahat, Atlas Lahat',
            NULL,
            '912.59816122 Peta Lahat, Atlas Lahat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,"},{"type":"note","text":"Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi"},{"type":"note","text":"Selatan, Tanjungtebat, Muarapayang, Sukamerindu."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.59816122 Peta Lahat, Atlas Lahat"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Tanjungsakti Pumu, Jarai, Kota Agung, Pulaupinang, Merapi Barat, Lahat, Pajar Bulan, Mulak Ulu, Kikim Selatan,
Kikim Timur, Kikim Tengah, Kikim Barat, Pseksu, Gumay Talang, Pagar Gunung, Merapi Timur, Tanjung Sakti Pumi, Gumay Ulu, Merapi
Selatan, Tanjungtebat, Muarapayang, Sukamerindu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816123'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816123',
            'Peta Empat Lawang, Atlas Empat Lawang',
            NULL,
            '912.59816123 Peta Empat Lawang, Atlas Empat Lawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981612' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap"},{"type":"note","text":"Dalam, Saling, Pendopo Barat."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.59816123 Peta Empat Lawang, Atlas Empat Lawang"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Muara Pinang, Pendopo, Ulu Musi, Tebing Tinggi, Lintang Kanan, Talang Padang, Pasemah Air Keruh, Sikap
Dalam, Saling, Pendopo Barat.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816131'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816131',
            'Peta Lubuk Linggau, Atlas Lubuk Linggau',
            NULL,
            '912.59816131 Peta Lubuk Linggau, Atlas Lubuk Linggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau"},{"type":"note","text":"Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":21,"raw_title":"912.59816131 Peta Lubuk Linggau, Atlas Lubuk Linggau"}]'::jsonb,
            21,
            'Begitu juga peta/atlas Lubuk Linggau Timur I, Lubuk Linggau Barat I, Lubuk Linggau Selatan I, Lubuk Linggau Utara I, Lubuk Linggau
Timur II, Lubuk Linggau Barat II, Lubuk Linggau Selatan II, Lubuk Linggau Utara II.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816132'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816132',
            'Peta Musi Rawas, Atlas Musi Rawas',
            NULL,
            '912.59816132 Peta Musi Rawas, Atlas Musi Rawas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,"},{"type":"note","text":"Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.59816132 Peta Musi Rawas, Atlas Musi Rawas"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Tugumulyo, Muara Lakitan, Muara Kelingi, Jayaloka, Muara Beliti, BTL Ulu Terawas, Selangit, Megang Sakti,
Purwodadi, BTS. Ulu, Tiang Pumpung Kepungut, Sumber Harta, Tuah Negeri, Suka Karya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816133'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816133',
            'Peta Musi Rawas Utara, Atlas Musi Rawas Utara',
            NULL,
            '912.59816133 Peta Musi Rawas Utara, Atlas Musi Rawas Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981613' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.59816133 Peta Musi Rawas Utara, Atlas Musi Rawas Utara"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Rupit, Karang Jaya, Ulu Rawas, Karang Dapo, Rawas Ulu, Nibung, Rawas Ilir.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816141'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816141',
            'Peta Prabumulih, Atlas Prabumulih',
            NULL,
            '912.59816141 Peta Prabumulih, Atlas Prabumulih',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.59816141 Peta Prabumulih, Atlas Prabumulih"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Prabumulih Barat, Prabumulih Timur, Cambai, Rambang Kpk Tengah, Prabumulih Utara, Prabumulih Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816142'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816142',
            'Peta Muara Enim, Atlas Muara Enim',
            NULL,
            '912.59816142 Peta Muara Enim, Atlas Muara Enim',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat"},{"type":"note","text":"Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara"},{"type":"note","text":"Belida."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.59816142 Peta Muara Enim, Atlas Muara Enim"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Tanjung Agung, Muara Enim, Rambang Dangku, Gunung Megang, Gelumbang, Lawang Kidul, Semende Darat
Laut, Semende Darat Tengah, Semende Darat Ulu, Ujan Mas, Lubai, Rambang, Sungai Rotan, Lembak, Benakat, Kelekar, Muara
Belida.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816143'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816143',
            'Peta Penukal Abab Lematang Ilir, Atlas Penukal Abab Lematang Ilir',
            NULL,
            '912.59816143 Peta Penukal Abab Lematang Ilir, Atlas Penukal Abab Lematang Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981614' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":22,"raw_title":"912.59816143 Peta Penukal Abab Lematang Ilir, Atlas Penukal Abab Lematang Ilir"}]'::jsonb,
            22,
            'Begitu juga peta/atlas Talang Ubi, Penukal Utara, Penukal, Abab, Tanah Abang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816161'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816161',
            'Peta Ogan Ilir, Atlas Ogan Ilir',
            NULL,
            '912.59816161 Peta Ogan Ilir, Atlas Ogan Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya"},{"type":"note","text":"Selatan, Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.59816161 Peta Ogan Ilir, Atlas Ogan Ilir"}]'::jsonb,
            23,
            'Begitu juga peta/atlas Muara Kuang, Tanjung Batu, Tanjung Raja, Indralaya, Pemulutan, Rantau Alai, Indralaya Utara, Indralaya
Selatan, Pemulutan Selatan, Pemulutan Barat, Rantau Panjang, Sungai Pinang, Kandis, Rambang Kuang, Lubuk Keliat, Payaraman.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816162'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816162',
            'Peta Palembang, Atlas Palembang',
            NULL,
            '912.59816162 Peta Palembang, Atlas Palembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981616' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning,"},{"type":"note","text":"Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":23,"raw_title":"912.59816162 Peta Palembang, Atlas Palembang"}]'::jsonb,
            23,
            'Begitu juga peta/atlas Ilir Barat II, Seberang Ulu I, Seberang Ulu II, Ilir Barat I, Ilir Timur I, Ilir Timur II, Sukarami, Sako, Kemuning,
Kalidoni, Bukit Kecil, Gandus, Kertapati, Plaju, Alang-alang Lebar, Sematang Borang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816311',
            'Peta Pangkal Pinang, Atlas Pangkal Pinang',
            NULL,
            '912.59816311 Peta Pangkal Pinang, Atlas Pangkal Pinang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816311 Peta Pangkal Pinang, Atlas Pangkal Pinang"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Bukitintan, Taman Sari, Pangkal Balam, Rangkui, Gerunggang, Gabek, Girimaya.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816312',
            'Peta Bangka, Atlas Bangka',
            NULL,
            '912.59816312 Peta Bangka, Atlas Bangka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816312 Peta Bangka, Atlas Bangka"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Sungailiat, Belinyu, Merawang, Mendo Barat, Pemali, Bakam, Riau Silip, Puding Besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816313'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816313',
            'Peta Bangka Barat, Atlas Bangka Barat',
            NULL,
            '912.59816313 Peta Bangka Barat, Atlas Bangka Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981631' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816313 Peta Bangka Barat, Atlas Bangka Barat"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Mentok, Simpang Teritip, Jebus, Kelapa, Tempilang, Parittiga.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816321',
            'Peta Bangka Selatan, Atlas Bangka Selatan',
            NULL,
            '912.59816321 Peta Bangka Selatan, Atlas Bangka Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816321 Peta Bangka Selatan, Atlas Bangka Selatan"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Toboali, Lepar Pongok, Air Gegas, Simpang Rimba, Payung, Tukak Sadai, Pulaubesar, Kepulauan Pongok.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816322',
            'Peta Bangka Tengah, Atlas Bangka Tengah',
            NULL,
            '912.59816322 Peta Bangka Tengah, Atlas Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981632' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816322 Peta Bangka Tengah, Atlas Bangka Tengah"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Koba, Pangkalan Baru, Sungai Selan, Simpang Katis, Namang, Lubuk Besar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816331',
            'Peta Belitung, Atlas Belitung',
            NULL,
            '912.59816331 Peta Belitung, Atlas Belitung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau."}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816331 Peta Belitung, Atlas Belitung"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Tanjung Pandan, Membalong, Selat Nasik, Sijuk, Badau.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '912.59816332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '912.59816332',
            'Peta Belitung Timur, Atlas Belitung Timur',
            NULL,
            '912.59816332 Peta Belitung Timur, Atlas Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '912.5981633' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Representasi Grafis Permukaan Bumi Indonesia, Peta Indonesia, Atlas Indonesia"},{"type":"note","text":"Begitu juga peta/atlas Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak."},{"type":"note","text":"Peta Bengkulu"}]'::jsonb,
            '[{"file":"Kelas 912.598.pdf","page":24,"raw_title":"912.59816332 Peta Belitung Timur, Atlas Belitung Timur"}]'::jsonb,
            24,
            'Begitu juga peta/atlas Manggar, Gantung, Dendang, Kelapa Kampit, Damar, Simpang Renggiang, Simpang Pesak.
Peta Bengkulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981',
            'Geografi Sumatera',
            NULL,
            '915.981 Geografi Sumatera',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":1,"raw_title":"915.981 Geografi Sumatera"}]'::jsonb,
            1,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982',
            'Geografi Jawa',
            NULL,
            '915.982 Geografi Jawa',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":58,"raw_title":"915.982 Geografi Jawa"}]'::jsonb,
            58,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983',
            'Geografi Kalimantan',
            NULL,
            '915.983 Geografi Kalimantan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":102,"raw_title":"915.983 Geografi Kalimantan"}]'::jsonb,
            102,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.984'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.984',
            'Geografi Sulawesi',
            NULL,
            '915.984 Geografi Sulawesi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":123,"raw_title":"915.984 Geografi Sulawesi"}]'::jsonb,
            123,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.985'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.985',
            'Geografi Kepulauan Maluku',
            NULL,
            '915.985 Geografi Kepulauan Maluku',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"exclusion_note","text":"Jangan digunakan untuk geografi Maluku saja; kelaskan di 915.9852"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":152,"raw_title":"915.985 Geografi Kepulauan Maluku"}]'::jsonb,
            152,
            'Jangan digunakan untuk geografi Maluku saja; kelaskan di 915.9852'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.986'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.986',
            'Geografi Kepulauan Nusa Tenggara',
            NULL,
            '915.986 Geografi Kepulauan Nusa Tenggara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":160,"raw_title":"915.986 Geografi Kepulauan Nusa Tenggara"}]'::jsonb,
            160,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [912.5984782 … 915.986] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
