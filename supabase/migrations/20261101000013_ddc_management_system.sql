-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 13: Sistem DDC Management & Klasifikasi Multi-Otoritas
-- Versi: 3.2 (Selective Advisory Lock, Mandatory Verified Ref Link for Verification, RLS History)
-- ====================================================================

-- --------------------------------------------------------------------
-- 1. TABEL: public.ddc_sources (Master Sumber Otoritas Bibliografi)
-- CATATAN PERIZINAN & KEABSAHAN DOKUMEN:
-- Kolom `is_verified` menandakan keabsahan dan kelengkapan fisik dokumen sumber.
-- Verifikasi keaslian dokumen TIDAK SAMA dengan izin reproduksi/distribusi
-- materi berhak cipta. Materi berhak cipta resmi tetap memerlukan lisensi/izin
-- dari pemilik hak cipta masing-masing (misal OCLC WebDewey).
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_sources (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_code VARCHAR(50) UNIQUE NOT NULL,      -- 'OCLC_DDC23', 'PERPUSNAS_2024'
    source_name TEXT NOT NULL,                     -- 'OCLC Online Computer Library Center'
    document_title TEXT NOT NULL,                  -- 'Dewey Decimal Classification Edition 23'
    edition_or_version VARCHAR(50) NOT NULL,       -- '23'
    authority_scope VARCHAR(30) NOT NULL 
        CHECK (authority_scope IN ('international_standard', 'national_adaptation', 'local_library')),
    document_url TEXT NULL,
    location_info TEXT NULL,                       -- 'OCLC DDC 23 Summaries (Vol. 1)'
    access_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,    -- True hanya jika dokumen asli lengkap telah diverifikasi keabsahannya
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now()
);

-- --------------------------------------------------------------------
-- 2. TABEL: public.ddc_references (Master Klasifikasi Notasi Tunggal)
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_references (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    source_id UUID NOT NULL REFERENCES public.ddc_sources(id) ON DELETE RESTRICT,
    authority_scope VARCHAR(30) NOT NULL,
    edition_version VARCHAR(50) NOT NULL,
    ddc_code VARCHAR(50) NOT NULL,            -- '000', '080', '297', '813.54'
    canonical_heading_id TEXT NOT NULL,       -- Tajuk kanonikal Bahasa Indonesia
    canonical_heading_en TEXT NULL,           -- Tajuk kanonikal Bahasa Inggris
    notation_level INTEGER NOT NULL CHECK (notation_level >= 1 AND notation_level <= 5),
    parent_id UUID NULL REFERENCES public.ddc_references(id) ON DELETE RESTRICT,
    reference_status VARCHAR(30) NOT NULL DEFAULT 'pending_human_verification'
        CHECK (reference_status IN ('verified', 'pending_human_verification', 'deprecated')),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,  -- Mekanisme arsip aman (soft archive)
    notes TEXT NULL,
    verified_by UUID NULL REFERENCES public.profiles(id) ON DELETE SET NULL,
    verified_at TIMESTAMPTZ NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),

    -- Composite Uniqueness: Menjamin notasi unik per otoritas & edisi
    CONSTRAINT uq_ddc_reference_notation UNIQUE (authority_scope, edition_version, ddc_code)
);

CREATE INDEX IF NOT EXISTS idx_ddc_ref_lookup ON public.ddc_references(authority_scope, edition_version, ddc_code);
CREATE INDEX IF NOT EXISTS idx_ddc_ref_parent ON public.ddc_references(parent_id);
CREATE INDEX IF NOT EXISTS idx_ddc_ref_active ON public.ddc_references(is_active, reference_status);

-- --------------------------------------------------------------------
-- 3. TABEL: public.ddc_main_classes (10 Kelas Utama Berelasi ke Master)
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_main_classes (
    class_number VARCHAR(10) PRIMARY KEY,     -- '000', '100', '200', ..., '900'
    class_range VARCHAR(20) NOT NULL,         -- '000-099', '100-199', ..., '900-999'
    title_id TEXT NOT NULL,                   -- 'Komputer, informasi & karya umum'
    title_en TEXT NOT NULL,                   -- 'Computer science, information & general works'
    reference_id UUID UNIQUE NOT NULL REFERENCES public.ddc_references(id) ON DELETE RESTRICT,
    description TEXT NULL,
    display_order INTEGER NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now()
);

-- --------------------------------------------------------------------
-- 4. TABEL: public.ddc_summary_labels (Tajuk Penelusuran Ringkasan DDC)
-- --------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.ddc_summary_labels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    reference_id UUID NOT NULL REFERENCES public.ddc_references(id) ON DELETE RESTRICT,
    summary_tier INTEGER NOT NULL CHECK (summary_tier IN (1, 2, 3)), -- 1: 10 Kelas, 2: 100 Divisi, 3: 1000 Seksi
    heading_id TEXT NOT NULL,                 -- Contoh Tier 2 untuk 080: 'Koleksi umum'
    heading_en TEXT NOT NULL,                 -- Contoh Tier 2 untuk 080: 'General collections'
    created_at TIMESTAMPTZ NOT NULL DEFAULT pg_catalog.now(),

    CONSTRAINT uq_ddc_summary_tier UNIQUE (reference_id, summary_tier)
);

CREATE INDEX IF NOT EXISTS idx_ddc_summary_ref ON public.ddc_summary_labels(reference_id, summary_tier);

-- --------------------------------------------------------------------
-- 5. RELASI PADA TABEL KOLEKSI: public.books (Kategori TIDAK DIUBAH)
-- --------------------------------------------------------------------
ALTER TABLE public.books 
ADD COLUMN IF NOT EXISTS ddc_reference_id UUID NULL REFERENCES public.ddc_references(id) ON DELETE RESTRICT;

CREATE INDEX IF NOT EXISTS idx_books_ddc_reference ON public.books(ddc_reference_id);

-- --------------------------------------------------------------------
-- 6. DUA LAPISAN KEAMANAN: HAK AKSES SQL (GRANT) & POLICIES (RLS)
-- --------------------------------------------------------------------

-- A. Lapisan 1: SQL Privileges (GRANT)
REVOKE ALL ON public.ddc_sources FROM PUBLIC, anon, authenticated;
REVOKE ALL ON public.ddc_references FROM PUBLIC, anon, authenticated;
REVOKE ALL ON public.ddc_main_classes FROM PUBLIC, anon, authenticated;
REVOKE ALL ON public.ddc_summary_labels FROM PUBLIC, anon, authenticated;
REVOKE ALL ON public.ddc_change_history FROM PUBLIC, anon, authenticated;

-- Hak SELECT terbuka bagi seluruh pengguna terautentikasi (member & librarian)
GRANT SELECT ON public.ddc_sources TO authenticated;
GRANT SELECT ON public.ddc_references TO authenticated;
GRANT SELECT ON public.ddc_main_classes TO authenticated;
GRANT SELECT ON public.ddc_summary_labels TO authenticated;

-- Hak SELECT dan INSERT untuk audit log DDC (Disaring oleh RLS public.is_librarian())
GRANT SELECT, INSERT ON public.ddc_change_history TO authenticated;

-- Hak INSERT dan UPDATE hanya untuk authenticated (disaring oleh RLS public.is_librarian())
GRANT INSERT, UPDATE ON public.ddc_sources TO authenticated;
GRANT INSERT, UPDATE ON public.ddc_references TO authenticated;
GRANT INSERT, UPDATE ON public.ddc_main_classes TO authenticated;
GRANT INSERT, UPDATE ON public.ddc_summary_labels TO authenticated;

-- DILARANG MEMBERIKAN DELETE ATAU TRUNCATE KEPADA PENGGUNA APLIKASI

-- B. Lapisan 2: Row Level Security (RLS)
ALTER TABLE public.ddc_sources ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_references ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_main_classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_summary_labels ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.ddc_change_history ENABLE ROW LEVEL SECURITY;

-- Policy SELECT
CREATE POLICY "ddc_sources_select" ON public.ddc_sources FOR SELECT TO authenticated USING (true);
CREATE POLICY "ddc_references_select" ON public.ddc_references FOR SELECT TO authenticated USING (true);
CREATE POLICY "ddc_main_classes_select" ON public.ddc_main_classes FOR SELECT TO authenticated USING (true);
CREATE POLICY "ddc_summary_labels_select" ON public.ddc_summary_labels FOR SELECT TO authenticated USING (true);
CREATE POLICY "ddc_history_select_librarian" ON public.ddc_change_history FOR SELECT TO authenticated USING (public.is_librarian());

-- Policy INSERT (Hanya Pustakawan)
CREATE POLICY "ddc_sources_insert_librarian" ON public.ddc_sources 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_references_insert_librarian" ON public.ddc_references 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_main_classes_insert_librarian" ON public.ddc_main_classes 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_summary_labels_insert_librarian" ON public.ddc_summary_labels 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_history_insert_librarian" ON public.ddc_change_history 
FOR INSERT TO authenticated WITH CHECK (public.is_librarian());

-- Policy UPDATE (Hanya Pustakawan)
CREATE POLICY "ddc_sources_update_librarian" ON public.ddc_sources 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_references_update_librarian" ON public.ddc_references 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_main_classes_update_librarian" ON public.ddc_main_classes 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

CREATE POLICY "ddc_summary_labels_update_librarian" ON public.ddc_summary_labels 
FOR UPDATE TO authenticated USING (public.is_librarian()) WITH CHECK (public.is_librarian());

-- --------------------------------------------------------------------
-- 7. FUNGSI VALIDASI SUMBER: PERLINDUNGAN IDENTITAS & VERIFIKASI SUMBER
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.validate_ddc_source_integrity()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_ref_count INT := 0;
    v_verified_ref_count INT := 0;
BEGIN
    -- Advisory Lock bersama dengan validasi hierarki & relasi
    PERFORM pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtext('public.ddc_references_hierarchy_lock'));

    IF TG_OP = 'UPDATE' THEN
        -- 1. Tolak perubahan is_verified TRUE menjadi FALSE jika ada referensi verified yang bergantung pada sumber ini
        IF OLD.is_verified IS TRUE AND NEW.is_verified IS FALSE THEN
            SELECT pg_catalog.count(*) INTO v_verified_ref_count 
            FROM public.ddc_references 
            WHERE source_id = OLD.id AND reference_status = 'verified';

            IF v_verified_ref_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MEMBATALKAN VERIFIKASI SUMBER: Terdapat % referensi berstatus verified yang bergantung pada sumber ini.', v_verified_ref_count;
            END IF;
        END IF;

        -- 2. Jangan izinkan perubahan identitas sumber (source_code, authority_scope, edition_or_version) yang sudah digunakan
        IF (OLD.source_code <> NEW.source_code) OR 
           (OLD.authority_scope <> NEW.authority_scope) OR 
           (OLD.edition_or_version <> NEW.edition_or_version) THEN
            
            SELECT pg_catalog.count(*) INTO v_ref_count 
            FROM public.ddc_references 
            WHERE source_id = OLD.id;

            IF v_ref_count > 0 THEN
                RAISE EXCEPTION 'DILARANG MENGUBAH IDENTITAS SUMBER: Sumber ini telah digunakan oleh % notasi pada ddc_references.', v_ref_count;
            END IF;
        END IF;
    END IF;

    NEW.updated_at := pg_catalog.now();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_validate_ddc_source ON public.ddc_sources;
CREATE TRIGGER trg_validate_ddc_source
    BEFORE INSERT OR UPDATE ON public.ddc_sources
    FOR EACH ROW
    EXECUTE FUNCTION public.validate_ddc_source_integrity();

-- --------------------------------------------------------------------
-- 8. FUNGSI VALIDASI HIERARKI DDC DENGAN ADVISORY LOCK & PERLINDUNGAN RELASI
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
        IF (OLD.ddc_code <> NEW.ddc_code) OR 
           (OLD.authority_scope <> NEW.authority_scope) OR 
           (OLD.edition_version <> NEW.edition_version) OR 
           (OLD.source_id <> NEW.source_id) OR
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

DROP TRIGGER IF EXISTS trg_validate_ddc_hierarchy ON public.ddc_references;
CREATE TRIGGER trg_validate_ddc_hierarchy
    BEFORE INSERT OR UPDATE ON public.ddc_references
    FOR EACH ROW
    EXECUTE FUNCTION public.validate_ddc_hierarchy_integrity();

-- --------------------------------------------------------------------
-- 9. FUNGSI VALIDASI KONSISTENSI DDC MAIN CLASSES (10 KELAS UTAMA)
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.validate_ddc_main_class_alignment()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_ref RECORD;
    v_expected_range TEXT;
    v_expected_order INT;
BEGIN
    PERFORM pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtext('public.ddc_references_hierarchy_lock'));

    IF NEW.class_number NOT IN ('000', '100', '200', '300', '400', '500', '600', '700', '800', '900') THEN
        RAISE EXCEPTION 'class_number (%) tidak valid. Hanya diizinkan: 000, 100, 200, 300, 400, 500, 600, 700, 800, 900.', NEW.class_number;
    END IF;

    CASE NEW.class_number
        WHEN '000' THEN v_expected_range := '000-099';
        WHEN '100' THEN v_expected_range := '100-199';
        WHEN '200' THEN v_expected_range := '200-299';
        WHEN '300' THEN v_expected_range := '300-399';
        WHEN '400' THEN v_expected_range := '400-499';
        WHEN '500' THEN v_expected_range := '500-599';
        WHEN '600' THEN v_expected_range := '600-699';
        WHEN '700' THEN v_expected_range := '700-799';
        WHEN '800' THEN v_expected_range := '800-899';
        WHEN '900' THEN v_expected_range := '900-999';
    END CASE;

    IF NEW.class_range <> v_expected_range THEN
        RAISE EXCEPTION 'class_range (%) tidak sesuai untuk class_number (%). Seharusnya (%).', NEW.class_range, NEW.class_number, v_expected_range;
    END IF;

    v_expected_order := (CAST(NEW.class_number AS INTEGER) / 100) + 1;
    IF NEW.display_order <> v_expected_order THEN
        RAISE EXCEPTION 'display_order (%) tidak konsisten untuk kelas (%). Seharusnya (%).', NEW.display_order, NEW.class_number, v_expected_order;
    END IF;

    -- Validasi keterikatan referensi dan sumber OCLC_DDC23
    SELECT r.id, r.ddc_code, r.source_id, r.authority_scope, r.edition_version, r.notation_level, r.reference_status, r.is_active,
           s.source_code, s.is_verified
    INTO v_ref 
    FROM public.ddc_references r
    JOIN public.ddc_sources s ON s.id = r.source_id
    WHERE r.id = NEW.reference_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'Reference ID (%) pada main class tidak ditemukan di public.ddc_references.', NEW.reference_id;
    END IF;

    IF v_ref.ddc_code <> NEW.class_number THEN
        RAISE EXCEPTION 'class_number (%) tidak cocok dengan kode notasi pada ddc_references (%).', NEW.class_number, v_ref.ddc_code;
    END IF;

    IF v_ref.notation_level <> 1 THEN
        RAISE EXCEPTION 'Node ddc_references acuan untuk kelas utama harus memiliki notation_level = 1.';
    END IF;

    IF v_ref.authority_scope <> 'international_standard' OR v_ref.edition_version <> '23' THEN
        RAISE EXCEPTION '10 Kelas Utama DDC harus mengacu pada authority_scope = international_standard dan edition_version = 23.';
    END IF;

    IF v_ref.reference_status <> 'verified' THEN
        RAISE EXCEPTION 'Node ddc_references acuan untuk kelas utama (%) harus berstatus verified.', NEW.class_number;
    END IF;

    IF v_ref.is_active IS NOT TRUE THEN
        RAISE EXCEPTION 'Node ddc_references acuan untuk kelas utama (%) harus aktif (is_active = TRUE).', NEW.class_number;
    END IF;

    IF v_ref.source_code <> 'OCLC_DDC23' THEN
        RAISE EXCEPTION 'Sumber acuan kelas utama (%) wajib ber-source_code = OCLC_DDC23.', NEW.class_number;
    END IF;

    IF v_ref.is_verified IS NOT TRUE THEN
        RAISE EXCEPTION 'Sumber acuan OCLC_DDC23 untuk kelas utama (%) harus berstatus is_verified = TRUE.', NEW.class_number;
    END IF;

    NEW.updated_at := pg_catalog.now();
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_validate_ddc_main_class ON public.ddc_main_classes;
CREATE TRIGGER trg_validate_ddc_main_class
    BEFORE INSERT OR UPDATE ON public.ddc_main_classes
    FOR EACH ROW
    EXECUTE FUNCTION public.validate_ddc_main_class_alignment();

-- --------------------------------------------------------------------
-- 9.B FUNGSI VALIDASI SUMMARY LABELS DENGAN ADVISORY LOCK
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.validate_ddc_summary_label_integrity()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    -- Shared transaction advisory lock sebelum INSERT dan UPDATE
    PERFORM pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtext('public.ddc_references_hierarchy_lock'));
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_validate_ddc_summary_label ON public.ddc_summary_labels;
CREATE TRIGGER trg_validate_ddc_summary_label
    BEFORE INSERT OR UPDATE ON public.ddc_summary_labels
    FOR EACH ROW
    EXECUTE FUNCTION public.validate_ddc_summary_label_integrity();

-- --------------------------------------------------------------------
-- 10. FUNGSI SINKRONISASI BUKU, RESET STATUS VERIFIKASI & AUDIT TUNGGAL
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.sync_book_ddc_consistency()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
DECLARE
    v_ref RECORD;
    v_actor_id UUID := auth.uid();
    v_actor_name TEXT;
    v_action_desc TEXT;
    v_ddc_changed BOOLEAN := FALSE;
    v_verifying_now BOOLEAN := FALSE;
BEGIN
    -- 1. Deteksi perubahan DDC / status verifikasi
    IF TG_OP = 'INSERT' THEN
        NEW.ddc_status := 'unverified';
        NEW.ddc_verified_by := NULL;
        NEW.ddc_verified_at := NULL;

        IF NEW.ddc_reference_id IS NOT NULL OR NEW.ddc_number IS NOT NULL THEN
            v_ddc_changed := TRUE;
        END IF;
    ELSIF TG_OP = 'UPDATE' THEN
        -- Deteksi perubahan notasi DDC
        IF (OLD.ddc_reference_id IS DISTINCT FROM NEW.ddc_reference_id) OR
           (OLD.ddc_number IS DISTINCT FROM NEW.ddc_number) THEN
            v_ddc_changed := TRUE;
            NEW.ddc_status := 'unverified';
            NEW.ddc_verified_by := NULL;
            NEW.ddc_verified_at := NULL;
        END IF;

        -- Deteksi tindakan verifikasi eksplisit oleh librarian
        IF OLD.ddc_status IS DISTINCT FROM 'verified' AND NEW.ddc_status = 'verified' THEN
            v_verifying_now := TRUE;
        END IF;

        -- Jika status berubah menjadi unverified atau rejected: Kosongkan verifikator
        IF NEW.ddc_status IN ('unverified', 'rejected') THEN
            NEW.ddc_verified_by := NULL;
            NEW.ddc_verified_at := NULL;
        END IF;

        -- Jika status tetap verified dan DDC tidak berubah (misal edit metadata biasa):
        IF OLD.ddc_status = 'verified' AND NEW.ddc_status = 'verified' AND NOT v_ddc_changed THEN
            NEW.ddc_verified_by := OLD.ddc_verified_by;
            NEW.ddc_verified_at := OLD.ddc_verified_at;
        END IF;
    END IF;

    -- SELECTIVE ADVISORY LOCK: Hanya jika terjadi perubahan DDC atau tindakan verifikasi
    IF (v_ddc_changed OR v_verifying_now) THEN
        PERFORM pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtext('public.ddc_references_hierarchy_lock'));
    END IF;

    -- A. Logika penetapan DDC pada buku
    IF v_ddc_changed AND NEW.ddc_reference_id IS NOT NULL THEN
        SELECT id, ddc_code, canonical_heading_id, reference_status, is_active 
        INTO v_ref 
        FROM public.ddc_references 
        WHERE id = NEW.ddc_reference_id;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Referensi DDC yang dipilih tidak valid atau tidak ditemukan.';
        END IF;

        IF v_ref.is_active IS FALSE OR v_ref.reference_status = 'deprecated' THEN
            RAISE EXCEPTION 'Referensi DDC (%) berstatus tidak aktif atau deprecated dan tidak dapat digunakan untuk klasifikasi baru.', v_ref.ddc_code;
        END IF;

        NEW.ddc_number := v_ref.ddc_code;

        IF NEW.ddc_subject_label IS NULL OR pg_catalog.btrim(NEW.ddc_subject_label) = '' THEN
            NEW.ddc_subject_label := v_ref.canonical_heading_id;
        END IF;
    END IF;

    -- B. Validasi Eksplisit saat Verifikasi DDC Buku (UPDATE terpisah oleh Librarian)
    IF v_verifying_now THEN
        IF NOT public.is_librarian() THEN
            RAISE EXCEPTION 'Status klasifikasi buku verified hanya dapat ditetapkan oleh pustakawan terverifikasi.';
        END IF;

        -- Wajibkan ddc_reference_id mengarah pada referensi yang aktif dan verified
        IF NEW.ddc_reference_id IS NULL THEN
            RAISE EXCEPTION 'Buku tidak dapat diverifikasi tanpa tautan referensi master DDC (ddc_reference_id). Silakan tautkan referensi DDC yang aktif dan verified terlebih dahulu.';
        END IF;

        SELECT reference_status, is_active, ddc_code INTO v_ref 
        FROM public.ddc_references 
        WHERE id = NEW.ddc_reference_id;

        IF NOT FOUND THEN
            RAISE EXCEPTION 'Referensi DDC acuan tidak ditemukan.';
        END IF;

        IF v_ref.is_active IS FALSE OR v_ref.reference_status <> 'verified' THEN
            RAISE EXCEPTION 'Buku tidak dapat diverifikasi karena referensi DDC acuan (%) tidak aktif atau belum berstatus verified.', v_ref.ddc_code;
        END IF;

        -- Abaikan input frontend, gunakan auth.uid() dan waktu database
        NEW.ddc_verified_by := v_actor_id;
        NEW.ddc_verified_at := pg_catalog.now();
    END IF;

    -- C. Pencatatan Audit Log DDC (UPDATE sahaja, Mencegah Audit Ganda)
    IF TG_OP = 'UPDATE' THEN
        IF (OLD.ddc_number IS DISTINCT FROM NEW.ddc_number) OR 
           (OLD.ddc_reference_id IS DISTINCT FROM NEW.ddc_reference_id) OR
           (OLD.ddc_status IS DISTINCT FROM NEW.ddc_status) THEN
            
            SELECT display_name INTO v_actor_name 
            FROM public.profiles 
            WHERE id = v_actor_id;

            IF v_actor_name IS NULL OR pg_catalog.btrim(v_actor_name) = '' THEN
                v_actor_name := COALESCE(auth.jwt() ->> 'email', 'Pustakawan');
            END IF;

            v_action_desc := 'DDC ' || NEW.ddc_status;

            INSERT INTO public.ddc_change_history (
                book_id,
                actor_id,
                actor_name,
                action,
                previous_number,
                new_number,
                previous_status,
                new_status,
                previous_verified_by,
                previous_verified_at,
                notes,
                created_at
            ) VALUES (
                NEW.id,
                v_actor_id,
                v_actor_name,
                v_action_desc,
                OLD.ddc_number,
                NEW.ddc_number,
                OLD.ddc_status,
                NEW.ddc_status,
                OLD.ddc_verified_by,
                OLD.ddc_verified_at,
                COALESCE(NEW.ddc_source_name, 'Pembaruan klasifikasi bibliografi DDC'),
                pg_catalog.now()
            );
        END IF;
    END IF;

    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_sync_book_ddc ON public.books;
CREATE TRIGGER trg_sync_book_ddc
    BEFORE INSERT OR UPDATE ON public.books
    FOR EACH ROW
    EXECUTE FUNCTION public.sync_book_ddc_consistency();

-- --------------------------------------------------------------------
-- 10.B FUNGSI APPEND-ONLY UNTUK AUDIT DDC CHANGE HISTORY
-- --------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.prevent_ddc_history_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    RAISE EXCEPTION 'CATATAN RIWAYAT PERUBAHAN DDC BERSIFAT APPEND-ONLY: Riwayat audit tidak dapat diubah atau dihapus.';
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_ddc_history_mutation ON public.ddc_change_history;
CREATE TRIGGER trg_prevent_ddc_history_mutation
    BEFORE UPDATE OR DELETE ON public.ddc_change_history
    FOR EACH ROW
    EXECUTE FUNCTION public.prevent_ddc_history_mutation();

-- --------------------------------------------------------------------
-- 11. PENCABUTAN PRIVILEGE EXECUTE DARI FUNGSI TRIGGER SECURITY DEFINER
-- --------------------------------------------------------------------
REVOKE ALL ON FUNCTION public.validate_ddc_source_integrity() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.validate_ddc_hierarchy_integrity() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.validate_ddc_main_class_alignment() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.validate_ddc_summary_label_integrity() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.sync_book_ddc_consistency() FROM PUBLIC, anon, authenticated;
REVOKE ALL ON FUNCTION public.prevent_ddc_history_mutation() FROM PUBLIC, anon, authenticated;

-- --------------------------------------------------------------------
-- 12. SEEDING STRUKTURAL STANDAR FAIL-FAST DENGAN VALIDASI NILAI EKSPLISIT
-- --------------------------------------------------------------------
DO $$
DECLARE
    v_src_id UUID;
    v_existing_src RECORD;
    v_existing_ref RECORD;
    v_existing_mc RECORD;
    v_existing_sl RECORD;
    v_ref_000 UUID; v_ref_100 UUID; v_ref_200 UUID; v_ref_300 UUID; v_ref_400 UUID;
    v_ref_500 UUID; v_ref_600 UUID; v_ref_700 UUID; v_ref_800 UUID; v_ref_900 UUID;
BEGIN
    -- 1. Validasi / Registrasi Sumber Otoritatif OCLC_DDC23
    SELECT id, source_code, authority_scope, edition_or_version, is_verified, location_info 
    INTO v_existing_src 
    FROM public.ddc_sources 
    WHERE source_code = 'OCLC_DDC23';

    IF FOUND THEN
        IF v_existing_src.authority_scope <> 'international_standard' OR 
           v_existing_src.edition_or_version <> '23' OR 
           v_existing_src.is_verified IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Sumber OCLC_DDC23 di database memiliki parameter berbeda (scope: %, edition: %, verified: %).',
                v_existing_src.authority_scope, v_existing_src.edition_or_version, v_existing_src.is_verified;
        END IF;
        v_src_id := v_existing_src.id;
    ELSE
        INSERT INTO public.ddc_sources (source_code, source_name, document_title, edition_or_version, authority_scope, document_url, location_info, is_verified)
        VALUES ('OCLC_DDC23', 'OCLC Online Computer Library Center', 'Dewey Decimal Classification Edition 23', '23', 'international_standard', 'https://www.oclc.org/en/dewey.html', 'OCLC DDC 23 Summaries (Vol. 1)', TRUE)
        RETURNING id INTO v_src_id;
    END IF;

    -- Validasi / Registrasi Sumber PERPUSNAS_2024
    SELECT id, source_name, edition_or_version, authority_scope, is_verified 
    INTO v_existing_src 
    FROM public.ddc_sources 
    WHERE source_code = 'PERPUSNAS_2024';

    IF FOUND THEN
        IF v_existing_src.authority_scope <> 'national_adaptation' OR 
           v_existing_src.edition_or_version <> '2024' OR 
           v_existing_src.is_verified IS TRUE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Sumber PERPUSNAS_2024 di database memiliki parameter tidak sesuai.';
        END IF;
    ELSE
        INSERT INTO public.ddc_sources (source_code, source_name, document_title, edition_or_version, authority_scope, document_url, location_info, is_verified)
        VALUES ('PERPUSNAS_2024', 'Perpustakaan Nasional Republik Indonesia', 'Notasi dan Kosakata Islam (Revisi Pedoman Klasifikasi dan Tajuk Islam)', '2024', 'national_adaptation', 'https://www.perpusnas.go.id', 'Pusat Bibliografi dan Pengolahan Bahan Perpustakaan', FALSE);
    END IF;

    -- 2. Seeding / Validasi 10 Kelas Utama DDC 23 pada public.ddc_references
    -- 000
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active, canonical_heading_id 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '000';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 000 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_000 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '000', 'Komputer, informasi & karya umum', 'Computer science, information & general works', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_000;
    END IF;

    -- 100
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '100';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 100 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_100 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '100', 'Filsafat & psikologi', 'Philosophy & psychology', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_100;
    END IF;

    -- 200
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '200';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 200 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_200 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '200', 'Agama', 'Religion', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_200;
    END IF;

    -- 300
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '300';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 300 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_300 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '300', 'Ilmu-ilmu sosial', 'Social sciences', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_300;
    END IF;

    -- 400
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '400';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 400 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_400 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '400', 'Bahasa', 'Language', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_400;
    END IF;

    -- 500
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '500';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 500 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_500 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '500', 'Sains', 'Science', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_500;
    END IF;

    -- 600
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '600';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 600 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_600 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '600', 'Teknologi', 'Technology', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_600;
    END IF;

    -- 700
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '700';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 700 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_700 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '700', 'Kesenian & rekreasi', 'Arts & recreation', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_700;
    END IF;

    -- 800
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '800';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 800 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_800 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '800', 'Kesusastraan', 'Literature', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_800;
    END IF;

    -- 900
    SELECT id, source_id, authority_scope, edition_version, reference_status, is_active 
    INTO v_existing_ref 
    FROM public.ddc_references 
    WHERE authority_scope = 'international_standard' AND edition_version = '23' AND ddc_code = '900';

    IF FOUND THEN
        IF v_existing_ref.source_id <> v_src_id OR v_existing_ref.reference_status <> 'verified' OR v_existing_ref.is_active IS FALSE THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Referensi 900 di database memiliki parameter tidak valid.';
        END IF;
        v_ref_900 := v_existing_ref.id;
    ELSE
        INSERT INTO public.ddc_references (source_id, authority_scope, edition_version, ddc_code, canonical_heading_id, canonical_heading_en, notation_level, reference_status, is_active)
        VALUES (v_src_id, 'international_standard', '23', '900', 'Sejarah & geografi', 'History & geography', 1, 'verified', TRUE)
        RETURNING id INTO v_ref_900;
    END IF;

    -- 3. Seeding / Validasi public.ddc_main_classes dengan Pemeriksaan Fail-Fast Nilai Baris Ada
    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '000';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_000 OR v_existing_mc.class_range <> '000-099' OR v_existing_mc.display_order <> 1 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 000 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('000', '000-099', 'Komputer, informasi & karya umum', 'Computer science, information & general works', v_ref_000, 1);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '100';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_100 OR v_existing_mc.class_range <> '100-199' OR v_existing_mc.display_order <> 2 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 100 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('100', '100-199', 'Filsafat & psikologi', 'Philosophy & psychology', v_ref_100, 2);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '200';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_200 OR v_existing_mc.class_range <> '200-299' OR v_existing_mc.display_order <> 3 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 200 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('200', '200-299', 'Agama', 'Religion', v_ref_200, 3);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '300';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_300 OR v_existing_mc.class_range <> '300-399' OR v_existing_mc.display_order <> 4 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 300 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('300', '300-399', 'Ilmu-ilmu sosial', 'Social sciences', v_ref_300, 4);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '400';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_400 OR v_existing_mc.class_range <> '400-499' OR v_existing_mc.display_order <> 5 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 400 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('400', '400-499', 'Bahasa', 'Language', v_ref_400, 5);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '500';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_500 OR v_existing_mc.class_range <> '500-599' OR v_existing_mc.display_order <> 6 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 500 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('500', '500-599', 'Sains', 'Science', v_ref_500, 6);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '600';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_600 OR v_existing_mc.class_range <> '600-699' OR v_existing_mc.display_order <> 7 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 600 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('600', '600-699', 'Teknologi', 'Technology', v_ref_600, 7);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '700';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_700 OR v_existing_mc.class_range <> '700-799' OR v_existing_mc.display_order <> 8 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 700 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('700', '700-799', 'Kesenian & rekreasi', 'Arts & recreation', v_ref_700, 8);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '800';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_800 OR v_existing_mc.class_range <> '800-899' OR v_existing_mc.display_order <> 9 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 800 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('800', '800-899', 'Kesusastraan', 'Literature', v_ref_800, 9);
    END IF;

    SELECT reference_id, class_range, display_order INTO v_existing_mc FROM public.ddc_main_classes WHERE class_number = '900';
    IF FOUND THEN
        IF v_existing_mc.reference_id <> v_ref_900 OR v_existing_mc.class_range <> '900-999' OR v_existing_mc.display_order <> 10 THEN
            RAISE EXCEPTION 'KONFLIK SEEDING FAIL-FAST: Main class 900 di database memiliki parameter berbeda.';
        END IF;
    ELSE
        INSERT INTO public.ddc_main_classes (class_number, class_range, title_id, title_en, reference_id, display_order)
        VALUES ('900', '900-999', 'Sejarah & geografi', 'History & geography', v_ref_900, 10);
    END IF;

    -- 4. Seeding / Validasi Tajuk Ringkasan Tier 1
    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_000 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_000, 1, 'Komputer, informasi & karya umum', 'Computer science, information & general works');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_100 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_100, 1, 'Filsafat & psikologi', 'Philosophy & psychology');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_200 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_200, 1, 'Agama', 'Religion');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_300 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_300, 1, 'Ilmu-ilmu sosial', 'Social sciences');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_400 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_400, 1, 'Bahasa', 'Language');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_500 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_500, 1, 'Sains', 'Science');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_600 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_600, 1, 'Teknologi', 'Technology');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_700 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_700, 1, 'Kesenian & rekreasi', 'Arts & recreation');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_800 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_800, 1, 'Kesusastraan', 'Literature');
    END IF;

    SELECT reference_id INTO v_existing_sl FROM public.ddc_summary_labels WHERE reference_id = v_ref_900 AND summary_tier = 1;
    IF NOT FOUND THEN
        INSERT INTO public.ddc_summary_labels (reference_id, summary_tier, heading_id, heading_en)
        VALUES (v_ref_900, 1, 'Sejarah & geografi', 'History & geography');
    END IF;

END $$;
