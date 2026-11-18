import React, { useState } from 'react';
import { Folder, Edit, Trash2, Palette } from 'lucide-react';
import { Category } from '../../types/database';
import { FolderColorTheme } from '../../services/categoryColorService';
import { useLanguage } from '../../contexts/LanguageContext';

export interface Category3DArchiveFolderProps {
  category: Category & { book_count?: number };
  theme: FolderColorTheme;
  onOpenFolder: (category: Category & { book_count?: number }) => void;
  onEditCategory?: (category: Category & { book_count?: number }) => void;
  onDeleteCategory?: (category: Category & { book_count?: number }) => void;
  size?: 'xs' | 'sm' | 'md';
}

/**
 * Komponen Jilid Folder Buku Arsip Keilmuan 3D (Sesuai Referensi Gambar 1):
 * - Memiliki Tab Indeks Emas di bagian kanan atas ("DDC ...")
 * - Memiliki warna sampul unik per kategori (FolderColorTheme)
 * - Memiliki alur lipatan punggung buku di kiri & ketebalan lembaran dokumen di kanan
 * - Saat diklik, menarik folder keluar dari rak dan membukanya satu layar penuh (Gambar 3)
 * - Tersinkronisasi penuh dengan Bahasa Indonesia dan Bahasa Inggris
 */
export function Category3DArchiveFolder({
  category,
  theme,
  onOpenFolder,
  onEditCategory,
  onDeleteCategory,
  size = 'md'
}: Category3DArchiveFolderProps) {
  const { isIndonesian } = useLanguage();
  const [isHovered, setIsHovered] = useState(false);

  const count = category.book_count ?? 0;
  const ddcText = category.ddc_class_code || '000';
  const isXs = size === 'xs';

  const dims =
    size === 'xs'
      ? {
          width: 78,
          height: 114,
          depth: 8
        }
      : size === 'sm'
      ? {
          width: 122,
          height: 172,
          depth: 14
        }
      : {
          width: 138,
          height: 196,
          depth: 16
        };

  const halfDepth = Math.round(dims.depth / 2);

  return (
    <div
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      onClick={() => onOpenFolder(category)}
      className={`group/folder3d relative inline-flex flex-col items-center justify-end select-none cursor-pointer shrink-0 ${
        isXs ? 'pt-3.5' : 'pt-5'
      }`}
      style={{
        width: `${dims.width + dims.depth + (isXs ? 2 : 4)}px`,
        height: `${dims.height + (isXs ? 18 : 26)}px`,
        perspective: isXs ? '520px' : '680px'
      }}
      title={
        isIndonesian
          ? `Klik untuk membuka folder arsip "${category.name}" (${count} Dokumen)`
          : `Click to open archive folder "${category.name}" (${count} Documents)`
      }
    >
      {/* Tombol Aksi Cepat Pustakawan (Edit / Warna & Hapus) di Sudut Kiri Atas Saat Hover/Sentuh */}
      {(onEditCategory || onDeleteCategory) && (
        <div
          onClick={(e) => e.stopPropagation()}
          className={`absolute z-30 flex items-center opacity-85 sm:opacity-0 group-hover/folder3d:opacity-100 transition-opacity duration-200 ${
            isXs ? 'top-0 left-0.5 space-x-0.5' : 'top-0.5 left-1 space-x-1'
          }`}
        >
          {onEditCategory && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onEditCategory(category);
              }}
              className={`${
                isXs ? 'p-0.5 rounded-md' : 'p-1 rounded-lg'
              } bg-[#1E160E]/90 hover:bg-[#166554] text-[#2EAF90] border border-[#2EAF90]/40 shadow-md cursor-pointer transition-colors`}
              title={
                isIndonesian
                  ? `Edit Kategori & Warna Folder (${theme.name})`
                  : `Edit Category & Folder Color (${theme.name})`
              }
            >
              <Palette className={isXs ? 'w-2.5 h-2.5' : 'w-3 h-3'} />
            </button>
          )}
          {onEditCategory && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onEditCategory(category);
              }}
              className={`${
                isXs ? 'p-0.5 rounded-md' : 'p-1 rounded-lg'
              } bg-[#1E160E]/90 hover:bg-blue-900 text-blue-300 border border-blue-400/30 shadow-md cursor-pointer transition-colors`}
              title={isIndonesian ? 'Edit Metadata Kategori' : 'Edit Category Metadata'}
            >
              <Edit className={isXs ? 'w-2.5 h-2.5' : 'w-3 h-3'} />
            </button>
          )}
          {onDeleteCategory && (
            <button
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                onDeleteCategory(category);
              }}
              className={`${
                isXs ? 'p-0.5 rounded-md' : 'p-1 rounded-lg'
              } bg-[#1E160E]/90 hover:bg-red-950 text-red-300 border border-red-400/30 shadow-md cursor-pointer transition-colors`}
              title={isIndonesian ? 'Hapus Kategori' : 'Delete Category'}
            >
              <Trash2 className={isXs ? 'w-2.5 h-2.5' : 'w-3 h-3'} />
            </button>
          )}
        </div>
      )}

      {/* OBJEK JILID FOLDER 3D */}
      <div
        className="relative"
        style={{
          width: `${dims.width}px`,
          height: `${dims.height}px`,
          transformStyle: 'preserve-3d',
          transform: isHovered
            ? isXs
              ? 'rotateY(-4deg) translateY(-5px) translateZ(6px) scale(1.03)'
              : 'rotateY(-4deg) translateY(-8px) translateZ(10px) scale(1.03)'
            : isXs
            ? 'rotateY(-14deg) rotateX(2deg)'
            : 'rotateY(-16deg) rotateX(2deg)',
          transition: 'transform 0.55s cubic-bezier(0.22, 1, 0.36, 1)',
          willChange: isHovered ? 'transform' : 'auto'
        }}
      >
        {/* 1. TAB INDEKS EMAS DI ATAS FOLDER (DDC Notation Tab sesuai Gambar 1) */}
        <div
          className={`absolute z-20 rounded-t-md font-mono font-extrabold tracking-tight text-[#1E150C] shadow-sm pointer-events-none truncate ${
            isXs
              ? '-top-[13px] right-1.5 px-1.5 py-[1px] text-[7px] max-w-[64px]'
              : '-top-[19px] right-2.5 px-2.5 py-0.5 text-[9.5px] max-w-[110px]'
          }`}
          style={{
            transform: `translateZ(${halfDepth - 2}px)`,
            background: 'linear-gradient(180deg, #E5C87E 0%, #CFA853 65%, #B58C38 100%)',
            borderTop: '1px solid rgba(255, 255, 255, 0.45)',
            borderLeft: '1px solid rgba(255, 255, 255, 0.25)',
            borderRight: '1px solid rgba(255, 255, 255, 0.25)'
          }}
        >
          DDC {ddcText}
        </div>

        {/* 2. SAMPUL DEPAN FOLDER ARSIP 3D (Front Binder Cover) */}
        <div
          className={`absolute inset-0 flex flex-col justify-between overflow-hidden ${
            isXs ? 'py-1.5 pr-1.5 pl-2.5' : 'p-3 sm:p-3.5'
          }`}
          style={{
            width: `${dims.width}px`,
            height: `${dims.height}px`,
            transform: `translateZ(${halfDepth}px)`,
            background: theme.bgGradient,
            borderRadius: '2px 5px 5px 2px',
            border: `1px solid ${theme.borderColor}`,
            boxShadow: isHovered
              ? '4px 12px 24px rgba(0, 0, 0, 0.55), 0 0 14px rgba(46, 175, 144, 0.18)'
              : '3px 8px 18px rgba(0, 0, 0, 0.45)',
            backfaceVisibility: 'hidden'
          }}
        >
          {/* Alur Lipatan Engsel Punggung Folder di Sisi Kiri (Left Spine Crease) */}
          <div
            className={`absolute inset-y-0 left-0 pointer-events-none ${isXs ? 'w-2' : 'w-3'}`}
            style={{
              background:
                'linear-gradient(90deg, rgba(0,0,0,0.42) 0%, rgba(255,255,255,0.12) 45%, rgba(0,0,0,0.18) 78%, transparent 100%)'
            }}
          />

          {/* Garis Vertikal Tipis Dekorasi Jilid Arsip */}
          <div
            className={`absolute inset-y-0 w-[1px] pointer-events-none ${isXs ? 'left-2' : 'left-3'}`}
            style={{ backgroundColor: 'rgba(46, 175, 144, 0.16)' }}
          />

          {/* BARIS ATAS: Icon ARSIP / ARCHIVE & Badge Jumlah Dokumen */}
          <div
            className={`relative z-10 flex items-center justify-between gap-0.5 ${
              isXs ? 'pb-1' : 'pb-2 pl-1.5 gap-1'
            }`}
            style={{ borderBottom: '1px solid rgba(255, 255, 255, 0.12)' }}
          >
            <div className="flex items-center space-x-0.5 text-[#2EAF90] min-w-0">
              <Folder className={`${isXs ? 'w-2 h-2' : 'w-3 h-3'} text-[#2EAF90] shrink-0`} />
              <span
                className={`font-mono font-bold uppercase truncate ${
                  isXs
                    ? 'text-[5.5px] tracking-normal'
                    : 'text-[8.5px] sm:text-[9px] tracking-widest'
                }`}
              >
                {isIndonesian ? 'ARSIP' : 'ARCHIVE'}
              </span>
            </div>

            <span
              className={`rounded-full bg-black/45 border border-white/10 text-white font-mono font-bold shrink-0 ${
                isXs
                  ? 'px-1 py-[1px] text-[5.5px] leading-none'
                  : 'px-2 py-0.5 text-[8.5px] sm:text-[9px]'
              }`}
            >
              {count} {isIndonesian ? 'Dok' : 'Docs'}
            </span>
          </div>

          {/* TENGAH: Garis Aksen Emas & Nama Kategori Kapital */}
          <div
            className={`relative z-10 my-auto ${
              isXs ? 'pr-0.5 space-y-0.5' : 'pl-2 pr-1 space-y-1'
            }`}
          >
            <div
              className={`${isXs ? 'w-3 h-[1.5px]' : 'w-4 h-[2px]'} rounded-full`}
              style={{ backgroundColor: theme.accentColor }}
            />
            <h4
              className={`font-serif font-extrabold text-white uppercase leading-tight drop-shadow-xs ${
                isXs
                  ? 'text-[7.5px] tracking-normal line-clamp-3 [overflow-wrap:break-word]'
                  : 'text-[10px] sm:text-[11.5px] tracking-normal sm:tracking-wide break-words line-clamp-4'
              }`}
            >
              {category.name}
            </h4>
          </div>

          {/* BARIS BAWAH: Slug Kategori & Tombol "Buka ->" / "Open ->" */}
          <div
            className={`relative z-10 flex items-center justify-between gap-1 ${
              isXs ? 'pt-1' : 'pt-1.5 pl-1.5'
            }`}
            style={{ borderTop: '1px solid rgba(255, 255, 255, 0.12)' }}
          >
            <span
              className={`font-mono text-white/75 truncate min-w-0 ${
                isXs ? 'text-[6px]' : 'text-[8px] sm:text-[8.5px]'
              }`}
            >
              /{category.slug}
            </span>
            <span
              className={`font-sans font-bold text-[#2EAF90] group-hover/folder3d:translate-x-0.5 transition-transform shrink-0 ${
                isXs ? 'text-[6.5px]' : 'text-[8.5px] sm:text-[9.5px]'
              }`}
            >
              {isIndonesian ? 'Buka' : 'Open'} &rarr;
            </span>
          </div>
        </div>

        {/* 3. KETEBALAN LEMBARAN DOKUMEN KANAN (Right Document Stack) */}
        <div
          className="absolute top-[3px] left-0"
          style={{
            width: `${dims.depth}px`,
            height: `${dims.height - 6}px`,
            transform: `translateX(${dims.width - halfDepth - 1}px) rotateY(90deg)`,
            background:
              'repeating-linear-gradient(90deg, #FAF7F0 0px, #EDE8DC 1.5px, #D8D0C1 3px)',
            boxShadow: 'inset 0 0 4px rgba(0, 0, 0, 0.22)'
          }}
        />

        {/* 4. PUNGGUNG FOLDER KIRI (Left Spine) */}
        <div
          className="absolute top-0 left-0"
          style={{
            width: `${dims.depth}px`,
            height: `${dims.height}px`,
            transform: `translateX(-${halfDepth}px) rotateY(-90deg)`,
            backgroundColor: theme.spineColor
          }}
        />

        {/* 5. PAPAN BELAKANG FOLDER & BAYANGAN JATUH 3D (Back Board) */}
        <div
          className="absolute inset-0"
          style={{
            width: `${dims.width + 1}px`,
            height: `${dims.height}px`,
            transform: `translateZ(-${halfDepth}px)`,
            backgroundColor: '#0E0A07',
            borderRadius: '2px 5px 5px 2px',
            boxShadow: '-8px 10px 22px rgba(0, 0, 0, 0.65), 4px 10px 18px rgba(0, 0, 0, 0.45)'
          }}
        />
      </div>

      {/* Bayangan Dasar Folder di Atas Papan Rak */}
      <div
        className="pointer-events-none transition-all duration-500 rounded-full bg-black/65 blur-[3px]"
        style={{
          width: `${Math.round(dims.width * 0.9)}px`,
          height: isXs ? '4px' : '6px',
          marginTop: isXs ? '1px' : '2px',
          transform: isHovered ? 'scaleX(1.06)' : 'scaleX(1)'
        }}
      />
    </div>
  );
}
