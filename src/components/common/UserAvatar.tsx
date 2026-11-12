import React, { useState, useEffect } from 'react';
import { User, Loader2 } from 'lucide-react';
import { catalogService } from '../../services/catalogService';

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

// In-memory cache for avatar signed URLs to prevent repeated network requests
const avatarSignedUrlCache = new Map<string, { url: string; expiresAt: number }>();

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
  const [resolvedUrl, setResolvedUrl] = useState<string | null>(previewUrl || null);
  const [loading, setLoading] = useState(false);
  const [hasError, setHasError] = useState(false);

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

    if (!avatarPath) {
      setResolvedUrl(null);
      setLoading(false);
      setHasError(false);
      return;
    }

    // Direct URLs (data:, blob:, http://, https://)
    if (avatarPath.startsWith('http') || avatarPath.startsWith('blob:') || avatarPath.startsWith('data:')) {
      setResolvedUrl(avatarPath);
      setLoading(false);
      setHasError(false);
      return;
    }

    // Clean storage path: remove leading "avatars/" if accidentally included
    const cleanPath = avatarPath.startsWith('avatars/') ? avatarPath.replace(/^avatars\//, '') : avatarPath;

    // Check in-memory cache
    const cached = avatarSignedUrlCache.get(cleanPath);
    if (cached && cached.expiresAt > Date.now()) {
      setResolvedUrl(cached.url);
      setLoading(false);
      setHasError(false);
      return;
    }

    let isMounted = true;
    setLoading(true);
    setHasError(false);

    catalogService
      .getSignedMediaUrl('avatars', cleanPath, 3600)
      .then((url) => {
        if (!isMounted) return;
        if (url) {
          avatarSignedUrlCache.set(cleanPath, {
            url,
            expiresAt: Date.now() + 50 * 60 * 1000 // 50 mins cache
          });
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
  }, [avatarPath, previewUrl]);

  const initial = name?.trim() ? name.trim().charAt(0).toUpperCase() : null;
  const dimensionClass = sizeClasses[size] || sizeClasses.md;
  const iconDimension = iconSizes[size] || iconSizes.md;
  const borderStyle = showBorder ? `border-2 ${borderClassName}` : '';

  return (
    <div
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
          onError={() => setHasError(true)}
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
