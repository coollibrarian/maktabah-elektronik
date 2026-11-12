import React from 'react';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';

export const OFFICIAL_LOGO_3D_URL = '/assets/aistudio/logo_maktabah_3d_nobg.png';

export interface MaktabahLogoProps {
  /** Ukuran preset proporsional untuk desktop & mobile */
  size?: 'xs' | 'sm' | 'md' | 'lg' | 'xl' | 'hero';
  /** Kelas tambahan pada pembungkus logo */
  className?: string;
  /** Kelas tambahan langsung pada elemen <img> logo */
  imageClassName?: string;
  /** Apakah klik pada logo me-refresh halaman (default: true untuk area navigasi/header) */
  interactive?: boolean;
  /** Handler klik kustom jika diperlukan */
  onClick?: () => void;
  /** Title tooltip saat di-hover */
  title?: string;
}

const SIZE_CLASSES: Record<NonNullable<MaktabahLogoProps['size']>, string> = {
  xs: 'h-12 sm:h-14 w-auto',
  sm: 'h-14 sm:h-16 w-auto',
  md: 'h-20 sm:h-24 w-auto',
  lg: 'h-24 sm:h-28 md:h-32 w-auto',
  xl: 'h-28 sm:h-36 md:h-40 w-auto',
  hero: 'h-36 sm:h-44 md:h-52 w-auto',
};

/**
 * Komponen Identitas Visual Resmi Maktabah Elektronik (Logo 3D Transparan)
 * Mempertahankan bentuk, proporsi, komposisi, kaligrafi Arab 3D, dan detail asli Gambar 1
 * secara murni tanpa background putih, tanpa bungkus kotak/card, dan dengan ukuran jelas.
 */
export const MaktabahLogo: React.FC<MaktabahLogoProps> = ({
  size = 'md',
  className = '',
  imageClassName = '',
  interactive = true,
  onClick,
  title = 'مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ',
}) => {
  const resolvedSizeClass = imageClassName || SIZE_CLASSES[size];

  const logoImg = (
    <>
      <img
        src={OFFICIAL_LOGO_3D_URL}
        alt="مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ"
        decoding="async"
        draggable={false}
        className={`object-contain select-none shrink-0 transition-transform duration-200 drop-shadow-[0_6px_14px_rgba(0,0,0,0.22)] ${resolvedSizeClass}`}
      />
      <span className="sr-only" dir="rtl" lang="ar">
        مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
      </span>
    </>
  );

  if (!interactive) {
    return (
      <div
        className={`inline-flex items-center justify-center shrink-0 bg-transparent border-0 p-0 shadow-none ${className}`}
        title={title}
      >
        {logoImg}
      </div>
    );
  }

  return (
    <button
      type="button"
      onClick={onClick || triggerMaktabahRefresh}
      title={title}
      aria-label="مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ"
      className={`inline-flex items-center justify-center shrink-0 bg-transparent border-0 p-0 shadow-none cursor-pointer hover:opacity-95 active:scale-95 transition-all focus:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90] rounded-xl ${className}`}
    >
      {logoImg}
    </button>
  );
};
