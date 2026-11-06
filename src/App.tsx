import React, { useState, useEffect, useRef } from 'react';
import { AuthProvider, useAuth } from './contexts/AuthContext';
import { ThemeProvider } from './contexts/ThemeContext';
import { WelcomeView } from './components/auth/WelcomeView';
import { AuthCardLayout } from './components/auth/AuthCardLayout';
import { LoginForm } from './components/auth/LoginForm';
import { RegisterForm } from './components/auth/RegisterForm';
import { ForgotPasswordForm } from './components/auth/ForgotPasswordForm';
import { ResetPasswordForm } from './components/auth/ResetPasswordForm';
import { MemberShell } from './components/member/MemberShell';
import { LibrarianShell } from './components/librarian/LibrarianShell';
import { BookOpen, Loader2, Database, X } from 'lucide-react';
import { PdfReaderModal } from './components/reader/PdfReaderModal';
import { MemberCardModal } from './components/common/MemberCardModal';
import { Book, Profile } from './types/database';




type PublicRoute = 'welcome' | 'login' | 'register' | 'forgot-password';

function MainApp() {
  const { user, role, isLoading, isRecoveryMode } = useAuth();
  const [publicRoute, setPublicRoute] = useState<PublicRoute>(() => {
    try {
      if (sessionStorage.getItem('maktabah_session_locked')) {
        return 'login';
      }
    } catch {}
    return 'welcome';
  });
  const [showSqlMigrationModal, setShowSqlMigrationModal] = useState(false);

  // Pantau transisi logout / auto-lock: jika user sebelumnya masuk lalu sesi terkunci/keluar, arahkan ke login
  const prevUserRef = useRef(user);
  useEffect(() => {
    if (prevUserRef.current && !user) {
      try {
        const isLocked = sessionStorage.getItem('maktabah_session_locked');
        if (isLocked) {
          setPublicRoute('login');
        } else {
          setPublicRoute('welcome');
        }
      } catch {
        setPublicRoute('login');
      }
    }
    prevUserRef.current = user;
  }, [user]);

  // Jalur Pengujian Visual PDF Reader (Hanya Mode Pengembang)
  if (import.meta.env.DEV && typeof window !== 'undefined' && window.location.search.includes('test_reader=1')) {
    const sampleBook: Book = {
      id: 'test-sample-book',
      title: 'Tafsir Jalalain (Naskah Uji)',
      author: 'Imam Jalaluddin al-Mahalli & as-Suyuthi',
      publisher: 'Maktabah Heritage',
      publication_year: 1505,
      isbn: '978-602-0001',
      description: 'Naskah uji pembaca flipbook',
      language: 'id',
      page_count: 24,
      category_id: 'test-cat',
      cover_path: null,
      pdf_path: 'https://raw.githubusercontent.com/mozilla/pdf.js/ba2edeae/web/compressed.tracemonkey-pldi-09.pdf',
      ddc_number: '297.122',
      ddc_subject_label: 'Islam — Al-Qur\'an dan Tafsir',
      ddc_status: 'verified',
      ddc_source_name: 'DDC 23 Summary',
      ddc_verified_by: 'system',
      ddc_verified_at: new Date().toISOString(),
      status: 'published',
      created_by: 'system',
      updated_by: 'system',
      created_at: new Date().toISOString(),
      updated_at: new Date().toISOString(),
      deleted_at: null,
    };
    return (
      <PdfReaderModal
        book={sampleBook}
        userId="test-reader-user"
        onClose={() => {
          window.location.href = '/';
        }}
      />
    );
  }

  // Jalur Pengujian Visual Kartu Anggota
  if (typeof window !== 'undefined' && window.location.search.includes('test_card=1')) {
    const isLib = window.location.search.includes('role=librarian');

    const sampleProfile: Profile = {
      id: '4f8b9b2c-6a1e-4512-a1f2-89b5c3e80abc',
      email: isLib ? 'pustakawan@maktabah.id' : 'ahmad.rizki@email.id',
      display_name: isLib ? 'Ustadz Abdullah Faqih' : 'Ahmad Rizki Pratama',
      avatar_path: null,
      role: isLib ? 'librarian' : 'member',
      created_at: '2026-11-04T08:30:00Z',
      updated_at: '2026-11-04T08:30:00Z'
    };
    return (
      <div className="min-h-screen bg-[#F5F0E6] p-6 flex flex-col items-center justify-center">
        <MemberCardModal
          isOpen={true}
          onClose={() => {
            window.location.href = '/';
          }}
          profile={sampleProfile}
        />
      </div>
    );
  }


  // 1. Loading Screen selama status sesi & role diperiksa (Mencegah kedipan katalog privat)
  if (isLoading) {
    return (
      <div className="min-h-screen bg-[#F5F0E6] flex flex-col items-center justify-center p-4">
        <div className="w-14 h-14 rounded-3xl bg-[#174B35] flex items-center justify-center shadow-lg border border-[#D9B76A]/40 mb-4 animate-pulse">
          <BookOpen className="w-7 h-7 text-[#D9B76A]" />
        </div>
        <h1 className="font-arabic text-2xl font-bold text-[#174B35] tracking-wide" dir="rtl">
          مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
        </h1>
        <div className="flex items-center space-x-2 text-xs text-[#594A3B] mt-3 font-medium">
          <Loader2 className="w-4 h-4 animate-spin text-[#174B35]" />
          <span>Memeriksa sesi otentikasi...</span>
        </div>
      </div>
    );
  }

  // 2. Alur Pemulihan Kata Sandi dari Tautan Email Supabase
  if (isRecoveryMode) {
    return (
      <AuthCardLayout
        rightBadgeText="Keamanan Akun"
        rightTitle="Pembaruan Kata Sandi"
        rightDescription="Sistem mendeteksi tautan verifikasi pemulihan kata sandi yang sah. Silakan tentukan kata sandi baru."
      >
        <ResetPasswordForm onSuccess={() => setPublicRoute('login')} />
      </AuthCardLayout>
    );
  }

  // 3. Jika Pengguna Terautentikasi: Pisahkan sesuai Role
  if (user) {
    if (role === 'librarian') {
      return <LibrarianShell />;
    }
    return <MemberShell />;
  }

  // 4. Jika Pengunjung Belum Login: Hanya Boleh Membuka Rute Publik (Authentication Gate)
  return (
    <>
      {/* Tombol Akses Cepat Skrip SQL Migration untuk Pemilik Proyek (HANYA DITAMPILKAN PADA DEV ENVIRONMENT) */}
      {import.meta.env.DEV && (
        <div className="fixed bottom-4 right-4 z-50">
          <button
            onClick={() => setShowSqlMigrationModal(true)}
            className="py-2 px-3 rounded-full bg-[#174B35] text-[#D9B76A] border border-[#D9B76A]/30 shadow-lg text-xs font-semibold flex items-center space-x-1.5 hover:bg-[#123d2b] transition-all opacity-90 hover:opacity-100"
            title="Tinjau Berkas SQL Migration untuk Supabase (Hanya Mode Pengembang)"
          >
            <Database className="w-3.5 h-3.5" />
            <span>SQL Migrations</span>
          </button>
        </div>
      )}

      {/* Modal Tinjau Migration (HANYA DITAMPILKAN PADA DEV ENVIRONMENT) */}
      {import.meta.env.DEV && showSqlMigrationModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-2xl w-full p-6 shadow-2xl border border-[#D9B76A]/30 max-h-[85vh] flex flex-col justify-between">
            <div>
              <div className="flex items-center justify-between pb-3 border-b border-gray-100">
                <div className="flex items-center space-x-2">
                  <Database className="w-5 h-5 text-[#174B35]" />
                  <h3 className="font-bold text-sm text-[#211E19]">Berkas SQL Migration Supabase (Phase 1)</h3>
                </div>
                <button
                  onClick={() => setShowSqlMigrationModal(false)}
                  className="p-1 rounded-lg text-gray-400 hover:text-gray-700"
                >
                  <X className="w-5 h-5" />
                </button>
              </div>

              <div className="my-4 space-y-3 text-xs text-[#594A3B]">
                <p>
                  Berkas migration tersimpan di repository pada direktori <code className="font-mono bg-gray-100 px-1 py-0.5 rounded">supabase/migrations/</code>:
                </p>
                <div className="p-3 rounded-xl bg-[#F5F0E6] space-y-1.5 font-mono text-[11px] text-[#174B35]">
                  <div>1. 20261030000001_create_schema.sql (7 Tabel, Triggers, Indeks)</div>
                  <div>2. 20261030000002_rls_and_storage_policies.sql (RLS &amp; 3 Private Buckets)</div>
                  <div>3. 20261030000003_seed_librarian_guide.sql (Penetapan Pustakawan)</div>
                  <div>4. 20261030000004_fix_rls_recursion.sql (Perbaikan RLS Anti-Rekursi)</div>
                  <div>5. 20261030000005_reset_and_fix_all_policies.sql (Pembersihan Total RLS)</div>
                  <div>6. 20261030000006_fix_storage_policies.sql (Perbaikan RLS Storage Upload)</div>
                  <div>7. 20261030000007_fix_book_activity_policies_and_triggers.sql (Policy Log Activity)</div>
                  <div>8. 20261030000008_fix_profiles_policies_and_avatars.sql (Policy Storage Avatars)</div>
                  <div>9. 20261030000009_allow_librarian_member_crud.sql (RLS CRUD Pemustaka oleh Pustakawan)</div>
                  <div>10. 20261030000010_auto_confirm_sample_users.sql (Otomatis Konfirmasi Email Sampel)</div>
                  <div>11. 20261030000011_add_my_library_favourites_update_policies.sql (RLS My Library &amp; Favourites)</div>
                  <div>12. 20261030000012_fix_profiles_rls_recursion.sql (is_librarian SECURITY DEFINER Anti-Rekursi)</div>
                </div>
                <p className="text-[11px] text-gray-500">
                  Jalankan skrip di atas melalui <strong>Supabase Dashboard &rarr; SQL Editor</strong> pada project <code className="font-semibold">maktabah-elektroniyyah</code>.
                </p>
              </div>
            </div>

            <div className="flex justify-end pt-3 border-t border-gray-100">
              <button
                onClick={() => setShowSqlMigrationModal(false)}
                className="py-2 px-4 rounded-xl bg-[#174B35] text-white text-xs font-semibold"
              >
                Tutup
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Rute Publik */}
      {publicRoute === 'welcome' && (
        <WelcomeView
          onGoToLogin={() => setPublicRoute('login')}
          onGoToRegister={() => setPublicRoute('register')}
        />
      )}

      {publicRoute === 'login' && (
        <AuthCardLayout
          rightBadgeText="Pusat Naskah & E-Book Terkurasi"
          rightTitle="Akses Pustaka Terlindungi"
          rightDescription="Masuk dengan akun terdaftar untuk menikmati kemudahan membaca koleksi naskah klasik dan literatur modern."
        >
          <LoginForm
            onNavigateToRegister={() => setPublicRoute('register')}
            onNavigateToForgotPassword={() => setPublicRoute('forgot-password')}
          />
        </AuthCardLayout>
      )}

      {publicRoute === 'register' && (
        <AuthCardLayout
          rightBadgeText="Pendaftaran Pemustaka"
          rightTitle="Bergabung dengan Maktabah"
          rightDescription="Dapatkan akses penuh ke perpustakaan digital, simpan koleksi bacaan pribadi, dan tandai naskah favorit Anda."
        >
          <RegisterForm onNavigateToLogin={() => setPublicRoute('login')} />
        </AuthCardLayout>
      )}

      {publicRoute === 'forgot-password' && (
        <AuthCardLayout
          rightBadgeText="Pemulihan Akun"
          rightTitle="Bantuan Sandi Terlindungi"
          rightDescription="Kami akan mengirimkan instruksi pemulihan yang aman langsung ke alamat email terdaftar Anda."
        >
          <ForgotPasswordForm onNavigateToLogin={() => setPublicRoute('login')} />
        </AuthCardLayout>
      )}
    </>
  );
}

export default function App() {
  return (
    <ThemeProvider>
      <AuthProvider>
        <MainApp />
      </AuthProvider>
    </ThemeProvider>
  );
}
