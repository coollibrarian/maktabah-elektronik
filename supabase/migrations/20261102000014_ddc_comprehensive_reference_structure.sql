-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُONِيَّةٌ
-- Migration 14: Ekstensi Skema Komprehensif Master Referensi DDC
-- Versi: 3.4 (Audit Trigger: Kompatibilitas source_id NULL, IS DISTINCT FROM, Backfill WHERE Clause)
-- ====================================================================
-- CATATAN ARSITEKTUR & PENERAPAN:
-- 1. Pemisahan Tegas Dokumen Fisik/Digital vs Otoritas Bibliografi:
--    - `public.ddc_documents`: Identitas dokumen fisik/digital yang diunggah/diolah.
--    - `public.ddc_sources`: Otoritas bibliografi (OCLC, Perpusnas, Kemenag).
--    - Dokumen kompilasi teks PDF terdaftar pada `public.ddc_documents` tanpa klaim otoritas resmi.
-- 2. Proteksi Jejak Data:
--    - Relasi dokumen menggunakan ON DELETE RESTRICT untuk mencegah hilangnya riwayat naskah.
-- 3. Konsistensi Record:
--    - Record struktural (rentang angka, centered entry, tabel pembantu) dilarang berstatus is_classifiable = TRUE.
-- 4. Konsistensi 10 Kelas Utama & Backfill Eksplisit:
--    - Hanya kolom baru (bibliographic_authority & source_schema) yang diisi pada baris lama.
--    - Menggunakan relasi WHERE (tanpa alias target pada JOIN .. ON) dengan validasi source_code = 'OCLC_DDC23'.
-- 5. Kompatibilitas Trigger source_id NULL & Operator IS DISTINCT FROM:
--    - Mengganti fungsi `validate_ddc_hierarchy_integrity()` secara aman (CREATE OR REPLACE FUNCTION).
--    - Mengizinkan source_id NULL hanya untuk referensi belum diverifikasi dengan bibliographic_authority = 'unassigned'.
--    - Menolak tegas status verified tanpa sumber acuan otoritatif.
--    - Menggunakan (OLD.source_id IS DISTINCT FROM NEW.source_id) untuk mendeteksi perubahan nilai NULL secara akurat.
-- 6. Ketahanan Trigger & Idempotensi:
--    - Memeriksa keberadaan trigger sebelum membuat (tidak menjatuhkan trigger eksisting).
-- 7. Hak Akses & RLS:
--    - Seluruh operasi mutasi dibatasi oleh public.is_librarian(). DELETE dilarang dari pengguna aplikasi.
-- ====================================================================

-- --------------------------------------------------------------------
-- 1. TABEL BARU: public.ddc_documents (Identitas Dokumen Fisik / Digital)
-- Menampung dokumen naskah rujukan (file PDF, buku cetak, e-book resmi).
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_documents (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    document_code VARCHAR(50) UNIQUE NOT NULL,      -- 'DDC_COMPILATION_PDF_000_900'
    document_title TEXT NOT NULL,                  -- 'DDC 000-900 Ekstraksi Teks (Dokumen Kompilasi Multi-Skema)'
    original_filename TEXT NOT NULL,               -- 'DDC_000-900_Ekstraksi_Teks_9d64618f.pdf'
    document_version VARCHAR(50) NOT NULL,         -- '2024_kompilasi'
    document_location TEXT NULL,                   -- Path penyimpanan aset atau URL internal
    access_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,    -- Keabsahan dokumen fisik penerbit resmi
    is_active BOOLEAN NOT NULL DEFAULT TRUE,       -- Mekanisme arsip aman (soft archive)
    notes TEXT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now()
);

CREATE INDEX IF NOT EXISTS idx_ddc_docs_code 
    ON public.ddc_documents(document_code);

CREATE INDEX IF NOT EXISTS idx_ddc_docs_active 
    ON public.ddc_documents(is_active, is_verified);

-- --------------------------------------------------------------------
-- 2. REGISTRASI AWAL DOKUMEN KOMPILASI & SUMBER OTORITAS KHUSUS
-- --------------------------------------------------------------------
DO $$
BEGIN
    -- A. Registrasi Dokumen Kompilasi PDF pada public.ddc_documents (Bukan pada ddc_sources)
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_documents WHERE document_code = 'DDC_COMPILATION_PDF_000_900'
    ) THEN
        INSERT INTO public.ddc_documents (
            document_code,
            document_title,
            original_filename,
            document_version,
            document_location,
            access_date,
            is_verified,
            notes
        ) VALUES (
            'DDC_COMPILATION_PDF_000_900',
            'DDC 000-900 Ekstraksi Teks (Dokumen Kompilasi Multi-Skema)',
            'DDC_000-900_Ekstraksi_Teks_9d64618f.pdf',
            '2024_kompilasi',
            'public/assets/aistudio/DDC_000-900_Ekstraksi_Teks_9d64618f.pdf',
            CURRENT_DATE,
            FALSE, -- Dokumen naskah kerja digital tanpa klaim lisensi resmi tunggal penerbit
            'Dokumen perantara ekstraksi naskah perpustakaan yang memuat beberapa skema sumber.'
        );
    END IF;

    -- B. Registrasi Otoritas Bibliografi Kemenag / Depdikbud pada public.ddc_sources (is_verified = FALSE)
    IF NOT EXISTS (
        SELECT 1 FROM public.ddc_sources WHERE source_code = 'KEMENAG_DEPDIKBUD_2X'
    ) THEN
        INSERT INTO public.ddc_sources (
            source_code,
            source_name,
            document_title,
            edition_or_version,
            authority_scope,
            location_info,
            access_date,
            is_verified
        ) VALUES (
            'KEMENAG_DEPDIKBUD_2X',
            'Kementerian Agama & Departemen Pendidikan dan Kebudayaan RI',
            'Pedoman Klasifikasi Islam dan Rincian Notasi 2X0 (Adaptasi Nasional)',
            '1987_rev',
            'national_adaptation',
            'Bagian Proyek Pembinaan Perguruan Tinggi Agama / Perpustakaan Islam',
            CURRENT_DATE,
            FALSE -- Dokumen arsip fisik belum diverifikasi keabsahan resminya
        );
    END IF;
END $$;

-- --------------------------------------------------------------------
-- 3. EKSTENSI TABEL: public.ddc_references (Kolom Additive Komprehensif)
-- Memisahkan identitas dokumen fisik, asal otoritas bibliografi, dan segmen skema.
-- --------------------------------------------------------------------

-- Relaksasi source_id agar boleh NULL jika otoritas bibliografi rekaman belum dipastikan
ALTER TABLE public.ddc_references 
ALTER COLUMN source_id DROP NOT NULL;

-- Relasi ke dokumen fisik/digital kompilasi dengan proteksi ON DELETE RESTRICT
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS document_source_id UUID NULL 
REFERENCES public.ddc_documents(id) ON DELETE RESTRICT;

-- Asal otoritas bibliografi rekaman (misal: oclc_international, perpusnas_ri, kemenag_depdikbud, unassigned)
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS bibliographic_authority VARCHAR(50) NOT NULL DEFAULT 'unassigned';

-- Judul asli yang diekstrak langsung dari naskah sumber PDF sebelum dinormalisasi
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS raw_heading_pdf TEXT NULL;

-- Kumpulan blok konten terstruktur (JSONB array): catatan ruang lingkup (scope notes),
-- instruksi klasifikasi, contoh klasifikasi, dan referensi silang
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS content_blocks JSONB NOT NULL DEFAULT '[]'::jsonb;

-- Lokasi halaman fisik/dokumen pada berkas PDF sumber
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS source_pdf_page INTEGER NULL;

-- Lokasi halaman dokumen Word/naskah olahan jika tersedia
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS source_word_page INTEGER NULL;

-- Rekam jejak seluruh kemunculan notasi di naskah sumber PDF (JSONB array)
-- Menyimpan: [{ "pdf_page": 1, "word_page": 3, "raw_title": "...", "context": "..." }]
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS source_occurrences JSONB NOT NULL DEFAULT '[]'::jsonb;

-- Identitas segmen/bab naskah sumber (contoh: 'DDC23_SEC_000_099', 'DDC23_SEC_2X0_ISLAM')
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS segment_identifier VARCHAR(100) NULL;

-- Identitas skema sumber ekstraksi (default 'unspecified' untuk mencegah klaim keliru)
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS source_schema VARCHAR(50) NOT NULL DEFAULT 'unspecified';

-- Jenis record: nomor klasifikasi tunggal, rentang angka, notasi tabel, ekspansi khusus, atau entri terpusat
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS record_type VARCHAR(30) NOT NULL DEFAULT 'single_notation';

-- Status pemeriksaan kualitas konten naskah
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS content_review_status VARCHAR(30) NOT NULL DEFAULT 'pending';

-- Penanda apakah record boleh ditampilkan sebagai opsi klasifikasi buku
-- Record rentang (number_range), centered_entry, dan table_notation TIDAK BOLEH menjadi pilihan klasifikasi
ALTER TABLE public.ddc_references
ADD COLUMN IF NOT EXISTS is_classifiable BOOLEAN NOT NULL DEFAULT TRUE;

-- --------------------------------------------------------------------
-- 4. KONSISTENSI 10 KELAS UTAMA, IDENTITAS BIBLIOGRAFI & JEJAK DOKUMEN
-- Menjaga konsistensi 10 kelas utama eksisting (ddc_main_classes).
-- - Batasi UPDATE bibliographic_authority & source_schema hanya pada 10 referensi
--   yang terhubung dengan public.ddc_main_classes.
-- - Relasi sumber dievaluasi pada klausa WHERE (tanpa alias target r pada JOIN .. ON)
--   dan memvalidasi s.source_code = 'OCLC_DDC23' sebelum menetapkan otoritas
--   'oclc_international' dan skema 'oclc_ddc23_summary'.
-- - Tetap batasi perubahan pada kolom yang masih bernilai 'unassigned' atau 'unspecified'.
-- - Hubungkan document_source_id ke DDC_COMPILATION_PDF_000_900 hanya jika masih NULL.
-- - TIDAK MENGUBAH source_id, ddc_code, parent_id, status verifikasi, atau atribut lain.
-- --------------------------------------------------------------------
DO $$
BEGIN
    -- A. Backfill Otoritas Bibliografi & Skema untuk 10 Kelas Utama Berdasarkan Master Sumber OCLC
    UPDATE public.ddc_references r
    SET bibliographic_authority = CASE 
            WHEN r.bibliographic_authority = 'unassigned' THEN 'oclc_international' 
            ELSE r.bibliographic_authority 
        END,
        source_schema = CASE 
            WHEN r.source_schema = 'unspecified' THEN 'oclc_ddc23_summary' 
            ELSE r.source_schema 
        END
    FROM public.ddc_main_classes mc, public.ddc_sources s
    WHERE r.id = mc.reference_id
      AND r.source_id = s.id
      AND s.source_code = 'OCLC_DDC23'
      AND (r.bibliographic_authority = 'unassigned' OR r.source_schema = 'unspecified');

    -- B. Hubungkan 10 Kelas Utama ke Dokumen Kompilasi PDF jika document_source_id belum terisi
    UPDATE public.ddc_references r
    SET document_source_id = d.id
    FROM public.ddc_main_classes mc, public.ddc_documents d
    WHERE r.id = mc.reference_id
      AND d.document_code = 'DDC_COMPILATION_PDF_000_900'
      AND r.document_source_id IS NULL;
END $$;

-- --------------------------------------------------------------------
-- 5. CHECK CONSTRAINTS UNTUK INTEGRITAS RECORD & SKEMA ddc_references
-- Pemeriksaan conrelid memastikan constraint dipasang tepat pada public.ddc_references.
-- --------------------------------------------------------------------
DO $$
BEGIN
    -- A. Validasi Jenis Record
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_record_type' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_record_type
        CHECK (record_type IN ('single_notation', 'number_range', 'table_notation', 'special_expansion', 'centered_entry'));
    END IF;

    -- B. Validasi Status Review Konten
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_review_status' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_review_status
        CHECK (content_review_status IN ('pending', 'reviewed', 'verified', 'flagged'));
    END IF;

    -- C. Validasi Identitas Skema Sumber
    -- 'oclc_ddc23_schedule' dihapus selama belum ada dokumen sumber jadwal lengkap yang terverifikasi.
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_source_schema' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_source_schema
        CHECK (source_schema IN (
            'oclc_ddc23_summary',
            'perpusnas_islam_2024',
            'kemenag_depdikbud_islam_2x',
            'local_classification',
            'compilation_fragment',
            'unspecified'
        ));
    END IF;

    -- D. Validasi Otoritas Bibliografi
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_bibliographic_authority' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_bibliographic_authority
        CHECK (bibliographic_authority IN (
            'oclc_international',
            'perpusnas_ri',
            'kemenag_depdikbud',
            'local_institution',
            'unassigned'
        ));
    END IF;

    -- E. Validasi content_blocks wajib JSONB Array
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_content_blocks_array' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_content_blocks_array
        CHECK (pg_catalog.jsonb_typeof(content_blocks) = 'array');
    END IF;

    -- F. Validasi source_occurrences wajib JSONB Array
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_source_occurrences_array' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_source_occurrences_array
        CHECK (pg_catalog.jsonb_typeof(source_occurrences) = 'array');
    END IF;

    -- G. Validasi Halaman PDF & Word Wajib Positif (> 0)
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_source_pdf_page_positive' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_source_pdf_page_positive
        CHECK (source_pdf_page IS NULL OR source_pdf_page > 0);
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_source_word_page_positive' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_source_word_page_positive
        CHECK (source_word_page IS NULL OR source_word_page > 0);
    END IF;

    -- H. Konsistensi Record: Record struktural (rentang angka, centered entry, tabel pembantu)
    -- TIDAK BOLEH menjadi opsi klasifikasi buku (is_classifiable wajib FALSE)
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_ref_classifiable_consistency' 
          AND conrelid = 'public.ddc_references'::regclass
    ) THEN
        ALTER TABLE public.ddc_references
        ADD CONSTRAINT chk_ddc_ref_classifiable_consistency
        CHECK (NOT (record_type IN ('number_range', 'centered_entry', 'table_notation') AND is_classifiable IS TRUE));
    END IF;
END $$;

-- --------------------------------------------------------------------
-- 6. PEMBARUAN FUNGSI TRIGGER HIERARKI: KOMPATIBILITAS source_id NULL & IS DISTINCT FROM
-- Memperbarui public.validate_ddc_hierarchy_integrity() agar:
-- 1. Mendukung referensi dengan source_id NULL (belum memiliki sumber acuan definitif),
--    namun hanya jika belum diverifikasi (reference_status <> 'verified') dan
--    bibliographic_authority = 'unassigned'.
-- 2. Menolak keras status verified jika source_id IS NULL.
-- 3. Menggunakan (OLD.source_id IS DISTINCT FROM NEW.source_id) agar transisi
--    dari atau ke NULL terdeteksi dengan tepat dalam proteksi UPDATE.
-- 4. Mempertahankan seluruh validasi lama: kedalaman hierarki, pencegahan siklus,
--    keselarasan authority_scope & edition_version, proteksi relasi buku & main classes.
-- 5. Menjaga SECURITY DEFINER dan SET search_path = ''.
-- Catatan: Trigger eksisting trg_validate_ddc_hierarchy dari Migration 13
--          tetap aktif dan otomatis mengarahkan ke fungsi yang diperbarui ini.
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.validate_ddc_hierarchy_integrity()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_source RECORD;
    v_parent RECORD;
    v_curr_id UUID;
    v_loop_counter INT := 0;
    v_child_count INT := 0;
    v_verified_child_count INT := 0;
    v_book_count INT := 0;
    v_main_class_count INT := 0;
    v_summary_count INT := 0;
BEGIN
    -- Transaction-Level Advisory Lock untuk serialisasi validasi hierarki & relasi
    PERFORM pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtext('public.ddc_references_hierarchy_lock'));

    -- A. Validasi Sumber Acuan Otoritatif & Kompatibilitas source_id NULL
    IF NEW.source_id IS NOT NULL THEN
        SELECT id, source_code, authority_scope, edition_or_version, is_verified
        INTO v_source 
        FROM public.ddc_sources 
        WHERE id = NEW.source_id;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Sumber DDC (source_id) tidak ditemukan pada master sumber otoritatif.';
        END IF;

        IF v_source.authority_scope <> NEW.authority_scope OR v_source.edition_or_version <> NEW.edition_version THEN
            RAISE EXCEPTION 'authority_scope (%) dan edition_version (%) tidak cocok dengan sumber acuan (%) versi (%).',
                NEW.authority_scope, NEW.edition_version, v_source.authority_scope, v_source.edition_or_version;
        END IF;

        IF NEW.reference_status = 'verified' AND v_source.is_verified IS FALSE THEN
            RAISE EXCEPTION 'Referensi DDC tidak dapat berstatus verified karena sumber acuan (%) belum diverifikasi keabsahan dokumen resminya.', v_source.source_code;
        END IF;
    ELSE
        -- Aturan ketat saat source_id NULL:
        -- - Referensi dengan source_id NULL tidak boleh berstatus verified
        -- - Izinkan hanya referensi yang belum verified dan bibliographic_authority = 'unassigned'
        IF NEW.reference_status = 'verified' THEN
            RAISE EXCEPTION 'Referensi DDC tidak dapat berstatus verified tanpa sumber otoritatif (source_id tidak boleh NULL).';
        END IF;

        IF NEW.bibliographic_authority <> 'unassigned' THEN
            RAISE EXCEPTION 'Referensi DDC tanpa sumber (source_id NULL) hanya diizinkan dengan bibliographic_authority = unassigned, bukan (%).', NEW.bibliographic_authority;
        END IF;
    END IF;

    -- B. Validasi Relasi Parent & Integritas Pohon Hierarki
    IF NEW.parent_id IS NOT NULL THEN
        IF NEW.id IS NOT NULL AND NEW.parent_id = NEW.id THEN
            RAISE EXCEPTION 'Node DDC tidak dapat menjadikan dirinya sendiri sebagai induk.';
        END IF;

        SELECT id, parent_id, authority_scope, edition_version, is_active, reference_status
        INTO v_parent 
        FROM public.ddc_references 
        WHERE id = NEW.parent_id;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Parent DDC reference ID tidak ditemukan.';
        END IF;

        IF v_parent.authority_scope <> NEW.authority_scope OR v_parent.edition_version <> NEW.edition_version THEN
            RAISE EXCEPTION 'Node turunan harus memiliki authority_scope dan edition_version yang sama dengan induknya.';
        END IF;

        IF NEW.reference_status = 'verified' THEN
            IF v_parent.is_active IS FALSE OR v_parent.reference_status <> 'verified' THEN
                RAISE EXCEPTION 'Referensi DDC berstatus verified hanya boleh mempunyai induk yang aktif dan berstatus verified.';
            END IF;
        END IF;

        v_curr_id := v_parent.parent_id;
        WHILE v_curr_id IS NOT NULL LOOP
            v_loop_counter := v_loop_counter + 1;
            IF v_loop_counter > 50 THEN
                RAISE EXCEPTION 'Kedalaman hierarki DDC melebihi batas aman 50 level.';
            END IF;

            IF v_curr_id = NEW.id THEN
                RAISE EXCEPTION 'Terdeteksi siklus relasi: node DDC tidak dapat menjadi anak dari cabangnya sendiri.';
            END IF;

            SELECT parent_id INTO v_curr_id FROM public.ddc_references WHERE id = v_curr_id;
        END LOOP;
    END IF;

    -- C. Proteksi Mutasi Identitas dan Hierarki Referensi Terpakai (Operasi UPDATE)
    IF TG_OP = 'UPDATE' THEN
        -- Proteksi Perubahan Status Induk jika Memiliki Turunan Verified
        IF (OLD.reference_status = 'verified' AND NEW.reference_status <> 'verified') OR
           (OLD.is_active IS TRUE AND NEW.is_active IS FALSE) THEN
            
            SELECT pg_catalog.count(*) INTO v_verified_child_count 
            FROM public.ddc_references 
            WHERE parent_id = OLD.id AND reference_status = 'verified' AND is_active IS TRUE;

            IF v_verified_child_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH STATUS INDUK: Referensi ini memiliki % turunan berstatus verified & aktif.', v_verified_child_count;
            END IF;
        END IF;

        -- Proteksi Identitas dan Hierarki Referensi Terpakai
        -- Menggunakan IS DISTINCT FROM untuk mendeteksi perubahan nilai NULL secara akurat
        IF (OLD.ddc_code <> NEW.ddc_code) OR 
           (OLD.authority_scope <> NEW.authority_scope) OR 
           (OLD.edition_version <> NEW.edition_version) OR 
           (OLD.source_id IS DISTINCT FROM NEW.source_id) OR
           (OLD.notation_level <> NEW.notation_level) OR
           (OLD.parent_id IS DISTINCT FROM NEW.parent_id) THEN
            
            SELECT pg_catalog.count(*) INTO v_child_count 
            FROM public.ddc_references 
            WHERE parent_id = OLD.id;

            IF v_child_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH IDENTITAS ATAU HIERARKI: Notasi ini telah memiliki % cabang turunan.', v_child_count;
            END IF;

            SELECT pg_catalog.count(*) INTO v_book_count 
            FROM public.books 
            WHERE ddc_reference_id = OLD.id;

            IF v_book_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH IDENTITAS ATAU HIERARKI: Notasi ini telah ditautkan pada % judul buku di katalog.', v_book_count;
            END IF;

            SELECT pg_catalog.count(*) INTO v_main_class_count 
            FROM public.ddc_main_classes 
            WHERE reference_id = OLD.id;

            IF v_main_class_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH IDENTITAS ATAU HIERARKI: Notasi ini telah terikat sebagai 10 Kelas Utama DDC.';
            END IF;

            SELECT pg_catalog.count(*) INTO v_summary_count 
            FROM public.ddc_summary_labels 
            WHERE reference_id = OLD.id;

            IF v_summary_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH IDENTITAS ATAU HIERARKI: Notasi ini memiliki % tajuk ringkasan terkait.', v_summary_count;
            END IF;
        END IF;
    END IF;

    NEW.updated_at := pg_catalog.now();
    RETURN NEW;
END;
$$;

-- --------------------------------------------------------------------
-- 7. INDEKS BARU UNTUK EFISIENSI QUERY & PENELUSURAN DDC KOMPREHENSIF
-- --------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_ddc_ref_classifiable 
    ON public.ddc_references(is_classifiable, record_type);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_review_status 
    ON public.ddc_references(content_review_status);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_authority 
    ON public.ddc_references(bibliographic_authority, source_schema);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_document_source 
    ON public.ddc_references(document_source_id);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_pdf_page 
    ON public.ddc_references(source_pdf_page);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_content_blocks 
    ON public.ddc_references USING GIN (content_blocks);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_source_occurrences 
    ON public.ddc_references USING GIN (source_occurrences);

-- --------------------------------------------------------------------
-- 8. TABEL BARU: public.ddc_unreconciled_blocks
-- Mempertahankan teks naskah PDF asli yang belum dapat dipetakan secara otomatis
-- ke nomor klasifikasi tertentu.
-- - document_id mengarah ke public.ddc_documents (ON DELETE RESTRICT)
-- - source_id (otoritas bibliografi) bersifat NULLABLE dengan ON DELETE RESTRICT
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_unreconciled_blocks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    document_id UUID NOT NULL REFERENCES public.ddc_documents(id) ON DELETE RESTRICT,
    source_id UUID NULL REFERENCES public.ddc_sources(id) ON DELETE RESTRICT,
    pdf_page INTEGER NOT NULL CHECK (pdf_page > 0),
    word_page INTEGER NULL CHECK (word_page IS NULL OR word_page > 0),
    block_type VARCHAR(50) NOT NULL DEFAULT 'unassigned_text'
        CHECK (block_type IN ('unassigned_text', 'header_block', 'scope_note_orphan', 'table_fragment', 'editorial_note', 'instructional_text')),
    raw_text TEXT NOT NULL,
    normalized_snippet TEXT NULL,
    suggested_ddc_code VARCHAR(50) NULL,
    candidate_reference_id UUID NULL REFERENCES public.ddc_references(id) ON DELETE RESTRICT,
    reconciliation_status VARCHAR(30) NOT NULL DEFAULT 'pending_review'
        CHECK (reconciliation_status IN ('pending_review', 'reconciled', 'ignored', 'discarded')),
    reconciled_by UUID NULL REFERENCES public.profiles(id) ON DELETE RESTRICT,
    reconciled_at TIMESTAMPTZ NULL,
    notes TEXT NULL,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),

    CONSTRAINT chk_ddc_unrec_metadata_object CHECK (pg_catalog.jsonb_typeof(metadata) = 'object'),
    -- Validasi Konsistensi Rekonsiliasi: Jika reconciliation_status = 'reconciled',
    -- candidate_reference_id, reconciled_by, dan reconciled_at WAJIB terisi lengkap.
    -- Status lain (pending_review, ignored, discarded) tidak mewajibkan ketiga field tersebut.
    CONSTRAINT chk_ddc_unrec_reconciled_consistency CHECK (
        (reconciliation_status = 'reconciled' AND candidate_reference_id IS NOT NULL AND reconciled_by IS NOT NULL AND reconciled_at IS NOT NULL)
        OR (reconciliation_status <> 'reconciled')
    )
);

CREATE INDEX IF NOT EXISTS idx_ddc_unrec_document_page 
    ON public.ddc_unreconciled_blocks(document_id, pdf_page);

CREATE INDEX IF NOT EXISTS idx_ddc_unrec_status 
    ON public.ddc_unreconciled_blocks(reconciliation_status);

CREATE INDEX IF NOT EXISTS idx_ddc_unrec_candidate_ref 
    ON public.ddc_unreconciled_blocks(candidate_reference_id);

CREATE INDEX IF NOT EXISTS idx_ddc_unrec_metadata 
    ON public.ddc_unreconciled_blocks USING GIN (metadata);

-- Idempotent Constraint Check untuk ddc_unreconciled_blocks
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint 
        WHERE conname = 'chk_ddc_unrec_reconciled_consistency' 
          AND conrelid = 'public.ddc_unreconciled_blocks'::regclass
    ) THEN
        ALTER TABLE public.ddc_unreconciled_blocks
        ADD CONSTRAINT chk_ddc_unrec_reconciled_consistency
        CHECK (
            (reconciliation_status = 'reconciled' AND candidate_reference_id IS NOT NULL AND reconciled_by IS NOT NULL AND reconciled_at IS NOT NULL)
            OR (reconciliation_status <> 'reconciled')
        );
    END IF;
END $$;

-- --------------------------------------------------------------------
-- 9. KETAHANAN TRIGGER: MEKANISME IDEMPOTENT DENGAN NAMA FUNGSI TERISOLASI
-- Menggunakan nama fungsi spesifik 'handle_ddc_comprehensive_updated_at'
-- untuk mengisolasi logika timestamp entitas Migration 14 tanpa risiko
-- menimpa atau bertabrakan dengan fungsi generik 'handle_updated_at' di skema lain.
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.handle_ddc_comprehensive_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    NEW.updated_at := pg_catalog.now();
    RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION public.handle_ddc_comprehensive_updated_at() FROM PUBLIC, anon, authenticated;

DO $$
BEGIN
    -- Trigger updated_at untuk public.ddc_documents
    IF NOT EXISTS (
        SELECT 1 FROM pg_trigger 
        WHERE tgname = 'trg_ddc_documents_updated_at' 
          AND tgrelid = 'public.ddc_documents'::regclass
    ) THEN
        CREATE TRIGGER trg_ddc_documents_updated_at
            BEFORE UPDATE ON public.ddc_documents
            FOR EACH ROW
            EXECUTE FUNCTION public.handle_ddc_comprehensive_updated_at();
    END IF;

    -- Trigger updated_at untuk public.ddc_unreconciled_blocks
    IF NOT EXISTS (
        SELECT 1 FROM pg_trigger 
        WHERE tgname = 'trg_ddc_unreconciled_updated_at' 
          AND tgrelid = 'public.ddc_unreconciled_blocks'::regclass
    ) THEN
        CREATE TRIGGER trg_ddc_unreconciled_updated_at
            BEFORE UPDATE ON public.ddc_unreconciled_blocks
            FOR EACH ROW
            EXECUTE FUNCTION public.handle_ddc_comprehensive_updated_at();
    END IF;
END $$;

-- --------------------------------------------------------------------
-- 10. DUA LAPISAN KEAMANAN: HAK AKSES SQL (GRANT) & ROW LEVEL SECURITY (RLS)
--
-- CATATAN ARSITEKTUR KEAMANAN DATABASE:
-- - Hak TRUNCATE dan wewenang superuser berada pada lapisan Database Privileges
--   (PostgreSQL DCL) dan tidak dapat dibatasi oleh RLS.
-- - Hak DELETE secara tegas DILENGKAPI DENGAN REVOKE dari seluruh pengguna aplikasi.
-- - Penolakan Total Pengunjung Anonim (anon):
--   Lapisan SQL Privilege mencabut seluruh hak akses dari role anon (`REVOKE ALL FROM anon`).
--   Pengunjung tanpa sesi login ditolak total dan tidak dapat membaca tabel ini.
-- - Akses Terautentikasi (authenticated):
--   `public.ddc_documents` dapat dibaca oleh member & librarian terautentikasi untuk kebutuhan
--   penelusuran katalog dan referensi naskah resmi, namun hanya librarian yang dapat INSERT/UPDATE.
--   `public.ddc_unreconciled_blocks` (teks mentah yang belum direkonsiliasi) sepenuhnya DIBATASI
--   bahkan untuk SELECT hanya boleh diakses oleh pustakawan (`public.is_librarian()`).
-- --------------------------------------------------------------------

-- A. Hak Akses SQL (GRANT/REVOKE) untuk public.ddc_documents
REVOKE ALL ON public.ddc_documents FROM PUBLIC, anon, authenticated;
GRANT SELECT ON public.ddc_documents TO authenticated;
GRANT INSERT, UPDATE ON public.ddc_documents TO authenticated;

-- Hak Akses SQL (GRANT/REVOKE) untuk public.ddc_unreconciled_blocks
REVOKE ALL ON public.ddc_unreconciled_blocks FROM PUBLIC, anon, authenticated;
GRANT SELECT, INSERT, UPDATE ON public.ddc_unreconciled_blocks TO authenticated;

-- DILARANG MEMBERIKAN DELETE MAUPUN TRUNCATE KEPADA PENGGUNA APLIKASI

-- B. Row Level Security (RLS) untuk public.ddc_documents
ALTER TABLE public.ddc_documents ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ddc_documents_select_authenticated" ON public.ddc_documents;
CREATE POLICY "ddc_documents_select_authenticated" ON public.ddc_documents 
FOR SELECT TO authenticated USING (true);

DROP POLICY IF EXISTS "ddc_documents_insert_librarian" ON public.ddc_documents;
CREATE POLICY "ddc_documents_insert_librarian" ON public.ddc_documents 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

DROP POLICY IF EXISTS "ddc_documents_update_librarian" ON public.ddc_documents;
CREATE POLICY "ddc_documents_update_librarian" ON public.ddc_documents 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

-- C. Row Level Security (RLS) untuk public.ddc_unreconciled_blocks
ALTER TABLE public.ddc_unreconciled_blocks ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "ddc_unreconciled_select_librarian" ON public.ddc_unreconciled_blocks;
CREATE POLICY "ddc_unreconciled_select_librarian" ON public.ddc_unreconciled_blocks 
FOR SELECT TO authenticated USING (public.is_librarian());

DROP POLICY IF EXISTS "ddc_unreconciled_insert_librarian" ON public.ddc_unreconciled_blocks;
CREATE POLICY "ddc_unreconciled_insert_librarian" ON public.ddc_unreconciled_blocks 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

DROP POLICY IF EXISTS "ddc_unreconciled_update_librarian" ON public.ddc_unreconciled_blocks;
CREATE POLICY "ddc_unreconciled_update_librarian" ON public.ddc_unreconciled_blocks 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

-- ====================================================================
-- AKHIR BERKAS MIGRASI 14 (AUDIT TRIGGER VERSI 3.4)
-- ====================================================================
