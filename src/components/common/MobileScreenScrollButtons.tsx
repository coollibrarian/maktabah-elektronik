import React, { useEffect, useState, useCallback, useRef } from 'react';
import { ChevronUp, ChevronDown, ChevronsUp, ChevronsDown } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

interface MobileScreenScrollButtonsProps {
  /** Ref opsional ke kontainer scroll khusus; bila tidak ada atau pakai window scroll, gunakan document scroll */
  scrollContainerRef?: React.RefObject<HTMLElement | null>;
  /** Mode scroll dokumen utama (window/documentElement) — default true agar seragam untuk satu scrollbar halaman */
  useWindowScroll?: boolean;
  /** Key aktif (mis. activeMenu / activeView) untuk mereset posisi & memperbarui metrik scroll */
  activeViewKey?: string;
  /** Varian warna sesuai area: 'librarian' (hijau-emas gelap) atau 'member' (hijau zamrud-emas) */
  variant?: 'librarian' | 'member';
}

export const MobileScreenScrollButtons: React.FC<MobileScreenScrollButtonsProps> = ({
  scrollContainerRef,
  useWindowScroll = true,
  activeViewKey,
  variant = 'librarian',
}) => {
  const { isIndonesian } = useLanguage();
  const [canScrollUp, setCanScrollUp] = useState(false);
  const [canScrollDown, setCanScrollDown] = useState(false);
  const [isScrollable, setIsScrollable] = useState(false);
  const [scrollProgress, setScrollProgress] = useState(0);
  const [isInteracting, setIsInteracting] = useState(false);
  const holdIntervalRef = useRef<number | null>(null);
  const idleTimeoutRef = useRef<number | null>(null);

  const getScrollMetrics = useCallback(() => {
    if (!useWindowScroll && scrollContainerRef?.current) {
      const el = scrollContainerRef.current;
      return {
        isWindow: false as const,
        el,
        scrollTop: el.scrollTop,
        scrollHeight: el.scrollHeight,
        clientHeight: el.clientHeight,
      };
    }

    const docEl = document.scrollingElement || document.documentElement;
    const scrollTop = window.scrollY ?? window.pageYOffset ?? docEl.scrollTop ?? 0;
    const clientHeight = window.innerHeight || docEl.clientHeight || 0;
    const scrollHeight = Math.max(docEl.scrollHeight, document.body?.scrollHeight || 0);

    return {
      isWindow: true as const,
      el: null,
      scrollTop,
      scrollHeight,
      clientHeight,
    };
  }, [scrollContainerRef, useWindowScroll]);

  const pulseActiveState = useCallback(() => {
    setIsInteracting(true);
    if (idleTimeoutRef.current !== null) {
      window.clearTimeout(idleTimeoutRef.current);
    }
    idleTimeoutRef.current = window.setTimeout(() => {
      setIsInteracting(false);
    }, 1500);
  }, []);

  const updateScrollMetrics = useCallback(() => {
    const { scrollTop, scrollHeight, clientHeight } = getScrollMetrics();
    const maxScroll = Math.max(0, scrollHeight - clientHeight);
    const scrollable = maxScroll > 24;

    setIsScrollable(scrollable);
    setCanScrollUp(scrollTop > 12);
    setCanScrollDown(scrollTop < maxScroll - 12);
    setScrollProgress(
      maxScroll > 0 ? Math.min(100, Math.max(0, Math.round((scrollTop / maxScroll) * 100))) : 0
    );
  }, [getScrollMetrics]);

  // Reset scroll ke atas saat berpindah menu utama & pantau perubahan ukuran konten
  useEffect(() => {
    const { isWindow, el } = getScrollMetrics();
    if (isWindow) {
      window.scrollTo({ top: 0, behavior: 'auto' });
    } else if (el) {
      el.scrollTo({ top: 0, behavior: 'auto' });
    }
    updateScrollMetrics();

    const timer1 = window.setTimeout(updateScrollMetrics, 120);
    const timer2 = window.setTimeout(updateScrollMetrics, 450);

    return () => {
      window.clearTimeout(timer1);
      window.clearTimeout(timer2);
    };
  }, [activeViewKey, getScrollMetrics, updateScrollMetrics]);

  useEffect(() => {
    updateScrollMetrics();

    const handleScroll = () => {
      updateScrollMetrics();
      pulseActiveState();
    };

    const targetEl = !useWindowScroll ? scrollContainerRef?.current : null;
    if (targetEl) {
      targetEl.addEventListener('scroll', handleScroll, { passive: true });
    } else {
      window.addEventListener('scroll', handleScroll, { passive: true });
    }
    window.addEventListener('resize', updateScrollMetrics, { passive: true });

    let resizeObserver: ResizeObserver | null = null;
    if (typeof ResizeObserver !== 'undefined') {
      resizeObserver = new ResizeObserver(() => {
        updateScrollMetrics();
      });
      if (targetEl) {
        resizeObserver.observe(targetEl);
        if (targetEl.firstElementChild) {
          resizeObserver.observe(targetEl.firstElementChild);
        }
      } else {
        resizeObserver.observe(document.documentElement);
        if (document.body) {
          resizeObserver.observe(document.body);
        }
      }
    }

    let mutationObserver: MutationObserver | null = null;
    if (typeof MutationObserver !== 'undefined') {
      mutationObserver = new MutationObserver(() => {
        updateScrollMetrics();
      });
      const observeRoot = targetEl || scrollContainerRef?.current || document.body;
      if (observeRoot) {
        mutationObserver.observe(observeRoot, { childList: true, subtree: true });
      }
    }

    return () => {
      if (targetEl) {
        targetEl.removeEventListener('scroll', handleScroll);
      } else {
        window.removeEventListener('scroll', handleScroll);
      }
      window.removeEventListener('resize', updateScrollMetrics);
      if (resizeObserver) resizeObserver.disconnect();
      if (mutationObserver) mutationObserver.disconnect();
    };
  }, [scrollContainerRef, useWindowScroll, updateScrollMetrics, pulseActiveState]);

  const stopHoldScroll = useCallback(() => {
    if (holdIntervalRef.current !== null) {
      window.clearInterval(holdIntervalRef.current);
      holdIntervalRef.current = null;
    }
  }, []);

  useEffect(() => {
    return () => {
      stopHoldScroll();
      if (idleTimeoutRef.current !== null) {
        window.clearTimeout(idleTimeoutRef.current);
      }
    };
  }, [stopHoldScroll]);

  const scrollByStep = useCallback(
    (direction: 'up' | 'down', smooth = true) => {
      const { isWindow, el, clientHeight } = getScrollMetrics();
      pulseActiveState();
      const step = Math.max(220, Math.round(clientHeight * 0.65));
      const delta = direction === 'up' ? -step : step;
      if (isWindow) {
        window.scrollBy({ top: delta, behavior: smooth ? 'smooth' : 'auto' });
      } else if (el) {
        el.scrollBy({ top: delta, behavior: smooth ? 'smooth' : 'auto' });
      }
    },
    [getScrollMetrics, pulseActiveState]
  );

  const scrollToEdge = useCallback(
    (edge: 'top' | 'bottom') => {
      const { isWindow, el, scrollHeight } = getScrollMetrics();
      pulseActiveState();
      const targetTop = edge === 'top' ? 0 : scrollHeight;
      if (isWindow) {
        window.scrollTo({ top: targetTop, behavior: 'smooth' });
      } else if (el) {
        el.scrollTo({ top: targetTop, behavior: 'smooth' });
      }
    },
    [getScrollMetrics, pulseActiveState]
  );

  const startHoldScroll = useCallback(
    (direction: 'up' | 'down') => {
      pulseActiveState();
      stopHoldScroll();
      holdIntervalRef.current = window.setInterval(() => {
        const { isWindow, el } = getScrollMetrics();
        const delta = direction === 'up' ? -90 : 90;
        if (isWindow) {
          window.scrollBy({ top: delta, behavior: 'auto' });
        } else if (el) {
          el.scrollBy({ top: delta, behavior: 'auto' });
        }
      }, 60);
    },
    [getScrollMetrics, stopHoldScroll, pulseActiveState]
  );

  if (!isScrollable) {
    return null;
  }

  const isLibrarian = variant === 'librarian';

  return (
    <div
      className="lg:hidden fixed right-1.5 bottom-mobile-tabbar md:bottom-3 z-30 flex flex-col items-center select-none pointer-events-none"
      aria-label={isIndonesian ? 'Kontrol Scroll Layar Mobile' : 'Mobile Screen Scroll Controls'}
    >
      <div
        className={`pointer-events-auto flex flex-col items-center rounded-xl p-0.5 shadow-[0_4px_14px_rgba(0,0,0,0.32)] border transition-opacity duration-150 ${
          isInteracting ? 'opacity-100 scale-100' : 'opacity-70 hover:opacity-100'
        } ${
          isLibrarian
            ? 'bg-[#0D3222]/90 border-[#2EAF90]/40 text-[#F5E6C8]'
            : 'bg-[#123B2A]/90 border-[#2EAF90]/40 text-[#FAF7F0]'
        }`}
      >
        {/* Tombol Cepat ke Puncak Layar (Muncul saat sudah scroll > 35%) */}
        {canScrollUp && scrollProgress > 35 && (
          <button
            type="button"
            onClick={() => scrollToEdge('top')}
            title={isIndonesian ? 'Ke Puncak Halaman' : 'Jump to Top'}
            aria-label={isIndonesian ? 'Kembali ke puncak halaman' : 'Back to top of page'}
            className="w-6 h-4 flex items-center justify-center rounded-t-lg text-[#2EAF90] hover:bg-white/10 active:scale-90 transition-all border-b border-white/10 cursor-pointer"
          >
            <ChevronsUp className="w-3 h-3 stroke-[2.25]" />
          </button>
        )}

        {/* Tombol Scroll Naik (Ukuran Ringkas, Area Sentuh Responsif) */}
        <button
          type="button"
          onClick={() => scrollByStep('up', true)}
          onDoubleClick={() => scrollToEdge('top')}
          onTouchStart={() => startHoldScroll('up')}
          onTouchEnd={stopHoldScroll}
          onTouchCancel={stopHoldScroll}
          onMouseDown={() => startHoldScroll('up')}
          onMouseUp={stopHoldScroll}
          onMouseLeave={stopHoldScroll}
          disabled={!canScrollUp}
          title={isIndonesian ? 'Scroll ke Atas' : 'Scroll Up'}
          aria-label={isIndonesian ? 'Scroll layar ke atas' : 'Scroll screen up'}
          className={`w-6 h-6 flex items-center justify-center rounded-lg transition-all ${
            canScrollUp
              ? 'text-[#F5E6C8] hover:bg-[#2EAF90]/20 active:bg-[#2EAF90] active:text-[#0D3222] active:scale-90 cursor-pointer'
              : 'text-white/20 cursor-not-allowed'
          }`}
        >
          <ChevronUp className="w-3.5 h-3.5 stroke-[2.5]" />
        </button>

        {/* Indikator Posisi Scroll Mikro (%) */}
        <div
          className="px-0.5 py-[1px] text-[7.5px] leading-none font-mono font-bold tracking-tighter text-[#2EAF90]/90 border-y border-white/10 w-full text-center"
          aria-hidden="true"
        >
          {scrollProgress}%
        </div>

        {/* Tombol Scroll Turun (Ukuran Ringkas, Area Sentuh Responsif) */}
        <button
          type="button"
          onClick={() => scrollByStep('down', true)}
          onDoubleClick={() => scrollToEdge('bottom')}
          onTouchStart={() => startHoldScroll('down')}
          onTouchEnd={stopHoldScroll}
          onTouchCancel={stopHoldScroll}
          onMouseDown={() => startHoldScroll('down')}
          onMouseUp={stopHoldScroll}
          onMouseLeave={stopHoldScroll}
          disabled={!canScrollDown}
          title={isIndonesian ? 'Scroll ke Bawah' : 'Scroll Down'}
          aria-label={isIndonesian ? 'Scroll layar ke bawah' : 'Scroll screen down'}
          className={`w-6 h-6 flex items-center justify-center rounded-lg transition-all ${
            canScrollDown
              ? 'text-[#F5E6C8] hover:bg-[#2EAF90]/20 active:bg-[#2EAF90] active:text-[#0D3222] active:scale-90 cursor-pointer'
              : 'text-white/20 cursor-not-allowed'
          }`}
        >
          <ChevronDown className="w-3.5 h-3.5 stroke-[2.5]" />
        </button>

        {/* Tombol Cepat ke Dasar Layar (Muncul saat masih di atas < 65%) */}
        {canScrollDown && scrollProgress < 65 && (
          <button
            type="button"
            onClick={() => scrollToEdge('bottom')}
            title={isIndonesian ? 'Ke Bawah Halaman' : 'Jump to Bottom'}
            aria-label={isIndonesian ? 'Langsung ke bawah halaman' : 'Jump to bottom of page'}
            className="w-6 h-4 flex items-center justify-center rounded-b-lg text-[#2EAF90] hover:bg-white/10 active:scale-90 transition-all border-t border-white/10 cursor-pointer"
          >
            <ChevronsDown className="w-3 h-3 stroke-[2.25]" />
          </button>
        )}
      </div>
    </div>
  );
};
