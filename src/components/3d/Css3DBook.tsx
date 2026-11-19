import React, { useState, useEffect } from 'react';
import { Book } from '../../types/database';
import { BookOpen } from 'lucide-react';
import { getSyncCachedCoverUrl } from '../common/BookCoverImage';
import { ensurePreloadedCoverUrl, getPreferBlobUrl, isImagePreloaded } from '../../lib/mediaPreloadCache';
import { OFFICIAL_LOGO_3D_URL } from '../common/MaktabahLogo';
import { useViewportVisibility } from '../../hooks/useViewportVisibility';

export interface Css3DBookProps {
  book: Book;
  coverUrl?: string | null;
  isHovered?: boolean;
  isDragging?: boolean;
  customYAngle?: number;
  scaleClassName?: string;
  badgeText?: string;
}

/**
 * Komponen Buku 3D Berbasis Spesifikasi CSS 3D Presisi:
 * - Rotate (default): -26 deg (menampilkan sampul depan asli & ketebalan kertas kanan secara jelas)
 * - Rotate (hover): 0 deg (berputar mulus menghadap lurus ke pemustaka saat di-hover/disentuh)
 * - Perspective: 500 px
 * - Anim. duration: smooth cubic-bezier transition
 * - Radius: 3 px
 * - Thickness: 50 px
 * - Width: 200 px
 * - Height: 300 px
 * - Pages offset: 0 px
 */
export function Css3DBook({
  book,
  coverUrl,
  isHovered = false,
  isDragging = false,
  customYAngle = 0,
  scaleClassName = 'scale-[0.40] sm:scale-[0.48] lg:scale-[0.58]',
  badgeText
}: Css3DBookProps) {
  const getInitialUrl = () => {
    const syncCached = getSyncCachedCoverUrl(book.cover_path);
    if (syncCached && isImagePreloaded(syncCached)) return syncCached;
    const preferred = getPreferBlobUrl(coverUrl);
    if (preferred && isImagePreloaded(preferred)) return preferred;
    return null;
  };
  const initialUrl = getInitialUrl();
  const { ref: visibilityRef, isVisible } = useViewportVisibility<HTMLDivElement>({
    rootMargin: '180px',
    initiallyVisible: Boolean(initialUrl)
  });
  const [resolvedCoverUrl, setResolvedCoverUrl] = useState<string | null>(initialUrl);
  const [imageError, setImageError] = useState(false);

  useEffect(() => {
    setImageError(false);
    const syncCached = getSyncCachedCoverUrl(book.cover_path);
    if (syncCached && isImagePreloaded(syncCached)) {
      setResolvedCoverUrl(syncCached);
      return;
    }

    const preferred = getPreferBlobUrl(coverUrl);
    if (preferred && isImagePreloaded(preferred)) {
      setResolvedCoverUrl(preferred);
      return;
    }

    if (!book.cover_path && !preferred) {
      setResolvedCoverUrl(null);
      return;
    }

    if (!isVisible) {
      return;
    }

    let isMounted = true;
    if (book.cover_path) {
      ensurePreloadedCoverUrl(book.cover_path).then((url) => {
        if (isMounted) {
          setResolvedCoverUrl(url || preferred || null);
        }
      });
    } else if (preferred) {
      setResolvedCoverUrl(preferred);
    }

    return () => {
      isMounted = false;
    };
  }, [coverUrl, book.cover_path, isVisible]);

  const pubYear = book.publication_year || 2026;
  const ddcCode = book.ddc_number || '297';

  // Sudut rotasi mengikuti spesifikasi referensi:
  // Default: -26deg | Hover: 0deg | Ditambah customYAngle bila mode Putar 3D aktif
  const baseAngle = isHovered ? 0 : -26;
  const currentRotateY = baseAngle + customYAngle;

  return (
    <div ref={visibilityRef} className="relative w-full h-full flex items-center justify-center select-none pointer-events-none">
      <div
        className={`absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 flex items-center justify-center w-[200px] h-[300px] shrink-0 select-none pointer-events-none ${scaleClassName} transition-transform duration-500 ease-out`}
        style={{
          perspective: '500px'
        }}
      >
        {/* OBJEK BUKU 3D (200px x 300px, Thickness: 50px, Perspective: 500px) */}
        <div
          className="relative w-[200px] h-[300px]"
          style={{
            transformStyle: 'preserve-3d',
            transform: `rotateY(${currentRotateY}deg)`,
            transition: isDragging
              ? 'none'
              : 'transform 1.15s cubic-bezier(0.22, 1, 0.36, 1)',
            willChange: isHovered || isDragging ? 'transform' : 'auto'
          }}
        >
          {/* 1. MUKA SAMPUL DEPAN (Front Cover: 200x300, translateZ(25px), Radius: 3px) */}
          <div
            className="absolute inset-0 overflow-hidden bg-[#166554]"
            style={{
              width: '200px',
              height: '300px',
              transform: 'translateZ(25px)',
              borderRadius: '0 3px 3px 0',
              boxShadow: '5px 5px 20px rgba(0, 0, 0, 0.25)',
              backfaceVisibility: 'hidden'
            }}
          >
            {resolvedCoverUrl && !imageError ? (
              <div className="relative w-full h-full bg-[#0D3222]">
                <img
                  src={resolvedCoverUrl}
                  alt={book.title}
                  loading="eager"
                  decoding={isImagePreloaded(resolvedCoverUrl) ? 'sync' : 'async'}
                  onError={() => setImageError(true)}
                  className="w-full h-full object-fill select-none pointer-events-none"
                  style={{ borderRadius: '0 3px 3px 0' }}
                />
                {/* Efek Lipatan Engsel Buku (Spine Crease Highlight) */}
                <div
                  className="absolute inset-0 pointer-events-none"
                  style={{
                    background:
                      'linear-gradient(90deg, rgba(0,0,0,0.22) 0%, rgba(255,255,255,0.14) 2.5%, rgba(0,0,0,0.06) 5%, transparent 10%)'
                  }}
                />
              </div>
            ) : (
              /* Sampul Hardcover Klasik Maktabah (Fallback jika buku tanpa gambar cover) */
              <div
                className="w-full h-full p-5 flex flex-col justify-between text-white relative"
                style={{
                  background:
                    'linear-gradient(135deg, #2B2118 0%, #166554 52%, #0D3222 100%)',
                  borderRadius: '0 3px 3px 0'
                }}
              >
                <div className="absolute inset-3 border border-[#2EAF90]/45 rounded-xs pointer-events-none" />

                <div className="flex items-center justify-between z-10">
                  <span className="text-[11px] font-bold tracking-widest text-[#2EAF90] uppercase truncate max-w-[100px]">
                    {book.author?.split(' ')[0] || 'MAKTABAH'}
                  </span>
                  <span className="text-xs font-mono font-bold bg-[#2EAF90]/20 text-[#2EAF90] px-2 py-0.5 rounded border border-[#2EAF90]/40">
                    {ddcCode}
                  </span>
                </div>

                <div className="my-auto text-center z-10 px-2 space-y-2.5">
                  <div className="w-10 h-1 bg-[#2EAF90] mx-auto rounded-full" />
                  <h3 className="text-lg font-bold text-white leading-snug line-clamp-3 drop-shadow-sm font-serif">
                    {book.title}
                  </h3>
                  <p className="text-xs text-[#2EAF90]/90 italic truncate">
                    {book.author}
                  </p>
                </div>

                <div className="flex items-center justify-between text-[11px] font-mono text-[#2EAF90]/75 z-10 border-t border-[#2EAF90]/25 pt-2">
                  <span>MAKTABAH</span>
                  <span>{pubYear}</span>
                </div>

                <div
                  className="absolute inset-0 pointer-events-none"
                  style={{
                    background:
                      'linear-gradient(90deg, rgba(0,0,0,0.35) 0%, rgba(255,255,255,0.12) 3%, transparent 10%)'
                  }}
                />
              </div>
            )}

            {badgeText && (
              <div className="absolute top-3 right-3 z-20">
                <span className="px-2.5 py-1 rounded-md bg-black/80 backdrop-blur-xs text-[#2EAF90] font-mono font-bold text-sm border border-[#2EAF90]/50 shadow-md">
                  {badgeText}
                </span>
              </div>
            )}
          </div>

          {/* 2. KETEBALAN LEMBARAN HALAMAN KANAN (Right Page Block: Thickness 50px, Pages offset 0px) */}
          <div
            className="absolute left-0"
            style={{
              top: '3px',
              width: '48px',
              height: '294px',
              transform: 'translateX(174px) rotateY(90deg)',
              background:
                'linear-gradient(90deg, #ffffff 0%, #f9f9f9 5%, #ffffff 10%, #f9f9f9 15%, #ffffff 20%, #f9f9f9 25%, #ffffff 30%, #f9f9f9 35%, #ffffff 40%, #f9f9f9 45%, #ffffff 50%, #f9f9f9 55%, #ffffff 60%, #f9f9f9 65%, #ffffff 70%, #f9f9f9 75%, #ffffff 80%, #f9f9f9 85%, #ffffff 90%, #f9f9f9 95%, #ffffff 100%)',
              boxShadow: 'inset 0 0 8px rgba(0, 0, 0, 0.12)'
            }}
          />

          {/* 3. KETEBALAN HALAMAN ATAS & BAWAH (Top & Bottom Page Block) */}
          <div
            className="absolute left-[2px]"
            style={{
              top: '3px',
              width: '196px',
              height: '48px',
              transform: 'translateY(-24px) rotateX(90deg)',
              background:
                'linear-gradient(0deg, #ffffff 0%, #f6f6f6 20%, #ffffff 40%, #f6f6f6 60%, #ffffff 80%, #f5f5f5 100%)'
            }}
          />
          <div
            className="absolute left-[2px]"
            style={{
              bottom: '3px',
              width: '196px',
              height: '48px',
              transform: 'translateY(24px) rotateX(-90deg)',
              background:
                'linear-gradient(0deg, #f2f2f2 0%, #eaeaea 25%, #f7f7f7 50%, #eaeaea 75%, #f2f2f2 100%)',
              boxShadow: 'inset 0 0 8px rgba(0, 0, 0, 0.16)'
            }}
          />

          {/* 4. PUNGGUNG BUKU KIRI (Left Spine Face: width 50px untuk rotasi 360 derajat) */}
          <div
            className="absolute top-0 left-0 flex items-center justify-center overflow-hidden"
            style={{
              width: '50px',
              height: '300px',
              transform: 'translateX(-25px) rotateY(-90deg)',
              background: 'linear-gradient(to right, #081c13 0%, #166554 50%, #0b261a 100%)',
              borderLeft: '1px solid rgba(46, 175, 144, 0.35)',
              borderRight: '1px solid rgba(0, 0, 0, 0.45)'
            }}
          >
            <div className="flex items-center space-x-2 rotate-90 whitespace-nowrap text-xs font-bold text-[#2EAF90] tracking-widest uppercase font-serif">
              <BookOpen className="w-3.5 h-3.5 text-[#2EAF90] -rotate-90 shrink-0" />
              <span className="truncate max-w-[220px]">{book.title}</span>
            </div>
          </div>

          {/* 5. SAMPUL BELAKANG & BAYANGAN JATUH 3D REALISTIS (Back Cover: translateZ(-25px), Radius: 3px) */}
          <div
            className="absolute inset-0"
            style={{
              width: '200px',
              height: '300px',
              transform: 'translateZ(-25px)',
              backgroundColor: '#071911',
              borderRadius: '0 3px 3px 0',
              boxShadow:
                '-10px 0 50px 10px rgba(0, 0, 0, 0.32), -6px 18px 28px rgba(0, 0, 0, 0.24)'
            }}
          />

          {/* 6. DETAIL SAMPUL BELAKANG SAAT DIPUTAR 180 DERAJAT */}
          <div
            className="absolute inset-0 p-5 text-white/75 flex flex-col justify-between border border-stone-800"
            style={{
              width: '200px',
              height: '300px',
              transform: 'translateZ(-25.5px) rotateY(180deg)',
              borderRadius: '3px 0 0 3px',
              background: 'linear-gradient(135deg, #123324 0%, #071911 100%)',
              backfaceVisibility: 'hidden'
            }}
          >
            <div className="border border-[#2EAF90]/35 p-3.5 rounded h-full flex flex-col justify-between text-[11px] font-mono">
              <div className="flex justify-between text-[#2EAF90]">
                <span>CATALOG ID</span>
                <span>{book.id.slice(0, 6)}</span>
              </div>
              <div className="text-center my-auto space-y-2 flex flex-col items-center">
                <img
                  src={OFFICIAL_LOGO_3D_URL}
                  alt="مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ"
                  className="h-16 w-auto object-contain select-none"
                />
                <p className="text-[10px] text-stone-300 line-clamp-4 leading-relaxed font-sans">
                  {book.description ||
                    'Naskah terverifikasi dalam katalog perpustakaan digital Maktabah Elektronik.'}
                </p>
              </div>
              <div className="text-right text-[#2EAF90]/85">
                ISBN: {book.isbn || 'TERPROTEKSI'}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
