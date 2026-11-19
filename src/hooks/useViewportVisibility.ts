import { useEffect, useRef, useState } from 'react';

export interface UseViewportVisibilityOptions {
  /** Jarak pra-muat di luar viewport agar gambar siap sesaat sebelum di-scroll masuk layar */
  rootMargin?: string;
  threshold?: number;
  /** Jika true, visibilitas hanya perlu terpicu sekali lalu observer dilepas */
  once?: boolean;
  /** Jika true, lewati observer dan langsung anggap terlihat (mis. sudah di-cache di RAM) */
  initiallyVisible?: boolean;
}

/**
 * Hook pengamat visibilitas berbasis IntersectionObserver untuk true viewport lazy loading.
 * Menghentikan pengunduhan sampul/avatar dari Supabase Storage bagi kartu yang masih berada di luar layar.
 */
export function useViewportVisibility<T extends HTMLElement = HTMLDivElement>(
  options: UseViewportVisibilityOptions = {}
) {
  const {
    rootMargin = '180px',
    threshold = 0.01,
    once = true,
    initiallyVisible = false
  } = options;

  const ref = useRef<T | null>(null);
  const [isVisible, setIsVisible] = useState<boolean>(() => {
    if (initiallyVisible) return true;
    if (typeof window === 'undefined' || typeof IntersectionObserver === 'undefined') {
      return true;
    }
    return false;
  });

  useEffect(() => {
    if (initiallyVisible) {
      setIsVisible(true);
      return;
    }

    if (once && isVisible) {
      return;
    }

    if (typeof window === 'undefined' || typeof IntersectionObserver === 'undefined') {
      setIsVisible(true);
      return;
    }

    const node = ref.current;
    if (!node) return;

    const observer = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (entry.isIntersecting || entry.intersectionRatio > 0) {
            setIsVisible(true);
            if (once) {
              observer.disconnect();
            }
            return;
          }
        }
        if (!once) {
          setIsVisible(false);
        }
      },
      { rootMargin, threshold }
    );

    observer.observe(node);

    return () => {
      observer.disconnect();
    };
  }, [initiallyVisible, isVisible, once, rootMargin, threshold]);

  return { ref, isVisible };
}
