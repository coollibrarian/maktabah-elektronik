-- ====================================================================
-- Maktabah Elektronik — DDC 900–999 Tingkat 5–5 [915.981618 … 915.983412] (Bagian 13 dari 30)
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
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981618'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981618',
            'Geografi Ogan Komering Ilir',
            NULL,
            '915.981618 Geografi Ogan Komering Ilir',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98161' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing,"},{"type":"note","text":"Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam,"},{"type":"note","text":"Pedamaran Timur"},{"type":"note","text":"Perjalanan Wisata di Sumatera Selatan dan Bangka Belitung"},{"type":"note","text":"Perjalanan Wisata di Sumatera Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":43,"raw_title":"915.981618 Geografi Ogan Komering Ilir"}]'::jsonb,
            43,
            'Begitu juga geografi Tanjung Lubuk, Pedamaran, Mesuji, Kayu Agung, Sirah Pulau Padang, Tulung Selapan, Pampangan, Lempuing,
Air Sugihan, Sungai Menang, Jejawi, Cengal, Pangkalan Lampam, Mesuji Makmur, Mesuji Raya, Lempuing Jaya, Teluk Gelam,
Pedamaran Timur
Perjalanan Wisata di Sumatera Selatan dan Bangka Belitung
Perjalanan Wisata di Sumatera Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981631',
            'Geografi Pangkal Pinang dan sekitarnya',
            NULL,
            '915.981631 Geografi Pangkal Pinang dan sekitarnya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bangka, Bangka Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":46,"raw_title":"915.981631 Geografi Pangkal Pinang dan sekitarnya"}]'::jsonb,
            46,
            'Begitu juga geografi Bangka, Bangka Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981632',
            'Geografi Bangka Selatan dan Bangka Tengah',
            NULL,
            '915.981632 Geografi Bangka Selatan dan Bangka Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.981632 Geografi Bangka Selatan dan Bangka Tengah"}]'::jsonb,
            47,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981633',
            'Geografi Belitung dan Belitung Timur',
            NULL,
            '915.981633 Geografi Belitung dan Belitung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98163' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":47,"raw_title":"915.981633 Geografi Belitung dan Belitung Timur"}]'::jsonb,
            47,
            NULL
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981704',
            'Perjalanan Wisata di Bengkulu',
            NULL,
            '915.981704 Perjalanan Wisata di Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9817' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Bengkulu masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":51,"raw_title":"915.981704 Perjalanan Wisata di Bengkulu"}]'::jsonb,
            51,
            'tempat wisata/pariwisata Bengkulu masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981711'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981711',
            'Geografi Bengkulu Utara',
            NULL,
            '915.981711 Geografi Bengkulu Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air"},{"type":"note","text":"Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.981711 Geografi Bengkulu Utara"}]'::jsonb,
            49,
            'Begitu juga geografi Enggano, Kerkap, Arga Makmur, Giri Mulya, Padang Jaya, Lais, Batik Nau, Ketahun, Napal Putih, Putri Hijau, Air
Besi, Air Napal, Hulu Palik, Air Padang, Arma Jaya, Tanjungagung Palik, Ulok Kupai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981712'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981712',
            'Geografi Bengkulu Tengah',
            NULL,
            '915.981712 Geografi Bengkulu Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,"},{"type":"note","text":"Pondok Kelapa, Talang Empat, Bang Haji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.981712 Geografi Bengkulu Tengah"}]'::jsonb,
            49,
            'Begitu juga geografi Karang Tinggi, Pondok Kubang, Merigi Sakti, Merigi Kelindang, Taba Pananjung, Pagar Jati, Pematang Tiga,
Pondok Kelapa, Talang Empat, Bang Haji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981713'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981713',
            'Geografi Mukomuko',
            NULL,
            '915.981713 Geografi Mukomuko',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98171' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,"},{"type":"note","text":"Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.981713 Geografi Mukomuko"}]'::jsonb,
            49,
            'Begitu juga geografi Lubuk Pinang, Kota Mukomuko, Teras Terunjam, Pondok Suguh, Ipuh, Malin Deman, Air Rami, Teramang Jaya,
Selagan Raya, Penarik, XIV Koto, V Koto, Air Majunto, Air Dikit, Sungai Rumbai'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981721'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981721',
            'Geografi Kaur',
            NULL,
            '915.981721 Geografi Kaur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam Tengah,"},{"type":"note","text":"Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":49,"raw_title":"915.981721 Geografi Kaur"}]'::jsonb,
            49,
            'Begitu juga geografi Kinal, Tanjung Kemuning, Kaur Utara, Kaur Tengah, Kaur Selatan, Maje, Nasal, Semidang Gumay, Kelam Tengah,
Luas, Muara Sahung, Tetap, Lungkang Kule, Padang Guci Hilir, Padang Guci Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981722'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981722',
            'Geografi Bengkulu Selatan',
            NULL,
            '915.981722 Geografi Bengkulu Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar"},{"type":"note","text":"Manna"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981722 Geografi Bengkulu Selatan"}]'::jsonb,
            50,
            'Begitu juga geografi Kedurang, Seginim, Pino, Manna, Kota Manna, Pino Raya, Kedurang Ilir, Air Nipis, Ulu Manna, Bunga Mas, Pasar
Manna'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981723'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981723',
            'Geografi Seluma',
            NULL,
            '915.981723 Geografi Seluma',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98172' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma"},{"type":"note","text":"Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981723 Geografi Seluma"}]'::jsonb,
            50,
            'Begitu juga geografi Sukaraja, Seluma, Talo, Semidang Alas, Semidang Alas Maras, Air Periukan, Lubuk Sandi, Seluma Barat, Seluma
Timur, Seluma Utara, Seluma Selatan, Talo Kecil, Ulu Talo, Ilir Talo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981731'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981731',
            'Geografi Kota Bengkulu',
            NULL,
            '915.981731 Geografi Kota Bengkulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,"},{"type":"note","text":"Sungai Serut, Singaran Pati"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981731 Geografi Kota Bengkulu"}]'::jsonb,
            50,
            'Begitu juga geografi Selebar, Gading Cempaka, Teluk Segara, Muara Bangka Hulu, Kampung Melayu, Ratu Agung, Ratu Samban,
Sungai Serut, Singaran Pati'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981732'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981732',
            'Geografi Kepahiang',
            NULL,
            '915.981732 Geografi Kepahiang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981732 Geografi Kepahiang"}]'::jsonb,
            50,
            'Begitu juga geografi Bermani Ilir, Ujan Mas, Tebat Karai, Kepahiang, Merigi, Kebawetan, Seberang Musi, Muara Kemumu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981733'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981733',
            'Geografi Rejang Lebong',
            NULL,
            '915.981733 Geografi Rejang Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup"},{"type":"note","text":"Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981733 Geografi Rejang Lebong"}]'::jsonb,
            50,
            'Begitu juga geografi Kota Padang, Padang Ulak Tanding, Sindang Kelingi, Curup, Bermani Ulu, Selupu Rejang, Curup Utara, Curup
Timur, Curup Selatan, Curup Tengah, Binduriang, Sindang Beliti Ulu, Sindang Dataran, Sindang Beliti Ilir, Bermani Ulu Raya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981734'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981734',
            'Geografi Lebong',
            NULL,
            '915.981734 Geografi Lebong',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98173' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong"},{"type":"note","text":"Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis"},{"type":"note","text":"Perjalanan Wisata di Bengkulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":50,"raw_title":"915.981734 Geografi Lebong"}]'::jsonb,
            50,
            'Begitu juga geografi Lebong Utara, Lebong Atas, Lebong Tengah, Lebong Selatan, Rimbo Pengadang, Topos, Bingin Kuning, Lebong
Sakti, Pelabai, Amen, Uram Jaya, Pinang Belapis
Perjalanan Wisata di Bengkulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981804',
            'Perjalanan Wisata di Lampung',
            NULL,
            '915.981804 Perjalanan Wisata di Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9818' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Lampung masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.981804 Perjalanan Wisata di Lampung"}]'::jsonb,
            55,
            'tempat wisata/pariwisata Lampung masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981811',
            'Geografi Lampung Barat',
            NULL,
            '915.981811 Geografi Lampung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,"},{"type":"note","text":"Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,"},{"type":"note","text":"Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.981811 Geografi Lampung Barat"}]'::jsonb,
            53,
            'Begitu juga geografi Pesisir Selatan, Pesisir Tengah, Pesisir Utara, Balik Bukit, Sumber Jaya, Belalau, Way Tenong, Sekincau, Suoh,
Batu Brak, Sukau, Karya Penggawa, Lemong, Bengkunat, Gedung Surian, Ngambur, Bangkunat Belimbing, Kebun Tebu, Air Hitam,
Pagar Dewa, Batu Ketulis, Lumbok Seminung, Bandar Negeri Suoh, Way Krui, Krui Selatan, Pulaupisang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981812',
            'Geografi Tanggamus',
            NULL,
            '915.981812 Geografi Tanggamus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber"},{"type":"note","text":"Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri"},{"type":"note","text":"Semuong, Air Naningan, Bulok, Klumbayan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.981812 Geografi Tanggamus"}]'::jsonb,
            53,
            'Begitu juga geografi Kota Agung, Talang Padang, Wonosobo, Pulau Panggung, Cukuh Balak, Gading Rejo, Pugung, Semaka, Sumber
Rejo, Ulu Belu, Pematang Sawa, Klumbayan, Kota Agung Barat, Kota Agung Timur, Gisting, Gunung Alip, Limau, Bandar Negeri
Semuong, Air Naningan, Bulok, Klumbayan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981813',
            'Geografi Pringsewu',
            NULL,
            '915.981813 Geografi Pringsewu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98181' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.981813 Geografi Pringsewu"}]'::jsonb,
            53,
            'Begitu juga geografi Pringsewu, Gading Rejo, Ambarawa, Pardasuka, Pagelaran, Banyumas, Adiluwih, Sukoharjo, Pagelaran Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981821',
            'Geografi Lampung Utara',
            NULL,
            '915.981821 Geografi Lampung Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai"},{"type":"note","text":"Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga"},{"type":"note","text":"Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.981821 Geografi Lampung Utara"}]'::jsonb,
            53,
            'Begitu juga geografi Bukit Kemuning, Kotabumi, Sungkai Selatan, Tanjung Raja, Abung Timur, Abung Barat, Abung Selatan, Sungkai
Utara, Kotabumi Utara, Kotabumi Selatan, Abung Tengah, Abung Tinggi, Abung Semuli, Abung Surakarta, Muara Sungkai, Bunga
Mayang, Hulu Sungkai, Sungkai Tengah, Abung Pekurun, Sungkai Jaya, Sungkai Barat, Abung Kunang, Blambangan Pagar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981822',
            'Geografi Way Kanan',
            NULL,
            '915.981822 Geografi Way Kanan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98182' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,"},{"type":"note","text":"Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":53,"raw_title":"915.981822 Geografi Way Kanan"}]'::jsonb,
            53,
            'Begitu juga geografi Blambangan Umpu, Kasui, Banjit, Baradatu, Bahuga, Pakuan Ratu, Negeri Agung, Way Tuba, Rebang Tangkas,
Gunung Labuhan, Negara Batin, Negeri Besar, Buay Bahuga, Bumi Agung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981831',
            'Geografi Lampung Selatan',
            NULL,
            '915.981831 Geografi Lampung Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja"},{"type":"note","text":"Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981831 Geografi Lampung Selatan"}]'::jsonb,
            54,
            'Begitu juga geografi Natar, Tanjung Bintang, Kalianda, Sidomulyo, Katibung, Penengahan, Palas, Jati Agung, Ketapang, Sragi, Raja
Basa, Candipuro, Merbau Mataram, Bakauheni, Tanjung Sari, Way Sulan, Way Panji'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981832',
            'Geografi Pesawaran',
            NULL,
            '915.981832 Geografi Pesawaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga"},{"type":"note","text":"Punduh, Way Khilau"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981832 Geografi Pesawaran"}]'::jsonb,
            54,
            'Begitu juga geografi Gedong Tataan, Negeri Katon, Tegineneng, Way Lima, Padang Cermin, Punduh Pidada, Kedondong, Marga
Punduh, Way Khilau'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981833',
            'Geografi Bandar Lampung',
            NULL,
            '915.981833 Geografi Bandar Lampung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung"},{"type":"note","text":"Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,"},{"type":"note","text":"Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981833 Geografi Bandar Lampung"}]'::jsonb,
            54,
            'Begitu juga geografi Kedaton, Sukarame, TanjungkarangBarat, Panjang, TanjungkarangTimur, Tanjungkarang Pusat, Telukbetung
Selatan, Telukbetung Barat, Telukbetung Utara, Rajabasa, Tanjung Senang, Sukabumi, Kemiling, Labuhan Ratu, Way Halim,
Langkapura, Enggal, Kedamaian, Telukbetung Timur, Bumi Waras'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981834',
            'Geografi Metro',
            NULL,
            '915.981834 Geografi Metro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98183' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981834 Geografi Metro"}]'::jsonb,
            54,
            'Begitu juga geografi Metro Pusat, Metro Utara, Metro Barat, Metro Timur, Metro Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981841',
            'Geografi Lampung Timur',
            NULL,
            '915.981841 Geografi Lampung Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman"},{"type":"note","text":"Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,"},{"type":"note","text":"Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981841 Geografi Lampung Timur"}]'::jsonb,
            54,
            'Begitu juga geografi Sukadana, Labuhan Maringgai, Jabung, Pekalongan, Sekampung, Batanghari, Way Jepara, Purbolinggo, Raman
Utara, Metro Kibang, Marga Tiga, Sekampung Udik, Batanghari Nuban, Bumi Agung, Bandar Sribhawono, Mataram Baru, Melinting,
Gunung Pelindung, Pasir Sakti, Waway Karya, Labuhan Ratu, Braja Selebah, Way Bungur, Marga Sekampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981842',
            'Geografi Lampung Tengah',
            NULL,
            '915.981842 Geografi Lampung Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98184' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman, Rumbia,"},{"type":"note","text":"Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way Pangubuan,"},{"type":"note","text":"Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar Surabaya,"},{"type":"note","text":"Anak Ratu Aji, Putra Rumbia"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":54,"raw_title":"915.981842 Geografi Lampung Tengah"}]'::jsonb,
            54,
            'Begitu juga geografi Kalirejo, Bangun Rejo, Padang Ratu, Gunung Sugih, Trimurjo, Punggur, Terbanggi Besar, Seputih Raman, Rumbia,
Seputih Banyak, Seputih Mataram, Seputih Surabaya, Terusan Nunyai, Bumi Ratu Nuban, Bekri, Seputih Agung, Way Pangubuan,
Bandar Mataram, Pubian, Selagai Lingga, Anak Tuha, Sendang Agung, Kota Gajah, Bumi Nabung, Way Seputih, Bandar Surabaya,
Anak Ratu Aji, Putra Rumbia'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981851',
            'Geografi Tulang Bawang',
            NULL,
            '915.981851 Geografi Tulang Bawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur,"},{"type":"note","text":"Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.981851 Geografi Tulang Bawang"}]'::jsonb,
            55,
            'Begitu juga geografi Menggala, Gedung Aji, Banjar Agung, Gedung Meneng, Rawa Jitu Selatan, Penawar Tama, Rawa Jitu Timur,
Banjar Margo, Rawa Pitu, Penawar Aji, Dente Teladas, Meraksa Aji, Gedung Aji Baru, Banjar Baru, Menggala Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981852',
            'Geografi Tulang Bawang Barat',
            NULL,
            '915.981852 Geografi Tulang Bawang Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu"},{"type":"note","text":"Kibang, Pagar Dewa"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.981852 Geografi Tulang Bawang Barat"}]'::jsonb,
            55,
            'Begitu juga geografi Tulang Bawang Tengah, Tumijajar, Tulang Bawang Udik, Gunung Terang, Gunung Agung, Way Kenanga, Lambu
Kibang, Pagar Dewa'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.981853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.981853',
            'Geografi Mesuji',
            NULL,
            '915.981853 Geografi Mesuji',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98185' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya"},{"type":"note","text":"Perjalanan Wisata di Lampung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":55,"raw_title":"915.981853 Geografi Mesuji"}]'::jsonb,
            55,
            'Begitu juga geografi Mesuji, Mesuji Timur, Rawa Jitu Utara, Way Serdang, Simpang Pematang, Panca Jaya, Tanjung Raya
Perjalanan Wisata di Lampung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982204',
            'Perjalanan Wisata di Jakarta',
            NULL,
            '915.982204 Perjalanan Wisata di Jakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9822' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Daerah Khusus Ibu Kota Jakarta, tempat wisata/pariwisata kawasan Jabodetabek (Jakarta, Bogor, Depok,"},{"type":"note","text":"Tangerang, Bekasi) masuk ke kelas ini"},{"type":"exclusion_note","text":"Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Bogor; kelaskan di 915.98241104 Jangan digunakan untuk tempat"},{"type":"note","text":"wisata/pariwisata Kota Bogor; kelaskan di 915.98241204 Jangan digunakan untuk tempat wisata/pariwisata Kota Depok; kelaskan di"},{"type":"exclusion_note","text":"915.98241304 Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Tangerang; kelaskan di 915.98232104 Jangan digunakan"},{"type":"note","text":"untuk tempat wisata/pariwisata Kota Tangerang; kelaskan di 915.98232204 Jangan digunakan untuk tempat wisata/pariwisata"},{"type":"note","text":"Kabupaten Bekasi; kelaskan di 915.98242104 Jangan digunakan untuk tempat wisata/pariwisata Kota Bekasi; kelaskan di"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":59,"raw_title":"915.982204 Perjalanan Wisata di Jakarta"}]'::jsonb,
            59,
            'tempat wisata/pariwisata Daerah Khusus Ibu Kota Jakarta, tempat wisata/pariwisata kawasan Jabodetabek (Jakarta, Bogor, Depok,
Tangerang, Bekasi) masuk ke kelas ini
Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Bogor; kelaskan di 915.98241104 Jangan digunakan untuk tempat
wisata/pariwisata Kota Bogor; kelaskan di 915.98241204 Jangan digunakan untuk tempat wisata/pariwisata Kota Depok; kelaskan di
915.98241304 Jangan digunakan untuk tempat wisata/pariwisata Kabupaten Tangerang; kelaskan di 915.98232104 Jangan digunakan
untuk tempat wisata/pariwisata Kota Tangerang; kelaskan di 915.98232204 Jangan digunakan untuk tempat wisata/pariwisata
Kabupaten Bekasi; kelaskan di 915.98242104 Jangan digunakan untuk tempat wisata/pariwisata Kota Bekasi; kelaskan di'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982304'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982304',
            'Perjalanan Wisata di Banten',
            NULL,
            '915.982304 Perjalanan Wisata di Banten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9823' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Banten masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.982304 Perjalanan Wisata di Banten"}]'::jsonb,
            62,
            'tempat wisata/pariwisata Banten masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982311'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982311',
            'Geografi Pandeglang',
            NULL,
            '915.982311 Geografi Pandeglang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung,"},{"type":"note","text":"Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang"},{"type":"note","text":"Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.982311 Geografi Pandeglang"}]'::jsonb,
            61,
            'Begitu juga geografi Sumur, Cimanggu, Cibaliung, Cikeusik, Cigeulis, Panimbang, Angsana, Munjul, Pagelaran, Bojong, Picung,
Labuan, Menes, Saketi, Cipeucang, Jiput, Mandalawangi, Cimanuk, Kaduhejo, Banjar, Pandeglang, Cadasari, Cisata, Patia, Karang
Tanjung, Cikedal, Cibitung, Carita, Sukaresmi, Mekarjaya, Sindangresmi, Pulosari, Koroncong, Majasari, Sobang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982312'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982312',
            'Geografi Lebak',
            NULL,
            '915.982312 Geografi Lebak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98231' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,"},{"type":"note","text":"Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,"},{"type":"note","text":"Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.982312 Geografi Lebak"}]'::jsonb,
            61,
            'Begitu juga geografi Malingping, Panggarangan, Bayah, Cipanas, Muncang, Leuwidamar, Bojongmanik, Gunungkencana, Banjarsari,
Cileles, Cimarga, Sajira, Maja, Rangkasbitung, Warunggunung, Cijaku, Cikulur, Cibadak, Cibeber, Cilograng, Wanasalam, Sobang,
Curug bitung, Kalanganyar, Lebakgedong, Cihara, Cirinten, Cigemlong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982321'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982321',
            'Geografi Kabupaten Tangerang',
            NULL,
            '915.982321 Geografi Kabupaten Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,"},{"type":"note","text":"Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang"},{"type":"note","text":"Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.982321 Geografi Kabupaten Tangerang"}]'::jsonb,
            61,
            'Begitu juga geografi Balaraja, Jayanti, Tigaraksa, Jambe, Cisoka, Kresek, Kronjo, Mauk, Kemiri, Sukadiri, Rajeg, Pasar Kemis,
Teluknaga, Kosambi, Pakuhaji, Sepatan, Curug, Cikupa, Panongan, Legok, Pagedangan, Cisauk, Sukamulya, Kelapa Dua, Sindang
Jaya, Sepatan Timur, Solear, Gunung Kaler, Mekar Baru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982322'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982322',
            'Geografi Kota Tangerang',
            NULL,
            '915.982322 Geografi Kota Tangerang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,"},{"type":"note","text":"Karang Tengah, Larangan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.982322 Geografi Kota Tangerang"}]'::jsonb,
            61,
            'Begitu juga geografi Tangerang, Jatiuwung, Batuceper, Benda, Cipondoh, Ciledug, Karawaci, Periuk, Cibodas, Neglasari, Pinang,
Karang Tengah, Larangan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982323'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982323',
            'Geografi Tangerang Selatan',
            NULL,
            '915.982323 Geografi Tangerang Selatan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98232' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":61,"raw_title":"915.982323 Geografi Tangerang Selatan"}]'::jsonb,
            61,
            'Begitu juga geografi Serpong, Serpong Utara, Pondok Aren, Ciputat, Ciputat Timur, Pamulang, Setu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982331'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982331',
            'Geografi Kabupaten Serang',
            NULL,
            '915.982331 Geografi Kabupaten Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,"},{"type":"note","text":"Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,"},{"type":"note","text":"Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.982331 Geografi Kabupaten Serang"}]'::jsonb,
            62,
            'Begitu juga geografi Kramatwatu, Waringinkurung, Bojonegara, Pulo Ampel, Ciruas, Kragilan, Pontang, Tirtayasa, Tanara, Cikande,
Kibin, Carenang, Binuang, Petir, Tunjung Teja, Baros, Cikeusal, Pamarayan, Kopo, Jawilan, Ciomas, Pabuaran, Padarincang, Anyar,
Cinangka, Mancak, Gunung Sari, Bandung, Lebak Wangi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982332'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982332',
            'Geografi Kota Serang',
            NULL,
            '915.982332 Geografi Kota Serang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.982332 Geografi Kota Serang"}]'::jsonb,
            62,
            'Begitu juga geografi Serang, Kasamen, Walantaka, Curug, Cipucuk Jaya, Taktakan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982333'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982333',
            'Geografi Cilegon',
            NULL,
            '915.982333 Geografi Cilegon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98233' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil"},{"type":"note","text":"Perjalanan Wisata di Banten"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":62,"raw_title":"915.982333 Geografi Cilegon"}]'::jsonb,
            62,
            'Begitu juga geografi Cibeber, Cilegon, Pulomerak, Ciwandan, Jombang, Gerogol, Purwakarta, Citangkil
Perjalanan Wisata di Banten'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982404',
            'Perjalanan Wisata di Jawa Barat',
            NULL,
            '915.982404 Perjalanan Wisata di Jawa Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9824' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Jawa Barat masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":69,"raw_title":"915.982404 Perjalanan Wisata di Jawa Barat"}]'::jsonb,
            69,
            'Tempat wisata/pariwisata Jawa Barat masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982411',
            'Geografi Kabupaten Bogor',
            NULL,
            '915.982411 Geografi Kabupaten Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,"},{"type":"note","text":"Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,"},{"type":"note","text":"Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,"},{"type":"note","text":"Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982411 Geografi Kabupaten Bogor"}]'::jsonb,
            64,
            'Begitu juga geografi Cibinong, Gunung Putri, Citeureup, Sukaraja, Babakan Madang, Jonggol, Cileungsi, Cariu, Sukamakmur, Parung,
Gunung Sindur, Kemang, Bojong Gede, Leuwiliang, Ciampea, Cibungbulang, Pamijahan, Rumpin, Jasinga, Parung Panjang,
Nanggung, Cigudeg, Tenjo, Ciawi, Cisarua, Megamendung, Caringin, Cijeruk, Ciomas, Dramaga, Tamansari, Klapanunggal, Ciseeng,
Ranca Bungur, Sukajaya, Tanjungsari, Tajurhalang, Cigombong, Leuwisadeng, Tenjolaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982412',
            'Geografi Kota Bogor',
            NULL,
            '915.982412 Geografi Kota Bogor',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982412 Geografi Kota Bogor"}]'::jsonb,
            64,
            'Begitu juga geografi Bogor Selatan, Bogor Timur, Bogor Tengah, Bogor Barat, Bogor Utara, Tanah Sareal'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982413'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982413',
            'Geografi Depok',
            NULL,
            '915.982413 Geografi Depok',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982413 Geografi Depok"}]'::jsonb,
            64,
            'Begitu juga geografi Pancoran Mas, Cimanggis, Sawangan, Limo, Sukmajaya, Beji, Cipayung, Cilodong, Cinere, Tapos, Bojongsari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982414'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982414',
            'Geografi Kabupaten Sukabumi',
            NULL,
            '915.982414 Geografi Kabupaten Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung"},{"type":"note","text":"Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,"},{"type":"note","text":"Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,"},{"type":"note","text":"Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug"},{"type":"note","text":"Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982414 Geografi Kabupaten Sukabumi"}]'::jsonb,
            64,
            'Begitu juga geografi Pelabuhan Ratu, Simpenan, Cikakak, Bantar Gadung, Cisolok, Cikidang, Lengkong, Jampang Tengah, Warung
Kiara, Cikembar, Cibadak, Nagrak, Parung Kuda, Bojong Genteng, Parakan Salak, Cicurug, Cidahu, Kalapa Nunggal, Kabandungan,
Waluran, Jampang Kulon, Ciemas, Kalibunder, Surade, Cibitung, Ciracap, Gunung Guruh, Cicantayan, Cisaat, Kadudampit, Caringin,
Sukabumi, Sukaraja, Kebon Pedes, Cireunghas, Sukalarang, Pabuaran, Purabaya, Nyalindung, Geger Bitung, Sagaranten, Curug
Kembar, Cidolog, Cidadap, Tegalbuleud, Cimanggu, Ciambar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982415'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982415',
            'Geografi Kota Sukabumi',
            NULL,
            '915.982415 Geografi Kota Sukabumi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982415 Geografi Kota Sukabumi"}]'::jsonb,
            64,
            'Begitu juga geografi Gunung Puyuh, Cikole, Citamiang, Warudoyong, Baros, Lembursitu, Cibeureum'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982416'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982416',
            'Geografi Cianjur',
            NULL,
            '915.982416 Geografi Cianjur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98241' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,"},{"type":"note","text":"Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,"},{"type":"note","text":"Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":64,"raw_title":"915.982416 Geografi Cianjur"}]'::jsonb,
            64,
            'Begitu juga geografi Cianjur, Warungkondang, Cibeber, Cilaku, Ciranjang, Bojongpicung, Karangtengah, Mande, Sukaluyu, Pacet,
Cugenang, Cikalongkulon, Sukaresmi, Sukanagara, Campaka, Takokak, Kadupandak, Pagelaran, Tanggeung, Cibinong,
Sindangbarang, Agrabinta, Cidaun, Naringgul, Campakamulya, Cikadu, Gekbrong, Cipanas, Cijati, Leles, Haurwangi, Pasirkuda'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982421'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982421',
            'Geografi Kabupaten Bekasi',
            NULL,
            '915.982421 Geografi Kabupaten Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat, Cikarang"},{"type":"note","text":"Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong, Setu,"},{"type":"note","text":"Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.982421 Geografi Kabupaten Bekasi"}]'::jsonb,
            65,
            'Begitu juga geografi Tarumajaya, Babelan, Sukawangi, Tambelang, Tambun Utara, Tambun Selatan, Cibitung, Cikarang Barat, Cikarang
Utara, Karang Bahagia, Cikarang Timur, Kedung Waringin, Pebayuran, Sukakarya, Sukatani, Cabangbungin, Muaragembong, Setu,
Cikarang Selatan, Cikarang Pusat, Serang Baru, Cibarusah, Bojongmangu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982422'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982422',
            'Geografi Kota Bekasi',
            NULL,
            '915.982422 Geografi Kota Bekasi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok"},{"type":"note","text":"Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.982422 Geografi Kota Bekasi"}]'::jsonb,
            65,
            'Begitu juga geografi Bekasi Timur, Bekasi Barat, Bekasi Utara, Bekasi Selatan, Rawa Lumbu, Medan Satria, Bantar Gebang, Pondok
Gede, Jatiasih, Jati Sempurna, Mustika Jaya, Pondok Melati'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982423'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982423',
            'Geografi Karawang',
            NULL,
            '915.982423 Geografi Karawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya, Tirtajaya,"},{"type":"note","text":"Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang, Tempuran,"},{"type":"note","text":"Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari, Cilebar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.982423 Geografi Karawang"}]'::jsonb,
            65,
            'Begitu juga geografi Karawang Barat, Pangkalan, Teluk jambe Timur, Ciampel, Klari, Rengasdengklok, Kutawaluya, Batujaya, Tirtajaya,
Pedes, Cibuaya, Pakisjaya, Cikampek, Jatisari, Cilamaya Wetan, Tirtamulya, Telagasari, Rawamerta, Lemahabang, Tempuran,
Majalaya, Jayakerta, Cilamaya Kulon, Banyusari, Kota Baru, Karawang Timur, Telukjambe Barat, Tegalwaru, Purwasari, Cilebar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982425'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982425',
            'Geografi Subang',
            NULL,
            '915.982425 Geografi Subang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98242' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,"},{"type":"note","text":"Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,"},{"type":"note","text":"Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":65,"raw_title":"915.982425 Geografi Subang"}]'::jsonb,
            65,
            'Begitu juga geografi Sagalaherang, Cisalak, Subang, Kalijati, Pabuaran, Purwadadi, Pagaden, Binong, Ciasem, Pusakanagara,
Pamanukan, Jalancagak, Blanakan, Tanjungsiang, Compreng, Patokbeusi, Cibogo, Cipunagara, Cijambe, Cipeunduey, Legonkulon,
Cikaum, Serangpanjang, Sukasari, Tambakdahan, Kasomalang, Dawuan, Pagaden Barat, Ciater, Pusakajaya'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982431'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982431',
            'Geografi Kabupaten Bandung',
            NULL,
            '915.982431 Geografi Kabupaten Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,"},{"type":"note","text":"Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,"},{"type":"note","text":"Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.982431 Geografi Kabupaten Bandung"}]'::jsonb,
            66,
            'Begitu juga geografi Cileunyi, Cimenyan, Cilengkrang, Bojongsoang, Margahayu, Margaasih, Katapang, Dayeuhkolot, Banjaran,
Pameungpeuk, Pangalengan, Arjasari, Cimaung, Cicalengka, Nagreg, Cikancung, Rancaekek, Ciparay, Pacet, Kertasari, Baleendah,
Majalaya, Solokanjeruk, Paseh, Ibun, Soreang, Pasirjambu, Ciwidey, Rancabali, Cangkuang, Kutawaringin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982432'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982432',
            'Geografi Kota Bandung',
            NULL,
            '915.982432 Geografi Kota Bandung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan, Astana"},{"type":"note","text":"Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler, Sumur"},{"type":"note","text":"Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,"},{"type":"note","text":"Mandalajati"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.982432 Geografi Kota Bandung"}]'::jsonb,
            66,
            'Begitu juga geografi Sukasari, Coblong, Babakan Ciparay, Bojongloa Kaler, Andir, Cicendo, Sukajadi, Cidadap, Bandung Wetan, Astana
Anyar, Regol, Batununggal, Lengkong, Cibeunying Kidul, Bandung Kulon, Kiaracondong, Bojongloa Kidul, Cibeunying Kaler, Sumur
Bandung, Antapani, Bandung Kidul, Buahbatu, Rancasari, Arcamanik, Cibiru, Ujung Berung, Gedebage, Panyileukan, Cinambo,
Mandalajati'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982433'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982433',
            'Geografi Bandung Barat',
            NULL,
            '915.982433 Geografi Bandung Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,"},{"type":"note","text":"Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.982433 Geografi Bandung Barat"}]'::jsonb,
            66,
            'Begitu juga geografi Lembang, Parongpong, Cisarua, Cikalongwetan, Cipeundeuy, Ngamprah, Cipatat, Padalarang, Batujajar,
Cihampelas, Cililin, Cipongkor, Rongga, Sindangkerta, Gununghalu, Saguling'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982434'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982434',
            'Geografi Cimahi',
            NULL,
            '915.982434 Geografi Cimahi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98243' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cimahi Selatan, Cimahi Tengah, Cimahi Utara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.982434 Geografi Cimahi"}]'::jsonb,
            66,
            'Begitu juga geografi Cimahi Selatan, Cimahi Tengah, Cimahi Utara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982441'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982441',
            'Geografi Garut',
            NULL,
            '915.982441 Geografi Garut',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi, Leles,"},{"type":"note","text":"Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu, Cisurupan,"},{"type":"note","text":"Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,"},{"type":"note","text":"Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":66,"raw_title":"915.982441 Geografi Garut"}]'::jsonb,
            66,
            'Begitu juga geografi Garut Kota, Karangpawitan, Wanaraja, Tarogong Kaler, Tarogong Kidul, Banyuresmi, Samarang, Pasirwangi, Leles,
Kadungora, Leuwigoong, Cibatu, Kersamanah, Malangbong, Sukawening, Karangtengah, Bayongbong, Cigedug, Cilawu, Cisurupan,
Sukaresmi, Cikajang, Banjarwangi, Singajaya, Cihurip, Peundeuy, Pameungpeuk, Cisompet, Cibalong, Cikelet, Bungbulang,
Mekarmukti, Pakenjeng, Pamulihan, Cisewu, Caringin, Talegong, Bl. Limbangan, Selaawi, Cibiuk, Pangatikan, Sucinaraja'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982442'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982442',
            'Geografi Banjar',
            NULL,
            '915.982442 Geografi Banjar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Banjar, Pataruman, Purwaharja, Langen Sari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982442 Geografi Banjar"}]'::jsonb,
            67,
            'Begitu juga geografi Banjar, Pataruman, Purwaharja, Langen Sari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982443'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982443',
            'Geografi Ciamis',
            NULL,
            '915.982443 Geografi Ciamis',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,"},{"type":"note","text":"Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,"},{"type":"note","text":"Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982443 Geografi Ciamis"}]'::jsonb,
            67,
            'Begitu juga geografi Ciamis, Cikoneng, Cijeungjing, Sadananya, Cidolog, Cihaurbeuti, Panumbangan, Panjalu, Kawali, Panawangan,
Pangandaran, Cipaku, Jatinagara, Rajadesa, Sukadana, Rancah, Tambaksari, Lakbok, Banjarsari, Pamarican, Cimaragas, Cisaga,
Sindangkasih, Baregbeg, Sukamantri, Lumbung, Purwadadi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982444'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982444',
            'Geografi Sumedang',
            NULL,
            '915.982444 Geografi Sumedang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,"},{"type":"note","text":"Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,"},{"type":"note","text":"Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982444 Geografi Sumedang"}]'::jsonb,
            67,
            'Begitu juga geografi Wado, Jatinunggal, Darmaraja, Cibugel, Cisitu, Situraja, Conggeang, Paseh, Surian, Buahdua, Tanjungsari,
Sukasari, Pamulihan, Cimanggung, Jatinangor, Rancakalong, Sumedang Selatan, Sumedang Utara, Ganeas, Tanjungkerta,
Tanjungmedar, Cimalaka, Cisarua, Tomo, Ujungjaya, Jatigede.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982445'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982445',
            'Geografi Kabupaten Tasikmalaya',
            NULL,
            '915.982445 Geografi Kabupaten Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,"},{"type":"note","text":"Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,"},{"type":"note","text":"Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,"},{"type":"note","text":"Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982445 Geografi Kabupaten Tasikmalaya"}]'::jsonb,
            67,
            'Begitu juga geografi Cipatujah, Karangnunggal, Cikalong, Panca Tengah, Cikatomas, Cibalong, Parungponteng, Bantarkalong,
Bojongasih, Culamega, Bojonggambir, Sodonghilir, Taraju, Salawu, Puspahiang, Tanjungjaya, Sukaraja, Salopa, Jatiwaras, Cineam,
Karang Jaya, Manonjaya, Gunung Tanjung, Singaparna, Mangunreja, Sukarame, Cigalontang, Leuwisari, Padakembang, Sariwangi,
Sukaratu, Cisayong, Sukahening, Rajapolah, Jamanis, Ciawi, Kadipaten, Pagerageung, Sukaresik'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982446'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982446',
            'Geografi Kota Tasikmalaya',
            NULL,
            '915.982446 Geografi Kota Tasikmalaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982446 Geografi Kota Tasikmalaya"}]'::jsonb,
            67,
            'Begitu juga geografi Cihideung, Cipedes, Tawang, Indihiang, Kawalu, Cibeureum, Tamansari, Mangkubumi, Bungursari, Purbaratu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982447'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982447',
            'Geografi Pangandaran',
            NULL,
            '915.982447 Geografi Pangandaran',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98244' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang,"},{"type":"note","text":"Cigugur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":67,"raw_title":"915.982447 Geografi Pangandaran"}]'::jsonb,
            67,
            'Begitu juga geografi Sidamulih, Parigi, Pangandaran, Padaherang, Mangunjaya, Langkaplancar, Kalipucang, Cimerak, Cijulang,
Cigugur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982451'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982451',
            'Geografi Kabupaten Cirebon',
            NULL,
            '915.982451 Geografi Kabupaten Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,"},{"type":"note","text":"Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,"},{"type":"note","text":"Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,"},{"type":"note","text":"Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.982451 Geografi Kabupaten Cirebon"}]'::jsonb,
            68,
            'Begitu juga geografi Waled, Ciledug, Losari, Pabedilan, Babakan, Karangsembung, Lemahabang, Susukan Lebak, Sedong,
Astanajapura, Pangenan, Mundu, Beber, Talun, Sumber, Dukupuntang, Palimanan, Plumbon, Weru, Kedawung, Gunung Jati,
Kapetakan, Klangenan, Arjawinangun, Panguragan, Ciwaringin, Susukan, Gegesik, Kaliwedi, Gebang, Depok, Pasaleman, Pabuaran,
Karangwareng, Tengah Tani, Plered, Gempol, Greged, Suranenggala, Jamblang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982452'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982452',
            'Geografi Kota Cirebon',
            NULL,
            '915.982452 Geografi Kota Cirebon',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.982452 Geografi Kota Cirebon"}]'::jsonb,
            68,
            'Begitu juga geografi Kejaksan, Lemah Wungkuk, Harjamukti, Pekalipan, Kesambi'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982453'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982453',
            'Geografi Indramayu',
            NULL,
            '915.982453 Geografi Indramayu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,"},{"type":"note","text":"Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,"},{"type":"note","text":"Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.982453 Geografi Indramayu"}]'::jsonb,
            68,
            'Begitu juga geografi Haurgeulis, Kroya, Gabuswetan, Cikedung, Lelea, Bangodua, Widasari, Kertasemaya, Krangkeng, Karangampel,
Juntinyuat, Sliyeg, Jatibarang, Balongan, Indramayu, Sindang, Cantigi, Lohbener, Arahan, Losarang, Kandanghaur, Bongas, Anjatan,
Sukra, Gantar, Trisi, Sukagumiwang, Kedokan Bunder, Pasekan, Tukdana, Patrol'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982454'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982454',
            'Geografi Kuningan',
            NULL,
            '915.982454 Geografi Kuningan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang,"},{"type":"note","text":"Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang,"},{"type":"note","text":"Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.982454 Geografi Kuningan"}]'::jsonb,
            68,
            'Begitu juga geografi Kadugede, Ciniru, Subang, Ciwaru, Cibingbin, Luragung, Lebakwangi, Garawangi, Kuningan, Ciawigebang,
Cidahu, Jalaksana, Cilimus, Mandirancan, Selajambe, Kramatmulya, Darma, Cigugur, Pasawahan, Nusaherang, Cipicung, Pancalang,
Japara, Cimahi, Cilebak, Hantara, Kalimanggis, Cibeureum, Karang Kancana, Maleber, Sindang Agung, Cigandamekar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982455'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982455',
            'Geografi Majalengka',
            NULL,
            '915.982455 Geografi Majalengka',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98245' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,"},{"type":"note","text":"Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,"},{"type":"note","text":"Cingambul, Kasokandel, Sindang, Malausma"},{"type":"note","text":"Perjalanan Wisata di Jawa Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":68,"raw_title":"915.982455 Geografi Majalengka"}]'::jsonb,
            68,
            'Begitu juga geografi Lemahsugih, Bantarujeg, Cikijing, Talaga, Argapura, Maja, Majalengka, Sukahaji, Rajagaluh, Leuwimunding,
Jatiwangi, Dawuan, Kadipaten, Kertajati, Jatitujuh, Ligung, Sumberjaya, Panyingkiran, Palasah, Cigasong, Sindangwangi, Banjaran,
Cingambul, Kasokandel, Sindang, Malausma
Perjalanan Wisata di Jawa Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982604'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982604',
            'Perjalanan Wisata di Jawa Tengah',
            NULL,
            '915.982604 Perjalanan Wisata di Jawa Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9826' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Tempat wisata/pariwisata Jawa Tengah masuk ke kelas ini."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.982604 Perjalanan Wisata di Jawa Tengah"}]'::jsonb,
            80,
            'Tempat wisata/pariwisata Jawa Tengah masuk ke kelas ini.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982611'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982611',
            'Geografi Kabupaten Tegal',
            NULL,
            '915.982611 Geografi Kabupaten Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,"},{"type":"note","text":"Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":74,"raw_title":"915.982611 Geografi Kabupaten Tegal"}]'::jsonb,
            74,
            'Begitu juga geografi Margasari, Bumijawa, Bojong, Balapulang, Pagerbarang, Lebaksiu, Jatinegara, Kedungbanteng, Pangkah, Slawi,
Adiwerna, Talang, Dukuhturi, Tarub, Kramat, Suradadi, Warureja, Dukuhwaru.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982612'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982612',
            'Geografi Kota Tegal',
            NULL,
            '915.982612 Geografi Kota Tegal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tegal Barat, Tegal Timur, Tegal Selatan, Margadana."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982612 Geografi Kota Tegal"}]'::jsonb,
            75,
            'Begitu juga geografi Tegal Barat, Tegal Timur, Tegal Selatan, Margadana.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982613'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982613',
            'Geografi Brebes',
            NULL,
            '915.982613 Geografi Brebes',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,"},{"type":"note","text":"Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982613 Geografi Brebes"}]'::jsonb,
            75,
            'Begitu juga geografi Salem, Bantarkawung, Bumiayu, Paguyangan, Sirampog, Tonjong, Jatibarang, Wanasari, Brebes, Songgom,
Kersana, Losari, Tanjung, Bulakamba, Larangan, Ketanggungan, Banjarharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982614'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982614',
            'Geografi Pemalang',
            NULL,
            '915.982614 Geografi Pemalang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98261' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,"},{"type":"note","text":"Ampelgading, Comal, Ulujami, Warungpring."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982614 Geografi Pemalang"}]'::jsonb,
            75,
            'Begitu juga geografi Moga, Pulosari, Belik, Watukumpul, Bodeh, Bantarbolang, Randudongkal, Pemalang, Taman, Petarukan,
Ampelgading, Comal, Ulujami, Warungpring.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982621'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982621',
            'Geografi Banyumas',
            NULL,
            '915.982621 Geografi Banyumas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor, Banyumas,"},{"type":"note","text":"Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung Banteng,"},{"type":"note","text":"Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982621 Geografi Banyumas"}]'::jsonb,
            75,
            'Begitu juga geografi Lumbir, Wangon, Jatilawang, Rawalo, Kebasen, Kemranjen, Sumpiuh, Tambak, Somagede, Kalibagor, Banyumas,
Purwojati, Ajibarang, Gumelar, Pekuncen, Cilongok, Karang Lewas, Sokaraja, Kembaran, Sumbang, Baturaden, Kedung Banteng,
Purwokerto Selatan, Purwokerto Barat, Purwokerto Timur, Purwokerto Utara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982622'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982622',
            'Geografi Cilacap',
            NULL,
            '915.982622 Geografi Cilacap',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten, Gandrungmangu,"},{"type":"note","text":"Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari, Cilacap Selatan,"},{"type":"note","text":"Cilacap Tengah, Cilacap Utara, Kampung Laut."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982622 Geografi Cilacap"}]'::jsonb,
            75,
            'Begitu juga geografi Kedungreja, Kesugihan, Adipala, Binangun, Nusawungu, Kroya, Maos, Jeruklegi, Kawunganten, Gandrungmangu,
Sidareja, Karangpucung, Cimanggu, Majenang, Wanareja, Dayeuhluhur, Sampang, Cipari, Patimuan, Bantarsari, Cilacap Selatan,
Cilacap Tengah, Cilacap Utara, Kampung Laut.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982623'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982623',
            'Geografi Purbalingga',
            NULL,
            '915.982623 Geografi Purbalingga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98262' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah, Kutasari, Mrebet, Bobotsari, Karangreja,"},{"type":"note","text":"Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":75,"raw_title":"915.982623 Geografi Purbalingga"}]'::jsonb,
            75,
            'Begitu juga geografi Kemangkon, Bukateja, Kejobong, Kaligondang, Purbalingga, Kalimanah, Kutasari, Mrebet, Bobotsari, Karangreja,
Karanganyar, Karangmoncol, Rembang, Bojongsari, Padamara, Pengadegan, Karangjambu, Kertanegara.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982631'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982631',
            'Geografi Batang',
            NULL,
            '915.982631 Geografi Batang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,"},{"type":"note","text":"Kandeman, Pencalungan, Banyuputih."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982631 Geografi Batang"}]'::jsonb,
            76,
            'Begitu juga geografi Wonotunggal, Bandar, Blado, Reban, Bawang, Tersono, Gringsing, Limpung, Subah, Tulis, Batang, Warungasem,
Kandeman, Pencalungan, Banyuputih.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982632'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982632',
            'Geografi Kabupaten Pekalongan',
            NULL,
            '915.982632 Geografi Kabupaten Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,"},{"type":"note","text":"Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982632 Geografi Kabupaten Pekalongan"}]'::jsonb,
            76,
            'Begitu juga geografi Kandangserang, Paninggaran, Lebakbarang, Petungkriyono, Talun, Doro, Karanganyar, Kajen, Kesesi, Sragi,
Bojong, Wonopringgo, Kedungwuni, Buaran, Tirto, Wiradesa, Siwalan, Karangdadap, Wonokerto.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982633'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982633',
            'Geografi Kota Pekalongan',
            NULL,
            '915.982633 Geografi Kota Pekalongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982633 Geografi Kota Pekalongan"}]'::jsonb,
            76,
            'Begitu juga geografi Pekalongan Barat, Pekalongan Timur, Pekalongan Utara, Pekalongan Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982634'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982634',
            'Geografi Kendal',
            NULL,
            '915.982634 Geografi Kendal',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,"},{"type":"note","text":"Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982634 Geografi Kendal"}]'::jsonb,
            76,
            'Begitu juga geografi Plantungan, Pageruyung, Sukorejo, Patean, Singorojo, Limbangan, Boja, Kaliwungu, Brangsong, Pegandon,
Gemuh, Weleri, Cepiring, Patebon, Kendal, Rowosari, Kangkung, Ringinarum, Ngampel, Kaliwungu Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982635'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982635',
            'Geografi Banjarnegara',
            NULL,
            '915.982635 Geografi Banjarnegara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98263' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara, Banjarmangu,"},{"type":"note","text":"Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum, Pagedongan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982635 Geografi Banjarnegara"}]'::jsonb,
            76,
            'Begitu juga geografi Susukan, Purworejo Klampok, Mandiraja, Purwonegoro, Bawang, Banjarnegara, Sigaluh, Madukara, Banjarmangu,
Wanadadi, Rakit, Punggelan, Karangkobar, Pagentan, Pejawaran, Batur, Wanayasa, Kalibening, Pandanarum, Pagedongan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982641'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982641',
            'Geografi Purworejo',
            NULL,
            '915.982641 Geografi Purworejo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh,"},{"type":"note","text":"Kemiri, Bruno, Gebang, Loano, Bener."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":76,"raw_title":"915.982641 Geografi Purworejo"}]'::jsonb,
            76,
            'Begitu juga geografi Grabag, Ngombol, Purwodadi, Bagelen, Kaligesing, Purworejo, Banyu Urip, Bayan, Kutoarjo, Butuh, Pituruh,
Kemiri, Bruno, Gebang, Loano, Bener.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982642'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982642',
            'Geografi Kebumen',
            NULL,
            '915.982642 Geografi Kebumen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian,"},{"type":"note","text":"Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo,"},{"type":"note","text":"Padureso, Poncowarno, Karangsambung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982642 Geografi Kebumen"}]'::jsonb,
            77,
            'Begitu juga geografi Ayah, Buayan, Puring, Petanahan, Klirong, Buluspesantren, Ambal, Mirit, Prembun, Kutowinangun, Alian,
Kebumen, Pejagoan, Sruweng, Adimulyo, Kuwarasan, Rowokele, Sempor, Gombong, Karanganyar, Karanggayam, Sadang, Bonorowo,
Padureso, Poncowarno, Karangsambung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982643'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982643',
            'Geografi Wonosobo',
            NULL,
            '915.982643 Geografi Wonosobo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,"},{"type":"note","text":"Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982643 Geografi Wonosobo"}]'::jsonb,
            77,
            'Begitu juga geografi Wadaslintang, Kepil, Sapuran, Kaliwiro, Leksono, Selomerto, Kalikajar, Kertek, Wonosobo, Watumalang,
Mojotengah, Garung, Kejajar, Sukoharjo, Kalibawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982644'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982644',
            'Geografi Kabupaten Magelang',
            NULL,
            '915.982644 Geografi Kabupaten Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,"},{"type":"note","text":"Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982644 Geografi Kabupaten Magelang"}]'::jsonb,
            77,
            'Begitu juga geografi Salaman, Borobudur, Ngluwar, Salam, Srumbung, Dukun, Sawangan, Muntilan, Mungkid, Mertoyudan, Tempuran,
Kajoran, Kaliangkrik, Bandongan, Candimulyo, Pakis, Ngablak, Grabag, Tegalrejo, Secang, Windusari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982645'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982645',
            'Geografi Kota Magelang',
            NULL,
            '915.982645 Geografi Kota Magelang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98264' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Magelang Selatan, Magelang Utara, Magelang Tengah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982645 Geografi Kota Magelang"}]'::jsonb,
            77,
            'Begitu juga geografi Magelang Selatan, Magelang Utara, Magelang Tengah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982651'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982651',
            'Geografi Kabupaten Semarang',
            NULL,
            '915.982651 Geografi Kabupaten Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,"},{"type":"note","text":"Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982651 Geografi Kabupaten Semarang"}]'::jsonb,
            77,
            'Begitu juga geografi Getasan, Tengaran, Susukan, Suruh, Pabelan, Tuntang, Banyubiru, Jambu, Sumowono, Ambarawa, Bawen,
Bringin, Bergas, Pringapus, Bancak, aliwungu,Ungaran Barat, Ungaran Timur, Bandungan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982652'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982652',
            'Geografi Kota Semarang',
            NULL,
            '915.982652 Geografi Kota Semarang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,"},{"type":"note","text":"Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":77,"raw_title":"915.982652 Geografi Kota Semarang"}]'::jsonb,
            77,
            'Begitu juga geografi Semarang Tengah, Semarang Utara, Semarang Timur, Gayam Sari, Genuk, Pedurungan, Semarang Selatan,
Candisari, Gajah Mungkur, Tembalang, Banyumanik, Gunungpati, Semarang Barat, Mijen, Ngaliyan, Tugu.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982653'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982653',
            'Geografi Salatiga',
            NULL,
            '915.982653 Geografi Salatiga',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sidorejo, Tingkir, Argomulyo, Sidomukti."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982653 Geografi Salatiga"}]'::jsonb,
            78,
            'Begitu juga geografi Sidorejo, Tingkir, Argomulyo, Sidomukti.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982654'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982654',
            'Geografi Temanggung',
            NULL,
            '915.982654 Geografi Temanggung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98265' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,"},{"type":"note","text":"Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982654 Geografi Temanggung"}]'::jsonb,
            78,
            'Begitu juga geografi Bulu, Tembarak, Temanggung, Pringsurat, Kaloran, Kandangan, Kedu, Parakan, Ngadirejo, Jumo, Tretep,
Candiroto, Kranggan, Tlogomulyo, Selopampang, Bansari, Kledung, Bejen, Wonoboyo, Gemawang.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982661'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982661',
            'Geografi Kudus',
            NULL,
            '915.982661 Geografi Kudus',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982661 Geografi Kudus"}]'::jsonb,
            78,
            'Begitu juga geografi Kaliwungu, Kudus, Jati, Undaan, Mejobo, Jekulo, Bae, Gebog, Dawe.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982662'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982662',
            'Geografi Demak',
            NULL,
            '915.982662 Geografi Demak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen,"},{"type":"note","text":"Demak, Bonang, Wedung, Kebonagung."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982662 Geografi Demak"}]'::jsonb,
            78,
            'Begitu juga geografi Mranggen, Karangawen, Guntur, Sayung, Karangtengah, Wonosalam, Dempet, Gajah, Karanganyar, Mijen,
Demak, Bonang, Wedung, Kebonagung.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982663'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982663',
            'Geografi Jepara',
            NULL,
            '915.982663 Geografi Jepara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,"},{"type":"note","text":"Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982663 Geografi Jepara"}]'::jsonb,
            78,
            'Begitu juga geografi Kedung, Pecangaan, Welahan, Mayong, Batealit, Jepara, Mlonggo, Bangsri, Keling, Karimun Jawa, Tahunan,
Nalumsari, Kalinyamatan, Kembang, Pakis Aji, Donorojo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982664'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982664',
            'Geografi Pati',
            NULL,
            '915.982664 Geografi Pati',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98266' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus, Margorejo,"},{"type":"note","text":"Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":78,"raw_title":"915.982664 Geografi Pati"}]'::jsonb,
            78,
            'Begitu juga geografi Sukolilo, Kayen, Tambakromo, Winong, Pucakwangi, Jaken, Batangan, Juwana, Jakenan, Pati, Gabus, Margorejo,
Gembong, Tlogowungu, Wedarijaksa, Margoyoso, Gunungwungkal, Cluwak, Tayu, Dukuhseti, Trangkil.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982671'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982671',
            'Geografi Blora',
            NULL,
            '915.982671 Geografi Blora',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo,"},{"type":"note","text":"Ngawen, Kunduran, Todanan, Bogorejo, Japah."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982671 Geografi Blora"}]'::jsonb,
            79,
            'Begitu juga geografi Jati, Randublatung, Kradenan, KedungTuban, Cepu, Sambong, Jiken, Jepon, Blora, Tunjungan, Banjarejo,
Ngawen, Kunduran, Todanan, Bogorejo, Japah.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982672'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982672',
            'Geografi Grobogan',
            NULL,
            '915.982672 Geografi Grobogan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,"},{"type":"note","text":"Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982672 Geografi Grobogan"}]'::jsonb,
            79,
            'Begitu juga geografi Kedungjati, Karangrayung, Penawangan, Toroh, Geyer, Pulokulon, Kradenan, Gabus, Ngaringan, Wirosari,
Tawangharjo, Grobogan, Purwodadi, Brati, Klambu, Godong, Gubug, Tegowanu, Tanggungharjo.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982673'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982673',
            'Geografi Rembang',
            NULL,
            '915.982673 Geografi Rembang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98267' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke, Lasem."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982673 Geografi Rembang"}]'::jsonb,
            79,
            'Begitu juga geografi Sumber, Bulu, Gunem, Sale, Sarang, Sedan, Pamotan, Sulang, Kaliori, Rembang, Pancur, Kragan, Sluke, Lasem.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982681'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982681',
            'Geografi Sragen',
            NULL,
            '915.982681 Geografi Sragen',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang,"},{"type":"note","text":"Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982681 Geografi Sragen"}]'::jsonb,
            79,
            'Begitu juga geografi Kalijambe, Plupuh, Masaran, Kedawung, Sambirejo, Gondang, Sambungmacan, Ngrampal, Karangmalang,
Sragen, Sidoharjo, Tanon, Gemolong, Miri, Sumberlawang, Mondokan, Sukodono, Gesi, Tangen, Jenar.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982682'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982682',
            'Geografi Karanganyar',
            NULL,
            '915.982682 Geografi Karanganyar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,"},{"type":"note","text":"Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982682 Geografi Karanganyar"}]'::jsonb,
            79,
            'Begitu juga geografi Jatipuro, Jatiyoso, Jumapolo, Jumantono, Matesih, Tawangmangu, Ngargoyoso, Karangpandan, Karanganyar,
Tasikmadu, Jaten, Colomadu, Gondangrejo, Kebakkramat, Mojogedang, Kerjo, Jenawi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982683'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982683',
            'Geografi Boyolali',
            NULL,
            '915.982683 Geografi Boyolali',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98268' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,"},{"type":"note","text":"Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":79,"raw_title":"915.982683 Geografi Boyolali"}]'::jsonb,
            79,
            'Begitu juga geografi Selo, Ampel, Cepogo, Musuk, Boyolali, Mojosongo, Teras, Sawit, Banyudono, Sambi, Ngemplak, Nogosari, Simo,
Karanggede, Klego, Andong, Kemusu, Wonosegoro, Juwangi.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982691'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982691',
            'Geografi Surakarta, Geografi Solo',
            NULL,
            '915.982691 Geografi Surakarta, Geografi Solo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.982691 Geografi Surakarta, Geografi Solo"}]'::jsonb,
            80,
            'Begitu juga geografi Laweyan, Serengan, Pasar Kliwon, Jebres, Banjarsari.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982692'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982692',
            'Geografi Klaten',
            NULL,
            '915.982692 Geografi Klaten',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,"},{"type":"note","text":"Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,"},{"type":"note","text":"Klaten Utara, Klaten Tengah, Klaten Selatan."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.982692 Geografi Klaten"}]'::jsonb,
            80,
            'Begitu juga geografi Prambanan, Gantiwarno, Wedi, Bayat, Cawas, Trucuk, Kebonarum, Jogonalan, Manisrenggo, Karangnongko,
Ceper, Pedan, Karangdowo, Juwiring, Wonosari, Delanggu, Polanharjo, Karanganom, Tulung, Jatinom, Kemalang, Ngawen, Kalikotes,
Klaten Utara, Klaten Tengah, Klaten Selatan.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982693'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982693',
            'Geografi Wonogiri',
            NULL,
            '915.982693 Geografi Wonogiri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,"},{"type":"note","text":"Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,"},{"type":"note","text":"Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.982693 Geografi Wonogiri"}]'::jsonb,
            80,
            'Begitu juga geografi Pracimantoro, Giritontro, Giriwoyo, Batuwarno, Tirtomoyo, Nguntoronadi, Baturetno, Eromoko, Wuryantoro,
Manyaran, Selogiri, Wonogiri, Ngadirojo, Sidoarjo, Jatiroto, Kismantoro, Purwantoro, Bulukerto, Slogohimo, Jatisrono, Jatipurno,
Girimarto, Karangtengah, Paranggupito, Puhpelem, Pracimantoro.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982694'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982694',
            'Geografi Sukoharjo',
            NULL,
            '915.982694 Geografi Sukoharjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98269' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura."}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":80,"raw_title":"915.982694 Geografi Sukoharjo"}]'::jsonb,
            80,
            'Begitu juga geografi Weru, Bulu, Tawangsari, Sukoharjo, Nguter, Bendosari, Polokarto, Mojolaban, Grogol, Baki, Gatak, Kartasura.'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982704'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982704',
            'Perjalanan Wisata di Yogyakarta',
            NULL,
            '915.982704 Perjalanan Wisata di Yogyakarta',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9827' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Yogyakarta, tempat wisata/pariwisata Daerah Istimewa Yogyakarta masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":87,"raw_title":"915.982704 Perjalanan Wisata di Yogyakarta"}]'::jsonb,
            87,
            'tempat wisata/pariwisata Yogyakarta, tempat wisata/pariwisata Daerah Istimewa Yogyakarta masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982804'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982804',
            'Perjalanan Wisata di Jawa Timur',
            NULL,
            '915.982804 Perjalanan Wisata di Jawa Timur',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9828' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Jawa Timur masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.982804 Perjalanan Wisata di Jawa Timur"}]'::jsonb,
            95,
            'tempat wisata/pariwisata Jawa Timur masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982811'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982811',
            'Geografi Ponorogo',
            NULL,
            '915.982811 Geografi Ponorogo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,"},{"type":"note","text":"Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":88,"raw_title":"915.982811 Geografi Ponorogo"}]'::jsonb,
            88,
            'Begitu juga geografi Slahung, Ngrayun, Bungkal, Sambit, Sawoo, Sooko, Pulung, Mlarak, Jetis, Siman, Balong, Kauman, Badegan,
Sampung, Sukorejo, Babadan, Ponorogo, Jenangan, Ngebel, Jambon, Pudak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982812'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982812',
            'Geografi Pacitan',
            NULL,
            '915.982812 Geografi Pacitan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan, Ngadirojo,"},{"type":"note","text":"Sudimoro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982812 Geografi Pacitan"}]'::jsonb,
            89,
            'Begitu juga geografi Donorojo, Pringkuku, Punung, Pacitan, Kebonagung, Arjosari, Nawangan, Bandar, Tegalombo, Tulakan, Ngadirojo,
Sudimoro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982813'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982813',
            'Geografi Trenggalek',
            NULL,
            '915.982813 Geografi Trenggalek',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,"},{"type":"note","text":"Pogalan, Durenan, Suruh"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982813 Geografi Trenggalek"}]'::jsonb,
            89,
            'Begitu juga geografi Panggul, Munjungan, Pule, Dongko, Tugu, Karangan, Kampak, Watulimo, Bendungan, Gandusari, Trenggalek,
Pogalan, Durenan, Suruh'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982814'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982814',
            'Geografi Tulungagung',
            NULL,
            '915.982814 Geografi Tulungagung',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98281' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,"},{"type":"note","text":"Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982814 Geografi Tulungagung"}]'::jsonb,
            89,
            'Begitu juga geografi Tulungagung, Boyolangu, Kedungwaru, Ngantru, Kauman, Pagerwojo, Sendang, Karangrejo, Gondang,
Sumbergempol, Ngunut, Pucanglaban, Rejotangan, Kalidawir, Besuki, Campurdarat, Bandung, Pakel, Tanggunggunung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982821'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982821',
            'Geografi Kabupaten Malang',
            NULL,
            '915.982821 Geografi Kabupaten Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,"},{"type":"note","text":"Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,"},{"type":"note","text":"Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982821 Geografi Kabupaten Malang"}]'::jsonb,
            89,
            'Begitu juga geografi Donomulyo, Pagak, Bantur, Sumbermanjing Wetan, Dampit, Ampelgading, Poncokusumo, Wajak, Turen,
Gondanglegi, Kalipare, Sumberpucung, Kepanjen, Bululawang, Tajinan, Tumpang, Jabung, Pakis, Pakisaji, Ngajung, Wagir, Dau,
Karang Ploso, Singosari, Lawang, Pujon, Ngantang, Kasembon, Gedangan, Tirtoyudo, Kromengan, Wonosari, Pagelaran'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982822'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982822',
            'Geografi Kota Malang',
            NULL,
            '915.982822 Geografi Kota Malang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982822 Geografi Kota Malang"}]'::jsonb,
            89,
            'Begitu juga geografi Blimbing, Klojen, Kedungkandang, Sukun, Lowokwaru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982823'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982823',
            'Geografi Kabupaten Blitar',
            NULL,
            '915.982823 Geografi Kabupaten Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,"},{"type":"note","text":"Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":89,"raw_title":"915.982823 Geografi Kabupaten Blitar"}]'::jsonb,
            89,
            'Begitu juga geografi Wonodadi, Udanawu, Srengat, Kademangan, Bakung, Ponggok, Sanankulon, Wonotirto, Nglegok, Kanigoro,
Garum, Sutojayan, Panggungrejo, Talun, Gandusari, Binangun, Wlingi, Doko, Kesamben, Wates, Selorejo, Selopuro'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982824'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982824',
            'Geografi Kota Blitar',
            NULL,
            '915.982824 Geografi Kota Blitar',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kepanjenkidul, Sukorejo, Sananwetan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982824 Geografi Kota Blitar"}]'::jsonb,
            90,
            'Begitu juga geografi Kepanjenkidul, Sukorejo, Sananwetan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982825'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982825',
            'Geografi Kabupaten Kediri',
            NULL,
            '915.982825 Geografi Kabupaten Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo, Grogol,"},{"type":"note","text":"Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem, Badas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982825 Geografi Kabupaten Kediri"}]'::jsonb,
            90,
            'Begitu juga geografi Semen, Mojo, Kras, Ngadiluwih, Kandat, Wates, Ngancar, Puncu, Plosoklaten, Gurah, Pagu, Gampengrejo, Grogol,
Papar, Purwoasri, Plemahan, Pare, Kepung, Kandangan, Tarokan, Kunjang, Banyakan, Ringinrejo, Kayen Kidul, Ngasem, Badas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982826'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982826',
            'Geografi Kota Kediri',
            NULL,
            '915.982826 Geografi Kota Kediri',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Mojoroto, Kota, Pesantren"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982826 Geografi Kota Kediri"}]'::jsonb,
            90,
            'Begitu juga geografi Mojoroto, Kota, Pesantren'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982827'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982827',
            'Geografi Kota Batu',
            NULL,
            '915.982827 Geografi Kota Batu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Batu, Bumiaji, Junrejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982827 Geografi Kota Batu"}]'::jsonb,
            90,
            'Begitu juga geografi Batu, Bumiaji, Junrejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982828'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982828',
            'Geografi Kabupaten Lumajang',
            NULL,
            '915.982828 Geografi Kabupaten Lumajang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98282' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,"},{"type":"note","text":"Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982828 Geografi Kabupaten Lumajang"}]'::jsonb,
            90,
            'Begitu juga geografi Tempursari, Pronojiwo, Candipuro, Pasirian, Tempeh, Kunir, Yosowilangun, Rowokangkung, Tekung, Lumajang,
Pasrujambe, Senduro, Gucialit, Padang, Sukodono, Kedungjajang, Jatiroto, Randuagung, Klakah, Ranuyoso, Sumbersuko'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982831'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982831',
            'Geografi Kabupaten Madiun',
            NULL,
            '915.982831 Geografi Kabupaten Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,"},{"type":"note","text":"Pilangkenceng, Sawahan, Wonoasri"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982831 Geografi Kabupaten Madiun"}]'::jsonb,
            90,
            'Begitu juga geografi Kebon Sari, Dolopo, Geger, Dagangan, Kare, Gemarang, Wungu, Madiun, Jiwan, Balerejo, Mejayan, Saradan,
Pilangkenceng, Sawahan, Wonoasri'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982832'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982832',
            'Geografi Kota Madiun',
            NULL,
            '915.982832 Geografi Kota Madiun',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kartoharjo, Manguharjo, Taman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":90,"raw_title":"915.982832 Geografi Kota Madiun"}]'::jsonb,
            90,
            'Begitu juga geografi Kartoharjo, Manguharjo, Taman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982833'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982833',
            'Geografi Ngawi',
            NULL,
            '915.982833 Geografi Ngawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,"},{"type":"note","text":"Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982833 Geografi Ngawi"}]'::jsonb,
            91,
            'Begitu juga geografi Sine, Ngrambe, Jogorogo, Kendal, Geneng, Kwadungan, Karangjati, Padas, Ngawi, Paron, Kedunggalar,
Widodaren, Mantingan, Pangkur, Bringin, Pitu, Karanganyar, Gerih, Kasreman'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982834'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982834',
            'Geografi Nganjuk',
            NULL,
            '915.982834 Geografi Nganjuk',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,"},{"type":"note","text":"Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982834 Geografi Nganjuk"}]'::jsonb,
            91,
            'Begitu juga geografi Sawahan, Ngetos, Berbek, Loceret, Pace, Prambon, Ngronggot, Kertosono, Patianrowo, Baron, Tanjunganom,
Sukomoro, Nganjuk, Bagor, Wilangan, Rejoso, Gondang, Ngluyu, Lengkong, Jatikalen'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982835'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982835',
            'Geografi Magetan',
            NULL,
            '915.982835 Geografi Magetan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98283' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,"},{"type":"note","text":"Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982835 Geografi Magetan"}]'::jsonb,
            91,
            'Begitu juga geografi Poncol, Parang, Lembeyan, Takeran, Kawedanan, Magetan, Plaosan, Panekan, Sukomoro, Bendo, Maospati,
Barat, Karangrejo, Karas, Kartoharjo, Ngariboyo, Nguntoronadi, Sidorejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982841'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982841',
            'Geografi Bojonegoro',
            NULL,
            '915.982841 Geografi Bojonegoro',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,"},{"type":"note","text":"Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,"},{"type":"note","text":"Sukosewu, Kedewan, Gondang, Sekar, Gayam"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982841 Geografi Bojonegoro"}]'::jsonb,
            91,
            'Begitu juga geografi Ngraho, Tambakrejo, Ngambon, Ngasem, Bubulan, Dander, Sugihwaras, Kedungadem, Kepoh Baru, Baureno,
Kanor, Sumberejo, Balen, Kapas, Bojonegoro, Kalitidu, Malo, Purwosari, Padangan, Kasiman, Temayang, Margomulyo, Trucuk,
Sukosewu, Kedewan, Gondang, Sekar, Gayam'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982842'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982842',
            'Geografi Tuban',
            NULL,
            '915.982842 Geografi Tuban',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko, Jenu,"},{"type":"note","text":"Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982842 Geografi Tuban"}]'::jsonb,
            91,
            'Begitu juga geografi Kenduruan, Jatirogo, Bangilan, Bancar, Senori, Tambakboyo, Singgahan, Kerek, Parengan, Montong, Soko, Jenu,
Merakurak, Rengel, Semanding, Tuban, Plumpang, Palang, Widang, Grabagan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982843'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982843',
            'Geografi Lamongan',
            NULL,
            '915.982843 Geografi Lamongan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98284' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng, Sugio,"},{"type":"note","text":"Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung, Karangbinangun,"},{"type":"note","text":"Deket, Glagah, Sarirejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":91,"raw_title":"915.982843 Geografi Lamongan"}]'::jsonb,
            91,
            'Begitu juga geografi Sukorame, Bluluk, Modo, Ngimbang, Babat, Kedungpring, Brondong, Laren, Sekaran, Maduran, Sambeng, Sugio,
Pucuk, Paciran, Solokuro, Mantup, Sukodadi, Karanggeneng, Kembangbahu, Kalitengah, Turi, Lamongan, Tikung, Karangbinangun,
Deket, Glagah, Sarirejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982851'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982851',
            'Geografi Kabupaten Mojokerto',
            NULL,
            '915.982851 Geografi Kabupaten Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan, Sooko,"},{"type":"note","text":"Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.982851 Geografi Kabupaten Mojokerto"}]'::jsonb,
            92,
            'Begitu juga geografi Jatirejo, Gondang, Pacet, Trawas, Ngoro, Pungging, Kutorejo, Mojosari, Dlanggu, Bangsal, Puri, Trowulan, Sooko,
Gedeg, Kemlagi, Jetis, Dawarblandong, Mojoanyar'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982852'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982852',
            'Geografi Kota Mojokerto',
            NULL,
            '915.982852 Geografi Kota Mojokerto',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Prajurit Kulon, Magersari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.982852 Geografi Kota Mojokerto"}]'::jsonb,
            92,
            'Begitu juga geografi Prajurit Kulon, Magersari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982853'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982853',
            'Geografi Jombang',
            NULL,
            '915.982853 Geografi Jombang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,"},{"type":"note","text":"Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.982853 Geografi Jombang"}]'::jsonb,
            92,
            'Begitu juga geografi Perak, Gudo, Ngoro, Bareng, Wonosalam, Mojoagung, Mojowarno, Diwek, Jombang, Peterongan, Sumobito,
Kesamben, Tembelang, Ploso, Plandaan, Kabuh, Kudu, Bandarkedungmulyo, Jogoroto, Megaluh, Ngusikan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982854'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982854',
            'Geografi Gresik',
            NULL,
            '915.982854 Geografi Gresik',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98285' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean, Sidayu,"},{"type":"note","text":"Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":92,"raw_title":"915.982854 Geografi Gresik"}]'::jsonb,
            92,
            'Begitu juga geografi Dukun, Balongpanggang, Panceng, Benjeng, Duduksampeyan, Wringinanom, Ujungpangkah, Kedamean, Sidayu,
Manyar, Cerme, Bungah, Menganti, Kebomas, Driyorejo, Gresik, Sangkapura, Tambak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982861'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982861',
            'Geografi Surabaya',
            NULL,
            '915.982861 Geografi Surabaya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,"},{"type":"note","text":"Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,"},{"type":"note","text":"Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.982861 Geografi Surabaya"}]'::jsonb,
            93,
            'Begitu juga geografi Karangpilang, Wonocolo, Rungkut, Wonokromo, Tegalsari, Sawahan, Genteng, Gubeng, Sukolilo, Tambaksari,
Simokerto, Pabean Cantikan, Bubutan, Tandes, Krembangan, Semampir, Kenjeran, Lakarsantri, Benowo, Wiyung, Dukuh Pakis,
Gayungan, Jambangan, Tenggilis Mejoyo, Gunung Anyar, Mulyorejo, Sukomanunggal, Asem Rowo, Bulak, Pakal, Sambikerep'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982862'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982862',
            'Geografi Sidoarjo',
            NULL,
            '915.982862 Geografi Sidoarjo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,"},{"type":"note","text":"Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.982862 Geografi Sidoarjo"}]'::jsonb,
            93,
            'Begitu juga geografi Tarik, Prambon, Krembung, Porong, Jabon, Tanggulangin, Candi, Sidoarjo, Tulangan, Wonoayu, Krian,
Balongbendo, Taman, Sukodono, Buduran, Gedangan, Sedati, Waru'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982863'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982863',
            'Geografi Kabupaten Pasuruan',
            NULL,
            '915.982863 Geografi Kabupaten Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan,"},{"type":"note","text":"Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.982863 Geografi Kabupaten Pasuruan"}]'::jsonb,
            93,
            'Begitu juga geografi Purwodadi, Tutur, Puspo, Lumbang, Pasrepan, Kejayan, Wonorejo, Purwosari, Sukorejo, Prigen, Pandaan,
Gempol, Beji, Bangil, Rembang, Kraton, Pohjentrek, Gondangwetan, Winongan, Grati, Nguling, Lekok, Rejoso, Tosari'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982864'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982864',
            'Geografi Kota Pasuruan',
            NULL,
            '915.982864 Geografi Kota Pasuruan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98286' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.982864 Geografi Kota Pasuruan"}]'::jsonb,
            93,
            'Begitu juga geografi Gadingrejo, Purworejo, Bugul Kidul, Panggungrejo'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982871'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982871',
            'Geografi Bondowoso',
            NULL,
            '915.982871 Geografi Bondowoso',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,"},{"type":"note","text":"Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari"},{"type":"note","text":"Darus Sholah"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":93,"raw_title":"915.982871 Geografi Bondowoso"}]'::jsonb,
            93,
            'Begitu juga geografi Maesan, Tamanan, Tlogosari, Sukosari, Pujer, Grujugan, Curahdami, Tenggarang, Wonosari, Tapen, Bondowoso,
Wringin, Tegalampel, Klabang, Cermee, Prajekan, Pakem, Sumberwringin, Sempol, Binakal, Taman Krocok, Botolinggo, Jambesari
Darus Sholah'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982872'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982872',
            'Geografi Situbondo',
            NULL,
            '915.982872 Geografi Situbondo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,"},{"type":"note","text":"Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982872 Geografi Situbondo"}]'::jsonb,
            94,
            'Begitu juga geografi Jatibanteng, Besuki, Suboh, Mlandingan, Kendit, Panarukan, Situbondo, Panji, Mangaran, Kapongan, Arjasa,
Jangkar, Asembagus, Banyuputih, Sumbermalang, Banyuglugur, Bungatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982873'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982873',
            'Geografi Kabupaten Probolinggo',
            NULL,
            '915.982873 Geografi Kabupaten Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,"},{"type":"note","text":"Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982873 Geografi Kabupaten Probolinggo"}]'::jsonb,
            94,
            'Begitu juga geografi Sukapura, Sumber, Kuripan, Bantaran, Leces, Banyuanyar, Tiris, Krucil, Gading, Pakuniran, Kotaanyar, Paiton,
Besuk, Kraksaan, Krejengan, Pejarakan, Maron, Gending, Dringu, Tegalsiwalan, Sumberasih, Wonomerto, Tongas, Lumbang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982874'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982874',
            'Geografi Probolinggo',
            NULL,
            '915.982874 Geografi Probolinggo',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98287' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982874 Geografi Probolinggo"}]'::jsonb,
            94,
            'Begitu juga geografi Kademangan, Wonoasih, Mayangan, Kanigaran, Kedopak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982881'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982881',
            'Geografi Jember',
            NULL,
            '915.982881 Geografi Jember',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung,"},{"type":"note","text":"Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari,"},{"type":"note","text":"Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982881 Geografi Jember"}]'::jsonb,
            94,
            'Begitu juga geografi Jombang, Kencong, Sumberbaru, Gumukmas, Umbulsari, Tanggul, Semboro, Puger, Bangsalsari, Balung,
Wuluhan, Ambulu, Rambipuji, Panti, Sukorambi, Jenggawah, Ajung, Tempurejo, Kaliwates, Patrang, Sumbersari, Arjasa, Mumbulsari,
Pakusari, Jelbuk, Mayang, Kalisat, Ledokombo, Sukowono, Silo, Sumberjambe'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982882'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982882',
            'Geografi Banyuwangi',
            NULL,
            '915.982882 Geografi Banyuwangi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98288' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,"},{"type":"note","text":"Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982882 Geografi Banyuwangi"}]'::jsonb,
            94,
            'Begitu juga geografi Pesanggaran, Bangorejo, Purwoharjom Tegaldlimo, Muncar, Cluring, Gambiran, Srono, Genteng, Glenmore,
Kalibaru, Singojuruh, Rogojampi, Kabat, Glagah, Banyuwangi, Giri, Wongsorejo, Songgon, Sempu, Kalipuro, Siliragung, Tegalsari, Licin'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982891'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982891',
            'Geografi Bangkalan',
            NULL,
            '915.982891 Geografi Bangkalan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,"},{"type":"note","text":"Tanah Merah, Tragah, Blega, Modung, Konang, Galis"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":94,"raw_title":"915.982891 Geografi Bangkalan"}]'::jsonb,
            94,
            'Begitu juga geografi Bangkalan, Socah, Burneh, Kamal, Arosbaya, Geger, Klampis, Sepulu, Tanjung Bumi, Kokop, Kwanyar, Labang,
Tanah Merah, Tragah, Blega, Modung, Konang, Galis'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982892'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982892',
            'Geografi Sampang',
            NULL,
            '915.982892 Geografi Sampang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,"},{"type":"note","text":"Sokobanah, Ketapang, Pangarengan, Karangpenang"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.982892 Geografi Sampang"}]'::jsonb,
            95,
            'Begitu juga geografi Sreseh, Torjun, Sampang, Camplong, Omben, Kedungdung, Jrengik, Tambelangan, Banyuates, Robatal,
Sokobanah, Ketapang, Pangarengan, Karangpenang'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982893'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982893',
            'Geografi Pamekasan',
            NULL,
            '915.982893 Geografi Pamekasan',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga\"an, Pegantenan, Larangan, Pakong, Waru,"},{"type":"note","text":"Batumarmar, Kadur, Pasean"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.982893 Geografi Pamekasan"}]'::jsonb,
            95,
            'Begitu juga geografi Tlanakan, Pademawu, Galis, Pamekasan, Proppo, Palenga"an, Pegantenan, Larangan, Pakong, Waru,
Batumarmar, Kadur, Pasean'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.982894'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.982894',
            'Geografi Sumenep',
            NULL,
            '915.982894 Geografi Sumenep',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98289' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,"},{"type":"note","text":"Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra\"as,"},{"type":"note","text":"Masalembu, Arjasa, Sapeken, Batuan, Kangayan"},{"type":"note","text":"Perjalanan Wisata di Jawa Timur"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":95,"raw_title":"915.982894 Geografi Sumenep"}]'::jsonb,
            95,
            'Begitu juga geografi Kota Sumenep, Kalianget, Manding, Talango, Bluto, Saronggi, Lenteng, Gili Ginting, Guluk- Guluk, Ganding,
Pragaan, Ambunten, Pasongsongan, Dasuk, Rubaru, Batang Batang, Batu Putih, Dungkek, Gapura, Gayam, Nonggunong, Ra"as,
Masalembu, Arjasa, Sapeken, Batuan, Kangayan
Perjalanan Wisata di Jawa Timur'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983204'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983204',
            'Perjalanan Wisata di Kalimantan Barat',
            NULL,
            '915.983204 Perjalanan Wisata di Kalimantan Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9832' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan Barat masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.983204 Perjalanan Wisata di Kalimantan Barat"}]'::jsonb,
            105,
            'tempat wisata/pariwisata Kalimantan Barat masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983211'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983211',
            'Geografi Sambas',
            NULL,
            '915.983211 Geografi Sambas',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,"},{"type":"note","text":"Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983211 Geografi Sambas"}]'::jsonb,
            103,
            'Begitu juga geografi Sambas, Teluk Keramat, Jawai, Tebas, Pemangkat, Sejangkung, Selakau, Paloh, Sajingan Besar, Subah, Galing,
Tekarang, Semparuk, Jawai Selatan, Sebawi, Sajad, Tangaran, Selakau Timur, Salatiga'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983212'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983212',
            'Geografi Singkawang',
            NULL,
            '915.983212 Geografi Singkawang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98321' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983212 Geografi Singkawang"}]'::jsonb,
            103,
            'Begitu juga geografi Singkawang Tengah, Singkawang Barat, Singkawang Timur, Singkawang Utara, Singkawang Selatan'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983221'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983221',
            'Geografi Bengkayang',
            NULL,
            '915.983221 Geografi Bengkayang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti"},{"type":"note","text":"Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983221 Geografi Bengkayang"}]'::jsonb,
            103,
            'Begitu juga geografi Sungai Raya, Samalantan, Ledo, Bengkayang, Seluas, Sanggau Ledo, Jagoi Babang, Monterado, Teriak, Suti
Semarang, Capkala, Siding, Lumar, Sungai Betung, Sungai Raya Kepulauan, Lembah Bawang, Tujuh Belas'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983222'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983222',
            'Geografi Landak',
            NULL,
            '915.983222 Geografi Landak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98322' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe,"},{"type":"note","text":"Sebangki, Jelimpo, Banyuke Hulu, Sompak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983222 Geografi Landak"}]'::jsonb,
            103,
            'Begitu juga geografi Ngabang, Mempawah Hulu, Menjalin, Mandor, Air Besar, Menyuke, Sengah Temila, Meranti, Kuala Behe,
Sebangki, Jelimpo, Banyuke Hulu, Sompak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983232'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983232',
            'Geografi Kota Pontianak',
            NULL,
            '915.983232 Geografi Kota Pontianak',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983232 Geografi Kota Pontianak"}]'::jsonb,
            103,
            'Begitu juga geografi Pontianak Selatan, Pontianak Timur, Pontianak Barat, Pontianak Utara, Pontianak Kota, Pontianak Tenggara'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983233'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983233',
            'Geografi Kubu Raya',
            NULL,
            '915.983233 Geografi Kubu Raya',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98323' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,"},{"type":"note","text":"Sungai Kakap"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":103,"raw_title":"915.983233 Geografi Kubu Raya"}]'::jsonb,
            103,
            'Begitu juga geografi Sungai Raya, Kuala Mandor-B, Sungai Ambawang, Terentang, Batu Ampar, Kubu, Rasau Jaya, Teluk Pakedai,
Sungai Kakap'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983241'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983241',
            'Geografi Ketapang',
            NULL,
            '915.983241 Geografi Ketapang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan"},{"type":"note","text":"Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,"},{"type":"note","text":"Pemahan, Sungai Melayu Rayak"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.983241 Geografi Ketapang"}]'::jsonb,
            104,
            'Begitu juga geografi Matan Hilir Hulu, Marau, Manis Mata, Kendawangan, Sandai, Sungai Laur, Simpang Hulu, Nanga Tayap, Matan
Hilir Selatan, Tumbang Titi, Jelai Hulu, Delta Pawan, Muara Pawan, Benua Kayong, Hulu Sungai, Simpang Dua, Air Upas, Singkup,
Pemahan, Sungai Melayu Rayak'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983242'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983242',
            'Geografi Kayong Utara',
            NULL,
            '915.983242 Geografi Kayong Utara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.983242 Geografi Kayong Utara"}]'::jsonb,
            104,
            'Begitu juga geografi Sukadana, Simpang Hilir, Teluk Batang, Seponti, Pulau Maya, Kepulauan Karimata'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983243'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983243',
            'Geografi Melawi',
            NULL,
            '915.983243 Geografi Melawi',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98324' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan, Belimbing"},{"type":"note","text":"Hulu, Tanah Pinoh Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.983243 Geografi Melawi"}]'::jsonb,
            104,
            'Begitu juga geografi Belimbing, Nanga Pinoh, Ella Hilir, Menukung, Sayan, Tanah Pinoh, Sokan, Pinoh Utara, Pinoh Selatan, Belimbing
Hulu, Tanah Pinoh Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983251'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983251',
            'Geografi Sanggau',
            NULL,
            '915.983251 Geografi Sanggau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,"},{"type":"note","text":"Toba, Meliau, Entikong"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.983251 Geografi Sanggau"}]'::jsonb,
            104,
            'Begitu juga geografi Kapuas, Mukok, Noyan, Jangkang, Bonti, Beduai, Sekayam, Kembayan, Parindu, Tayan Hulu, Tayan Hilir, Balai,
Toba, Meliau, Entikong'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983252'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983252',
            'Geografi Sekadau',
            NULL,
            '915.983252 Geografi Sekadau',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98325' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":104,"raw_title":"915.983252 Geografi Sekadau"}]'::jsonb,
            104,
            'Begitu juga geografi Sekadau Hilir, Sekadau Hulu, Nanga Taman, Nanga Mahap, Belitang Hilir, Belitang, Belitang Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983261'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983261',
            'Geografi Sintang',
            NULL,
            '915.983261 Geografi Sintang',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,"},{"type":"note","text":"Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.983261 Geografi Sintang"}]'::jsonb,
            105,
            'Begitu juga geografi Sintang, Tempunak, Sepauk, Ketaungu Hilir, Ketaungu Tengah, Ketaungu Hulu, Dedai, Kayan Hilir, Kayan Hulu,
Serawai, Ambalau, Kelam Permai, Sungai Tebelian, Binjai Hulu'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983262'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983262',
            'Geografi Kapuas Hulu',
            NULL,
            '915.983262 Geografi Kapuas Hulu',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98326' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,"},{"type":"note","text":"Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,"},{"type":"note","text":"Pengkadan, Suhaid, Puring Kencana"},{"type":"note","text":"Perjalanan Wisata di Kalimantan Barat"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":105,"raw_title":"915.983262 Geografi Kapuas Hulu"}]'::jsonb,
            105,
            'Begitu juga geografi Putussibau Utara, Bika, Embaloh Hilir, Embaloh Hulu, Bunut Hilir, Bunut Hulu, Jongkong, Hulu Gunung, Selimbau,
Semiatu, Seberuang, Batang Lupar, Empanang, Badau, Silat Hilir, Silat Hulu, Putussibau Selatan, Kalis, Boyan Tanjung, Mentebah,
Pengkadan, Suhaid, Puring Kencana
Perjalanan Wisata di Kalimantan Barat'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983404'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983404',
            'Perjalanan Wisata di Kalimantan Tengah',
            NULL,
            '915.983404 Perjalanan Wisata di Kalimantan Tengah',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.9834' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"tempat wisata/pariwisata Kalimantan Tengah masuk ke kelas ini"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":110,"raw_title":"915.983404 Perjalanan Wisata di Kalimantan Tengah"}]'::jsonb,
            110,
            'tempat wisata/pariwisata Kalimantan Tengah masuk ke kelas ini'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983411'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983411',
            'Geografi Sukamara',
            NULL,
            '915.983411 Geografi Sukamara',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.983411 Geografi Sukamara"}]'::jsonb,
            108,
            'Begitu juga geografi Sukamara, Jelai, Balai Riam, Pantai Lunci, Permata Kecubung'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_references 
        WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '915.983412'
    ) THEN
        INSERT INTO public.ddc_references (
            source_id,
            document_source_id,
            authority_scope,
            edition_version,
            bibliographic_authority,
            source_schema,
            ddc_code,
            canonical_heading_id,
            canonical_heading_en,
            raw_heading_pdf,
            notation_level,
            parent_id,
            record_type,
            reference_status,
            content_review_status,
            is_active,
            is_classifiable,
            content_blocks,
            source_occurrences,
            source_pdf_page,
            notes
        ) VALUES (
            v_src_id,
            v_doc_id,
            'international_standard',
            '23',
            'oclc_international',
            'oclc_ddc23_summary',
            '915.983412',
            'Geografi Kotawaringin Barat',
            NULL,
            '915.983412 Geografi Kotawaringin Barat',
            5,
            (SELECT id FROM public.ddc_references WHERE ddc_code = '915.98341' AND authority_scope = 'international_standard' AND edition_version = '23' LIMIT 1),
            'single_notation',
            'verified',
            'pending',
            TRUE,
            TRUE,
            '[{"type":"group_header","text":"Geografi dan Perjalanan Wisata di Indonesia dan Daerah-daerah di Indonesia"},{"type":"note","text":"Begitu juga geografi Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng"}]'::jsonb,
            '[{"file":"Kelas 915.98.pdf","page":108,"raw_title":"915.983412 Geografi Kotawaringin Barat"}]'::jsonb,
            108,
            'Begitu juga geografi Kumai, Arut Selatan, Kotawaringin Lama, Arut Utara, Pangkalan Lada, Pangkalan Banteng'
        );
        v_inserted_count := v_inserted_count + 1;
    ELSE
        v_skipped_count := v_skipped_count + 1;
    END IF;

    RAISE NOTICE 'DDC 900–999 Tingkat 5–5 [915.981618 … 915.983412] Selesai: % baru dimasukkan, % dilewati.', v_inserted_count, v_skipped_count;
END $$;
