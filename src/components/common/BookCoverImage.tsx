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

export function BookCoverImage({
  coverPath,
  alt,
  className = 'w-full h-full object-cover',
  containerClassName = 'relative overflow-hidden rounded-lg bg-[#F5F0E6] flex items-center justify-center border border-[#D9B76A]/20',
  fallbackIconClassName = 'w-5 h-5 text-[#D9B76A]',
  onClick,
  showHoverZoom = false
}: BookCoverImageProps) {
  const [imageUrl, setImageUrl] = useState<string | null>(null);
  const [loading, setLoading] = useState(false);
  const [hasError, setHasError] = useState(false);

  useEffect(() => {
    if (!coverPath) {
      setImageUrl(null);
      setLoading(false);
      setHasError(false);
      return;
    }

    // Check memory cache
    const cached = coverUrlCache.get(coverPath);
    if (cached && cached.expiresAt > Date.now()) {
      setImageUrl(cached.url);
      setLoading(false);
      setHasError(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setHasError(false);

    catalogService
      .getSignedMediaUrl('book-covers', coverPath, 3600)
      .then((url) => {
        if (!isMounted) return;
        if (url) {
          // Cache URL for 50 minutes (expires in 60 mins)
          coverUrlCache.set(coverPath, {
            url,
            expiresAt: Date.now() + 50 * 60 * 1000
          });
          setImageUrl(url);
          setHasError(false);
        } else {
          setHasError(true);
        }
      })
      .catch(() => {
        if (isMounted) setHasError(true);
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
          <Loader2 className="w-4 h-4 animate-spin text-[#174B35]" />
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
            <div className="absolute inset-0 bg-[#174B35]/30 opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center text-white">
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
