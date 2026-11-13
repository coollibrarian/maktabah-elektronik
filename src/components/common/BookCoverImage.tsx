import React, { useState, useEffect } from 'react';
import { BookOpen, Image as ImageIcon, Loader2 } from 'lucide-react';
import { catalogService } from '../../services/catalogService';

interface BookCoverImageProps {
  coverPath?: string | null;
  alt: string;
  className?: string;
  containerClassName?: string;
  fallbackIconClassName?: string;
  onClick?: () => void;
  showHoverZoom?: boolean;
}

// In-memory cache for signed URLs to prevent duplicate network calls
const coverUrlCache = new Map<string, { url: string; expiresAt: number }>();
const inflightCoverRequests = new Map<string, Promise<string | null>>();

export function clearCoverUrlCache(): void {
  coverUrlCache.clear();
  inflightCoverRequests.clear();
}

export function getSyncCachedCoverUrl(coverPath?: string | null): string | null {
  if (!coverPath) return null;
  const cached = coverUrlCache.get(coverPath);
  if (cached && cached.expiresAt > Date.now()) {
    return cached.url;
  }
  return null;
}

export function resolveBookCoverSignedUrl(coverPath?: string | null): Promise<string | null> {
  if (!coverPath) return Promise.resolve(null);

  const cachedUrl = getSyncCachedCoverUrl(coverPath);
  if (cachedUrl) {
    return Promise.resolve(cachedUrl);
  }

  const existingInflight = inflightCoverRequests.get(coverPath);
  if (existingInflight) {
    return existingInflight;
  }

  const requestPromise = catalogService
    .getSignedMediaUrl('book-covers', coverPath, 3600)
    .then((url) => {
      if (url) {
        coverUrlCache.set(coverPath, {
          url,
          expiresAt: Date.now() + 50 * 60 * 1000
        });
        return url;
      }
      return null;
    })
    .catch(() => null)
    .finally(() => {
      inflightCoverRequests.delete(coverPath);
    });

  inflightCoverRequests.set(coverPath, requestPromise);
  return requestPromise;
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
  const [imageUrl, setImageUrl] = useState<string | null>(() => getSyncCachedCoverUrl(coverPath));
  const [loading, setLoading] = useState(false);
  const [hasError, setHasError] = useState(false);

  useEffect(() => {
    if (!coverPath) {
      setImageUrl(null);
      setLoading(false);
      setHasError(false);
      return;
    }

    const cached = getSyncCachedCoverUrl(coverPath);
    if (cached) {
      setImageUrl(cached);
      setLoading(false);
      setHasError(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setHasError(false);

    resolveBookCoverSignedUrl(coverPath)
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
  }, [coverPath]);

  return (
    <div 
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
            onError={() => setHasError(true)}
            className={`${className} transition-transform duration-300 ${showHoverZoom && onClick ? 'group-hover:scale-105' : ''}`}
            loading="lazy"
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
