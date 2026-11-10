-- Migration: Penyesuaian Audit Trail Append-Only ddc_change_history Saat Penghapusan Buku
-- Mengubah FK ddc_change_history.book_id menjadi ON DELETE SET NULL agar jejak audit DDC tetap tersimpan
-- saat buku dihapus permanen, serta memperbarui trigger agar mengizinkan update ON DELETE SET NULL.

-- 1. Ubah constraint Foreign Key public.ddc_change_history.book_id agar ON DELETE SET NULL dan NULLABLE
DO $$
BEGIN
    ALTER TABLE public.ddc_change_history
        DROP CONSTRAINT IF EXISTS ddc_change_history_book_id_fkey,
        ALTER COLUMN book_id DROP NOT NULL;

    ALTER TABLE public.ddc_change_history
        ADD CONSTRAINT ddc_change_history_book_id_fkey
            FOREIGN KEY (book_id) REFERENCES public.books(id) ON DELETE SET NULL;
EXCEPTION
    WHEN OTHERS THEN
        NULL;
END $$;

-- 2. Perbarui Fungsi Trigger prevent_ddc_history_mutation() agar mengizinkan ON DELETE SET NULL
CREATE OR REPLACE FUNCTION public.prevent_ddc_history_mutation()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    -- Izinkan ON DELETE SET NULL saat buku dihapus (OLD.book_id terisi, NEW.book_id menjadi NULL)
    IF (TG_OP = 'UPDATE' AND OLD.book_id IS NOT NULL AND NEW.book_id IS NULL) THEN
        RETURN NEW;
    END IF;

    RAISE EXCEPTION 'CATATAN RIWAYAT PERUBAHAN DDC BERSIFAT APPEND-ONLY: Riwayat audit tidak dapat diubah atau dihapus.';
END;
$$;

DROP TRIGGER IF EXISTS trg_prevent_ddc_history_mutation ON public.ddc_change_history;
CREATE TRIGGER trg_prevent_ddc_history_mutation
    BEFORE UPDATE OR DELETE ON public.ddc_change_history
    FOR EACH ROW
    EXECUTE FUNCTION public.prevent_ddc_history_mutation();
