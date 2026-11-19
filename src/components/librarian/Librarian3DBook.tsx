import React, { useState, useEffect, useRef } from 'react';
import { Book } from '../../types/database';
import { getSyncCachedCoverUrl } from '../common/BookCoverImage';
import {
  ensurePreloadedCoverUrl,
  getPreferBlobUrl,
  invalidateCoverUrl,
  isImagePreloaded,
  resolveBookCoverSignedUrl
} from '../../lib/mediaPreloadCache';
import { useViewportVisibility } from '../../hooks/useViewportVisibility';

export interface Librarian3DBookProps {
  book: Book;
  coverUrl?: string | null;
  size?: 'sm' | 'md' | 'lg';
  onClick?: () => void;
  titleHint?: string;
  rankBadge?: number;
}

interface HardcoverPalette {
  bgGradient: string;
  spineColor: string;
  textColor: string;
  subTextColor: string;
  ruleColor: string;
  dotColor: string;
  borderColor: string;
}

const HARDCOVER_PALETTES: HardcoverPalette[] = [
  {
    bgGradient: 'linear-gradient(145deg, #8B1E18 0%, #6E1410 55%, #540E0B 100%)',
    spineColor: '#4A0B08',
    textColor: '#FAF7F0',
    subTextColor: 'rgba(250, 247, 240, 0.85)',
    ruleColor: 'rgba(250, 247, 240, 0.22)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(255, 255, 255, 0.08)'
  },
  {
    bgGradient: 'linear-gradient(145deg, #541B17 0%, #42120F 55%, #300B09 100%)',
    spineColor: '#260806',
    textColor: '#FAF7F0',
    subTextColor: 'rgba(250, 247, 240, 0.85)',
    ruleColor: 'rgba(250, 247, 240, 0.20)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(255, 255, 255, 0.08)'
  },
  {
    bgGradient: 'linear-gradient(145deg, #F3F0E6 0%, #E8E3D5 60%, #DDD7C6 100%)',
    spineColor: '#CFC8B5',
    textColor: '#0D3222',
    subTextColor: '#4A4339',
    ruleColor: 'rgba(33, 30, 25, 0.18)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(33, 30, 25, 0.12)'
  },
  {
    bgGradient: 'linear-gradient(145deg, #164932 0%, #103825 55%, #0D3222 100%)',
    spineColor: '#071C12',
    textColor: '#FAF7F0',
    subTextColor: 'rgba(250, 247, 240, 0.85)',
    ruleColor: 'rgba(250, 247, 240, 0.22)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(255, 255, 255, 0.08)'
  },
  {
    bgGradient: 'linear-gradient(145deg, #192A44 0%, #121E33 55%, #0B1424 100%)',
    spineColor: '#080F1C',
    textColor: '#FAF7F0',
    subTextColor: 'rgba(250, 247, 240, 0.85)',
    ruleColor: 'rgba(250, 247, 240, 0.20)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(255, 255, 255, 0.08)'
  },
  {
    bgGradient: 'linear-gradient(145deg, #21362D 0%, #182921 55%, #101C16 100%)',
    spineColor: '#0B1410',
    textColor: '#FAF7F0',
    subTextColor: 'rgba(250, 247, 240, 0.85)',
    ruleColor: 'rgba(250, 247, 240, 0.20)',
    dotColor: '#2EAF90',
    borderColor: 'rgba(255, 255, 255, 0.08)'
  }
];

function selectBookPalette(book: Book): HardcoverPalette {
  const titleLower = (book.title || '').toLowerCase();
  if (titleLower.includes('48 laws') || titleLower.includes('power')) {
    return HARDCOVER_PALETTES[0];
  }
  if (titleLower.includes('matahari') || titleLower.includes('bumi')) {
    return HARDCOVER_PALETTES[1];
  }
  if (titleLower.includes('atomic') || titleLower.includes('habit')) {
    return HARDCOVER_PALETTES[2];
  }
  if (titleLower.includes('psychology') || titleLower.includes('money')) {
    return HARDCOVER_PALETTES[3];
  }
  if (titleLower.includes('ai engineering') || titleLower.includes('large language')) {
    return HARDCOVER_PALETTES[4];
  }
  if (titleLower.includes('designing') || titleLower.includes('machine learning')) {
    return HARDCOVER_PALETTES[5];
  }

  let hash = 0;
  const seed = `${book.id}-${book.title}`;
  for (let i = 0; i < seed.length; i++) {
    hash = (hash * 31 + seed.charCodeAt(i)) >>> 0;
  }
  return HARDCOVER_PALETTES[hash % HARDCOVER_PALETTES.length];
}

/**
 * Komponen Elemen Buku 3D Pustakawan dengan Cover Asli (Original Book Cover):
 * - Menampilkan sampul asli buku (book.cover_path) dari Supabase Storage dalam bentuk 3D Book
 * - Digunakan pada "Pratinjau Rak Katalog 3D Aktif (Top 10)" di Dashboard Pustakawan
 * - Digunakan pada kolom "Buku (Pratinjau 3D)" dan kartu buku di menu Books
 */
export function Librarian3DBook({
  book,
  coverUrl: coverUrlProp,
  size = 'md',
  onClick,
  titleHint,
  rankBadge
}: Librarian3DBookProps) {
  const [isHovered, setIsHovered] = useState(false);
  const retriedRef = useRef(false);

  const resolveImmediateUrl = () => {
    const syncCached = getSyncCachedCoverUrl(book.cover_path);
    if (syncCached && isImagePreloaded(syncCached)) return getPreferBlobUrl(syncCached) || syncCached;
    const preferredProp = getPreferBlobUrl(coverUrlProp);
    if (preferredProp && isImagePreloaded(preferredProp)) return preferredProp;
    return null;
  };

  const initialReadyUrl = resolveImmediateUrl();
  const { ref: visibilityRef, isVisible } = useViewportVisibility<HTMLDivElement>({
    rootMargin: '180px',
    initiallyVisible: Boolean(initialReadyUrl)
  });
  const [coverUrl, setCoverUrl] = useState<string | null>(initialReadyUrl);
  const [imageError, setImageError] = useState(false);

  useEffect(() => {
    retriedRef.current = false;
    setImageError(false);

    const immediate = resolveImmediateUrl();
    if (immediate) {
      setCoverUrl(immediate);
      return;
    }

    if (!book.cover_path) {
      setCoverUrl(getPreferBlobUrl(coverUrlProp) || null);
      return;
    }

    if (!isVisible) {
      return;
    }

    let isMounted = true;
    ensurePreloadedCoverUrl(book.cover_path).then((url) => {
      if (isMounted && url) {
        setCoverUrl(getPreferBlobUrl(url) || url);
      }
    });

    return () => {
      isMounted = false;
    };
  }, [book.cover_path, coverUrlProp, isVisible]);

  const handleImgError = () => {
    if (book.cover_path && !retriedRef.current) {
      retriedRef.current = true;
      invalidateCoverUrl(book.cover_path);
      void resolveBookCoverSignedUrl(book.cover_path, { preloadPixels: true }).then((freshUrl) => {
        if (freshUrl) {
          setCoverUrl(getPreferBlobUrl(freshUrl) || freshUrl);
          setImageError(false);
        } else {
          setImageError(true);
        }
      });
      return;
    }
    setImageError(true);
  };

  const palette = selectBookPalette(book);
  const ddcText = book.ddc_number || '000';

  const dims =
    size === 'sm'
      ? {
          width: 60,
          height: 86,
          pageDepth: 11,
          padding: 'p-1.5',
          ddcFont: 'text-[6.5px]',
          titleFont: 'text-[7.5px]',
          authorFont: 'text-[6px]',
          dotSize: 'w-1 h-1'
        }
      : size === 'lg'
      ? {
          width: 138,
          height: 196,
          pageDepth: 22,
          padding: 'p-3.5',
          ddcFont: 'text-[9.5px]',
          titleFont: 'text-[12px]',
          authorFont: 'text-[9.5px]',
          dotSize: 'w-1.5 h-1.5'
        }
      : {
          width: 122,
          height: 174,
          pageDepth: 18,
          padding: 'p-3',
          ddcFont: 'text-[8.5px]',
          titleFont: 'text-[11px]',
          authorFont: 'text-[8.5px]',
          dotSize: 'w-1.5 h-1.5'
        };

  const halfDepth = Math.round(dims.pageDepth / 2);
  const hasOriginalCover = Boolean(coverUrl && !imageError);

  return (
    <div
      ref={visibilityRef}
      onClick={onClick}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
      title={titleHint || book.title}
      className={`group/lib3d relative inline-flex flex-col items-center justify-center select-none shrink-0 ${
        onClick ? 'cursor-pointer' : ''
      }`}
      style={{
        width: `${dims.width + dims.pageDepth}px`,
        height: `${dims.height + 8}px`,
        perspective: '550px'
      }}
    >
      {/* Badge Peringkat Top 10 (Opsional pada Rak / Tabel) */}
      {typeof rankBadge === 'number' && (
        <div
          className="absolute -top-1.5 -left-1 z-30 w-5 h-5 rounded-full bg-[#0D3222] text-[#2EAF90] border border-[#2EAF90]/60 font-mono font-extrabold text-[9px] flex items-center justify-center shadow-md pointer-events-none"
          title={`Urutan #${rankBadge} di Rak Katalog 3D`}
        >
          {rankBadge}
        </div>
      )}

      {/* OBJEK BUKU 3D */}
      <div
        className="relative"
        style={{
          width: `${dims.width}px`,
          height: `${dims.height}px`,
          transformStyle: 'preserve-3d',
          transform: isHovered
            ? 'rotateY(0deg) translateY(-4px) scale(1.03)'
            : 'rotateY(-19deg) rotateX(2deg)',
          transition: 'transform 0.65s cubic-bezier(0.22, 1, 0.36, 1)',
          willChange: isHovered ? 'transform' : 'auto'
        }}
      >
        {/* 1. SAMPUL DEPAN (Front Cover - Menampilkan Cover Asli Buku) */}
        <div
          className={`absolute inset-0 overflow-hidden ${
            hasOriginalCover ? '' : `flex flex-col justify-between ${dims.padding}`
          }`}
          style={{
            width: `${dims.width}px`,
            height: `${dims.height}px`,
            transform: `translateZ(${halfDepth}px)`,
            background: palette.bgGradient,
            color: palette.textColor,
            borderRadius: '1px 3px 3px 1px',
            border: `1px solid ${palette.borderColor}`,
            boxShadow: '2px 4px 12px rgba(0, 0, 0, 0.22)',
            backfaceVisibility: 'hidden'
          }}
        >
          {hasOriginalCover ? (
            <div className="relative w-full h-full bg-[#166554]">
              <img
                src={coverUrl!}
                alt={book.title}
                loading={isImagePreloaded(coverUrl) ? 'eager' : 'lazy'}
                decoding={isImagePreloaded(coverUrl) ? 'sync' : 'async'}
                onError={handleImgError}
                className="w-full h-full object-fill select-none pointer-events-none"
                style={{ borderRadius: '1px 3px 3px 1px' }}
              />
              {/* Alur Lipatan Engsel Punggung Buku di Sisi Kiri (Spine Crease Highlight) */}
              <div
                className="absolute inset-y-0 left-0 w-2.5 pointer-events-none"
                style={{
                  background:
                    'linear-gradient(90deg, rgba(0,0,0,0.28) 0%, rgba(255,255,255,0.16) 40%, rgba(0,0,0,0.08) 75%, transparent 100%)'
                }}
              />
            </div>
          ) : (
            <>
              {/* Alur Lipatan Engsel Punggung Buku di Sisi Kiri (Spine Groove) */}
              <div
                className="absolute inset-y-0 left-0 w-2.5 pointer-events-none"
                style={{
                  background:
                    'linear-gradient(90deg, rgba(0,0,0,0.32) 0%, rgba(255,255,255,0.14) 45%, rgba(0,0,0,0.12) 75%, transparent 100%)'
                }}
              />

              {/* Baris Atas: Nomor DDC & Titik Emas */}
              <div
                className="flex items-center justify-between pb-1 z-10"
                style={{ borderBottom: `1px solid ${palette.ruleColor}` }}
              >
                <span className={`font-mono font-bold tracking-tight truncate ${dims.ddcFont}`}>
                  {ddcText}
                </span>
                <span
                  className={`${dims.dotSize} rounded-full shrink-0`}
                  style={{ backgroundColor: palette.dotColor }}
                />
              </div>

              {/* Tengah: Judul Buku Serif */}
              <div className="my-auto px-0.5 text-center z-10">
                <h4
                  className={`font-serif font-bold leading-snug line-clamp-3 ${dims.titleFont}`}
                  style={{ color: palette.textColor }}
                >
                  {book.title}
                </h4>
              </div>

              {/* Baris Bawah: Nama Penulis */}
              <div
                className="pt-1 text-center z-10"
                style={{ borderTop: `1px solid ${palette.ruleColor}` }}
              >
                <p
                  className={`font-sans font-medium truncate ${dims.authorFont}`}
                  style={{ color: palette.subTextColor }}
                >
                  {book.author}
                </p>
              </div>
            </>
          )}
        </div>

        {/* 2. KETEBALAN LEMBARAN HALAMAN KANAN (Right Page Stack) */}
        <div
          className="absolute top-[2px] left-0"
          style={{
            width: `${dims.pageDepth}px`,
            height: `${dims.height - 4}px`,
            transform: `translateX(${dims.width - halfDepth - 1}px) rotateY(90deg)`,
            background:
              'repeating-linear-gradient(90deg, #ffffff 0px, #f6f4ee 1.5px, #e5e0d3 3px)',
            boxShadow: 'inset 0 0 4px rgba(0, 0, 0, 0.16)'
          }}
        />

        {/* 3. PUNGGUNG BUKU KIRI (Left Spine) */}
        <div
          className="absolute top-0 left-0"
          style={{
            width: `${dims.pageDepth}px`,
            height: `${dims.height}px`,
            transform: `translateX(-${halfDepth}px) rotateY(-90deg)`,
            backgroundColor: palette.spineColor
          }}
        />

        {/* 4. SAMPUL BELAKANG & BAYANGAN JATUH 3D (Back Cover & Cast Shadow) */}
        <div
          className="absolute inset-0"
          style={{
            width: `${dims.width + 1}px`,
            height: `${dims.height}px`,
            transform: `translateZ(-${halfDepth}px)`,
            backgroundColor: '#12100E',
            borderRadius: '1px 3px 3px 1px',
            boxShadow:
              size === 'sm'
                ? '-5px 6px 14px rgba(0, 0, 0, 0.28), 2px 6px 10px rgba(0, 0, 0, 0.18)'
                : '-8px 10px 22px rgba(0, 0, 0, 0.32), 4px 12px 18px rgba(0, 0, 0, 0.22)'
          }}
        />
      </div>

      {/* Bayangan Dasar Rak di Bawah Buku */}
      <div
        className="pointer-events-none transition-all duration-500 rounded-full bg-black/30 blur-[3px]"
        style={{
          width: `${Math.round(dims.width * 0.88)}px`,
          height: size === 'sm' ? '4px' : '6px',
          marginTop: size === 'sm' ? '-1px' : '1px',
          transform: isHovered ? 'scaleX(1.06)' : 'scaleX(1)'
        }}
      />
    </div>
  );
}
