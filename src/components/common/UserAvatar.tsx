import React, { useState, useEffect, useRef } from 'react';
import { User, Loader2 } from 'lucide-react';
import {
  clearAvatarUrlCache,
  ensurePreloadedAvatarUrl,
  getSyncCachedAvatarUrl,
  invalidateAvatarUrl,
  isDirectMediaUrl,
  isImagePreloaded,
  resolveAvatarSignedUrl
} from '../../lib/mediaPreloadCache';
import { useViewportVisibility } from '../../hooks/useViewportVisibility';

export { clearAvatarUrlCache, getSyncCachedAvatarUrl, resolveAvatarSignedUrl };

interface UserAvatarProps {
  avatarPath?: string | null;
  previewUrl?: string | null;
  name?: string | null;
  size?: 'sm' | 'md' | 'lg' | 'xl' | '2xl';
  className?: string;
  fallbackClassName?: string;
  showBorder?: boolean;
  borderClassName?: string;
}

const sizeClasses = {
  sm: 'w-8 h-8 text-xs',
  md: 'w-9 h-9 text-xs',
  lg: 'w-12 h-12 text-sm',
  xl: 'w-16 h-16 text-xl',
  '2xl': 'w-24 h-24 text-2xl'
};

const iconSizes = {
  sm: 'w-4 h-4',
  md: 'w-4 h-4',
  lg: 'w-6 h-6',
  xl: 'w-8 h-8',
  '2xl': 'w-12 h-12'
};

export function UserAvatar({
  avatarPath,
  previewUrl,
  name,
  size = 'md',
  className = '',
  fallbackClassName = '',
  showBorder = true,
  borderClassName = 'border-[#2EAF90]/40'
}: UserAvatarProps) {
  const initialDirect =
    previewUrl || (avatarPath && isDirectMediaUrl(avatarPath) ? avatarPath : null);
  const initialSync = initialDirect ? null : getSyncCachedAvatarUrl(avatarPath);
  const initialReady =
    initialDirect || (initialSync && isImagePreloaded(initialSync) ? initialSync : null);
  const { ref: visibilityRef, isVisible } = useViewportVisibility<HTMLDivElement>({
    rootMargin: '160px',
    initiallyVisible: Boolean(initialReady)
  });
  const [resolvedUrl, setResolvedUrl] = useState<string | null>(initialReady);
  const [loading, setLoading] = useState(() => Boolean(!previewUrl && avatarPath && !initialReady));
  const [hasError, setHasError] = useState(false);
  const retriedRef = useRef(false);

  // If a previewUrl is given (e.g. from local file selection), use it immediately
  useEffect(() => {
    if (previewUrl) {
      setResolvedUrl(previewUrl);
      setHasError(false);
      setLoading(false);
    }
  }, [previewUrl]);

  useEffect(() => {
    if (previewUrl) return;
    retriedRef.current = false;

    if (!avatarPath) {
      setResolvedUrl(null);
      setLoading(false);
      setHasError(false);
      return;
    }

    if (isDirectMediaUrl(avatarPath)) {
      setResolvedUrl(avatarPath);
      setLoading(false);
      setHasError(false);
      return;
    }

    const cached = getSyncCachedAvatarUrl(avatarPath);
    if (cached && isImagePreloaded(cached)) {
      setResolvedUrl(cached);
      setLoading(false);
      setHasError(false);
      return;
    }

    if (!isVisible) {
      setLoading(true);
      setHasError(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setHasError(false);

    ensurePreloadedAvatarUrl(avatarPath)
      .then((url) => {
        if (!isMounted) return;
        if (url) {
          setResolvedUrl(url);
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
  }, [avatarPath, previewUrl, isVisible]);

  const handleImgError = () => {
    if (!previewUrl && avatarPath && !isDirectMediaUrl(avatarPath) && !retriedRef.current) {
      retriedRef.current = true;
      invalidateAvatarUrl(avatarPath);
      ensurePreloadedAvatarUrl(avatarPath).then((freshUrl) => {
        if (freshUrl) {
          setResolvedUrl(freshUrl);
          setHasError(false);
        } else {
          setHasError(true);
        }
      });
      return;
    }
    setHasError(true);
  };

  const initial = name?.trim() ? name.trim().charAt(0).toUpperCase() : null;
  const dimensionClass = sizeClasses[size] || sizeClasses.md;
  const iconDimension = iconSizes[size] || iconSizes.md;
  const borderStyle = showBorder ? `border-2 ${borderClassName}` : '';

  return (
    <div
      ref={visibilityRef}
      className={`relative rounded-full overflow-hidden shrink-0 flex items-center justify-center select-none bg-[#166554]/10 text-[#166554] font-bold ${dimensionClass} ${borderStyle} ${className}`}
    >
      {loading ? (
        <div className="absolute inset-0 flex items-center justify-center bg-stone-100 animate-pulse">
          <Loader2 className={`${iconDimension} animate-spin text-[#2EAF90]`} />
        </div>
      ) : resolvedUrl && !hasError ? (
          <img
            src={resolvedUrl}
            alt={name ? `Foto ${name}` : 'Avatar Pengguna'}
            className="w-full h-full object-cover rounded-full"
            loading={isImagePreloaded(resolvedUrl) ? 'eager' : 'lazy'}
            decoding={isImagePreloaded(resolvedUrl) ? 'sync' : 'async'}
            onError={handleImgError}
          />
      ) : initial ? (
        <span className={`font-semibold ${fallbackClassName || 'text-[#166554]'}`}>
          {initial}
        </span>
      ) : (
        <User className={`${iconDimension} text-[#166554]/60 ${fallbackClassName}`} />
      )}
    </div>
  );
}
