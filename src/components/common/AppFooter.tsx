import React from 'react';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from './MaktabahLogo';

export interface AppFooterProps {
  role: 'librarian' | 'member';
  activeMenu: string;
  className?: string;
}

export const AppFooter: React.FC<AppFooterProps> = ({
  role,
  activeMenu,
  className = ''
}) => {
  const { isIndonesian } = useLanguage();

  const getFooterDescription = (): string => {
    if (role === 'librarian') {
      switch (activeMenu) {
        case 'dashboard':
          return isIndonesian
            ? 'Sistem Manajemen Perpustakaan Digital & Otorisasi Klasifikasi DDC 23'
            : 'Digital Library Management & DDC 23 Classification Authorization System';
        case 'books':
          return isIndonesian
            ? 'Katalog Naskah Digital, Kurasi Sampul 3D & Manajemen Akses Berkas'
            : 'Digital Manuscript Catalog, 3D Cover Curation & File Access Management';
        case 'categories':
          return isIndonesian
            ? 'Klasifikasi Taksonomi Keilmuan & Penataan Rak Berkas 3D'
            : 'Scientific Taxonomy Classification & 3D Archive Shelf Arrangement';
        case 'members':
          return isIndonesian
            ? 'Direktori Pemustaka Terdaftar & Penerbitan Kartu Anggota Resmi'
            : 'Registered Member Directory & Official Membership Card Issuance';
        case 'ddc':
          return isIndonesian
            ? 'Otorisasi Notasi Dewey Decimal Classification (DDC 23) & Lemari Kartu Indeks 3D'
            : 'Dewey Decimal Classification (DDC 23) Authority & 3D Index Card Cabinet';
        case 'activity':
          return isIndonesian
            ? 'Jejak Audit Aktivitas Katalog & Log Riwayat Sistem Tak Terubah'
            : 'Catalog Activity Audit Trail & Immutable System History Log';
        case 'settings':
          return isIndonesian
            ? 'Pengaturan Profil Pustakawan, Keamanan Akun & Preferensi Sistem'
            : 'Librarian Profile Settings, Account Security & System Preferences';
        default:
          return isIndonesian
            ? 'Sistem Manajemen Perpustakaan Digital & Otorisasi Klasifikasi DDC 23'
            : 'Digital Library Management & DDC 23 Classification Authorization System';
      }
    } else {
      switch (activeMenu) {
        case 'dashboard':
          return isIndonesian
            ? 'Beranda Literasi Digital, Rekomendasi Bacaan & Obor Keaktifan Membaca'
            : 'Digital Literacy Home, Reading Recommendations & Reading Streak Flame';
        case 'discover':
          return isIndonesian
            ? 'Koleksi Naskah Ilmiah, Pencarian Terpadu & Pratinjau Buku 3D Interaktif'
            : 'Scientific Manuscript Collection, Unified Search & Interactive 3D Book Preview';
        case 'categories':
          return isIndonesian
            ? 'Penelusuran Bidang Ilmu, Rak Arsip 3D & Berkas Dokumen Keilmuan'
            : 'Field of Knowledge Discovery, 3D Archive Shelves & Academic Document Folders';
        case 'library':
          return isIndonesian
            ? 'Perpustakaan Pribadi Pemustaka, Riwayat Bacaan & Rak Buku 3D Koleksi'
            : 'Member Personal Library, Reading Progress & 3D Collection Bookshelf';
        case 'favourites':
          return isIndonesian
            ? 'Koleksi Naskah Pilihan Terfavorit Pemustaka pada Rak Buku 3D'
            : 'Member Most Favorite Selected Manuscripts on 3D Bookshelf';
        case 'settings':
          return isIndonesian
            ? 'Pengaturan Akun Pemustaka, Kartu Anggota Digital & Keamanan Profil'
            : 'Member Account Settings, Digital Membership Card & Profile Security';
        default:
          return isIndonesian
            ? 'Portal Perpustakaan Digital Islami, Literasi Ilmiah & Pelestarian Naskah'
            : 'Islamic Digital Library Portal, Scientific Literacy & Manuscript Preservation';
      }
    }
  };

  return (
    <footer
      className={`hidden md:flex items-center gap-2.5 sm:gap-3.5 text-xs text-[#2E5244] border-t border-[#2EAF90]/20 pt-3 sm:pt-4 pb-2 sm:pb-3 mt-4 sm:mt-6 w-full shrink-0 select-none transition-colors duration-200 px-1 ${className}`}
      aria-label={isIndonesian ? 'Footer Maktabah Elektronik' : 'Maktabah Elektronik Footer'}
    >
      <MaktabahLogo
        size="sm"
        imageClassName="h-8 sm:h-11 w-auto shrink-0"
        interactive={true}
      />
      <span className="text-[#2EAF90]/70 font-normal select-none shrink-0" aria-hidden="true">|</span>
      <span className="text-[11px] sm:text-xs text-[#2E5244] font-medium tracking-normal line-clamp-1 sm:truncate min-w-0 flex-1">
        {getFooterDescription()}
      </span>
    </footer>
  );
};
