import React, { useState, useEffect, useRef } from 'react';
import { BookOpen, Image as ImageIcon, Loader2 } from 'lucide-react';
import {
  clearCoverUrlCache,
  ensurePreloadedCoverUrl,
  getSyncCachedCoverUrl,
  invalidateCoverUrl,
  isImagePreloaded,
  resolveBookCoverSignedUrl
} from '../../lib/mediaPreloadCache';
import { useViewportVisibility } from '../../hooks/useViewportVisibility';

export { clearCoverUrlCache, getSyncCachedCoverUrl, resolveBookCoverSignedUrl };

interface BookCoverImageProps {
  coverPath?: string | null;
  alt: string;
  className?: string;
  containerClassName?: string;
  fallbackIconClassName?: string;
  onClick?: () => void;
  showHoverZoom?: boolean;
}

export function BookCoverImage({
  coverPath,
  alt,
  className = 'w-full h-full object-cover',
  containerClassName = 'relative overflow-hidden rounded-lg bg-[#FAF7F0] flex items-center justify-center border border-[#2EAF90]/20',
  fallbackIconClassName = 'w-5 h-5 text-[#2EAF90]',
  onClick,
  showHoverZoom = false
}: BookCoverImageProps) {
  const initialCached = getSyncCachedCoverUrl(coverPath);
  const initialReadyUrl = initialCached && isImagePreloaded(initialCached) ? initialCached : null;
  const { ref: visibilityRef, isVisible } = useViewportVisibility<HTMLDivElement>({
    rootMargin: '180px',
    initiallyVisible: Boolean(initialReadyUrl)
  });
  const [imageUrl, setImageUrl] = useState<string | null>(initialReadyUrl);
  const [loading, setLoading] = useState(() => Boolean(coverPath && !initialReadyUrl));
  const [hasError, setHasError] = useState(false);
  const retriedRef = useRef(false);

  useEffect(() => {
    retriedRef.current = false;

    if (!coverPath) {
      setImageUrl(null);
      setLoading(false);
      setHasError(false);
      return;
    }

    const cached = getSyncCachedCoverUrl(coverPath);
    if (cached && isImagePreloaded(cached)) {
      setImageUrl(cached);
      setLoading(false);
      setHasError(false);
      return;
    }

    // Tunda unduhan jaringan hingga elemen sampul benar-benar mendekati atau masuk viewport
    if (!isVisible) {
      setLoading(true);
      setHasError(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setHasError(false);

    ensurePreloadedCoverUrl(coverPath)
      .then((url) => {
        if (!isMounted) return;
        if (url) {
          setImageUrl(url);
          setHasError(false);
        } else {
          setHasError(true);
        }
      })
      .finally(() => {
        if (isMounted) setLoading(false);
      });

    return () => {
      isMounted = false;
    };
  }, [coverPath, isVisible]);

  const handleImgError = () => {
    if (coverPath && !retriedRef.current) {
      retriedRef.current = true;
      invalidateCoverUrl(coverPath);
      ensurePreloadedCoverUrl(coverPath).then((freshUrl) => {
        if (freshUrl) {
          setImageUrl(freshUrl);
          setHasError(false);
        } else {
          setHasError(true);
        }
      });
      return;
    }
    setHasError(true);
  };

  return (
    <div
      ref={visibilityRef}
      className={`${containerClassName} ${onClick ? 'cursor-pointer group' : ''}`}
      onClick={onClick}
      role={onClick ? 'button' : undefined}
      tabIndex={onClick ? 0 : undefined}
      onKeyDown={onClick ? (e) => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); onClick(); } } : undefined}
      title={alt}
    >
      {loading ? (
        <div className="flex flex-col items-center justify-center p-2 text-stone-400">
          <Loader2 className="w-4 h-4 animate-spin text-[#166554]" />
        </div>
      ) : imageUrl && !hasError ? (
        <div className="relative w-full h-full">
          <img
            src={imageUrl}
            alt={alt}
            onError={handleImgError}
            className={`${className} transition-transform duration-300 ${showHoverZoom && onClick ? 'group-hover:scale-105' : ''}`}
            loading={isImagePreloaded(imageUrl) ? 'eager' : 'lazy'}
            decoding={isImagePreloaded(imageUrl) ? 'sync' : 'async'}
          />
          {showHoverZoom && onClick && (
            <div className="absolute inset-0 bg-[#166554]/30 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center text-white">
              <ImageIcon className="w-4 h-4 drop-shadow" />
            </div>
          )}
        </div>
      ) : (
        <div className="flex flex-col items-center justify-center p-2 text-center select-none">
          <BookOpen className={fallbackIconClassName} />
        </div>
      )}
    </div>
  );
}
