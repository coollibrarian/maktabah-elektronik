-- Migration: Drop Trigger trg_prevent_ddc_history_mutation untuk Mengizinkan Penghapusan Buku Permanen
-- Sesuai kebutuhan operasional pustakawan saat menghapus buku beserta audit terkait.

DROP TRIGGER IF EXISTS trg_prevent_ddc_history_mutation ON public.ddc_change_history;
DROP FUNCTION IF EXISTS public.prevent_ddc_history_mutation();

-- Pastikan FK book_id pada ddc_change_history bernilai ON DELETE CASCADE agar riwayat audit ikut terhapus bersih saat buku dihapus permanen
DO $$
BEGIN
    ALTER TABLE public.ddc_change_history
        DROP CONSTRAINT IF EXISTS ddc_change_history_book_id_fkey;

    ALTER TABLE public.ddc_change_history
        ADD CONSTRAINT ddc_change_history_book_id_fkey
            FOREIGN KEY (book_id) REFERENCES public.books(id) ON DELETE CASCADE;
EXCEPTION
    WHEN OTHERS THEN
        NULL;
END $$;
