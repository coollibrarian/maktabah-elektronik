-- ====================================================================
-- Maktabah Elektronik — مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
-- Migration 03: Penetapan Akun Pustakawan Awal & Konfirmasi Email
-- ====================================================================

-- 1. Konfirmasi email akun pustakawan secara langsung (mengatasi "Email not confirmed")
UPDATE auth.users
SET email_confirmed_at = NOW()
WHERE email = 'pustakawanganteng.workspace@gmail.com';

-- 2. Tetapkan role akun menjadi 'librarian'
UPDATE public.profiles
SET role = 'librarian'
WHERE email = 'pustakawanganteng.workspace@gmail.com';

-- 3. Verifikasi hasil pembaruan
SELECT 
    u.id, 
    u.email, 
    u.email_confirmed_at, 
    p.display_name, 
    p.role
FROM auth.users u
LEFT JOIN public.profiles p ON u.id = p.id
WHERE u.email = 'pustakawanganteng.workspace@gmail.com';
