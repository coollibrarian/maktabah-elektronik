import React, { useEffect, useState, useCallback, useRef } from 'react';
import { ChevronUp, ChevronDown, ChevronsUp, ChevronsDown } from 'lucide-react';

interface MobileScreenScrollButtonsProps {
  /** Ref ke elemen kontainer scroll utama (<main>) */
  scrollContainerRef: React.RefObject<HTMLElement | null>;
  /** Key aktif (mis. activeMenu / activeView) untuk mereset posisi & memperbarui metrik scroll */
  activeViewKey?: string;
  /** Varian warna sesuai area: 'librarian' (hijau-emas gelap) atau 'member' (hijau zamrud-emas) */
  variant?: 'librarian' | 'member';
}

export const MobileScreenScrollButtons: React.FC<MobileScreenScrollButtonsProps> = ({
  scrollContainerRef,
  activeViewKey,
  variant = 'librarian',
}) => {
  const [canScrollUp, setCanScrollUp] = useState(false);
  const [canScrollDown, setCanScrollDown] = useState(false);
  const [isScrollable, setIsScrollable] = useState(false);
  const [scrollProgress, setScrollProgress] = useState(0);
  const [isInteracting, setIsInteracting] = useState(false);
  const holdIntervalRef = useRef<number | null>(null);
  const idleTimeoutRef = useRef<number | null>(null);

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
    const el = scrollContainerRef.current;
    if (!el) return;

    const { scrollTop, scrollHeight, clientHeight } = el;
    const maxScroll = Math.max(0, scrollHeight - clientHeight);
    const scrollable = maxScroll > 24;

    setIsScrollable(scrollable);
    setCanScrollUp(scrollTop > 12);
    setCanScrollDown(scrollTop < maxScroll - 12);
    setScrollProgress(
      maxScroll > 0 ? Math.min(100, Math.max(0, Math.round((scrollTop / maxScroll) * 100))) : 0
    );
  }, [scrollContainerRef]);

  // Reset scroll ke atas saat berpindah menu utama & pantau perubahan ukuran konten
  useEffect(() => {
    const el = scrollContainerRef.current;
    if (!el) return;

    el.scrollTo({ top: 0, behavior: 'auto' });
    updateScrollMetrics();

    const timer1 = window.setTimeout(updateScrollMetrics, 120);
    const timer2 = window.setTimeout(updateScrollMetrics, 450);

    return () => {
      window.clearTimeout(timer1);
      window.clearTimeout(timer2);
    };
  }, [activeViewKey, scrollContainerRef, updateScrollMetrics]);

  useEffect(() => {
    const el = scrollContainerRef.current;
    if (!el) return;

    updateScrollMetrics();

    const handleScroll = () => {
      updateScrollMetrics();
      pulseActiveState();
    };

    el.addEventListener('scroll', handleScroll, { passive: true });
    window.addEventListener('resize', updateScrollMetrics, { passive: true });

    let resizeObserver: ResizeObserver | null = null;
    if (typeof ResizeObserver !== 'undefined') {
      resizeObserver = new ResizeObserver(() => {
        updateScrollMetrics();
      });
      resizeObserver.observe(el);
      if (el.firstElementChild) {
        resizeObserver.observe(el.firstElementChild);
      }
    }

    let mutationObserver: MutationObserver | null = null;
    if (typeof MutationObserver !== 'undefined') {
      mutationObserver = new MutationObserver(() => {
        updateScrollMetrics();
      });
      mutationObserver.observe(el, { childList: true, subtree: true });
    }

    return () => {
      el.removeEventListener('scroll', handleScroll);
      window.removeEventListener('resize', updateScrollMetrics);
      if (resizeObserver) resizeObserver.disconnect();
      if (mutationObserver) mutationObserver.disconnect();
    };
  }, [scrollContainerRef, updateScrollMetrics, pulseActiveState]);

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
      const el = scrollContainerRef.current;
      if (!el) return;
      pulseActiveState();
      const step = Math.max(220, Math.round(el.clientHeight * 0.65));
      el.scrollBy({
        top: direction === 'up' ? -step : step,
        behavior: smooth ? 'smooth' : 'auto',
      });
    },
    [scrollContainerRef, pulseActiveState]
  );

  const scrollToEdge = useCallback(
    (edge: 'top' | 'bottom') => {
      const el = scrollContainerRef.current;
      if (!el) return;
      pulseActiveState();
      el.scrollTo({
        top: edge === 'top' ? 0 : el.scrollHeight,
        behavior: 'smooth',
      });
    },
    [scrollContainerRef, pulseActiveState]
  );

  const startHoldScroll = useCallback(
    (direction: 'up' | 'down') => {
      pulseActiveState();
      stopHoldScroll();
      holdIntervalRef.current = window.setInterval(() => {
        const el = scrollContainerRef.current;
        if (!el) return;
        el.scrollBy({
          top: direction === 'up' ? -90 : 90,
          behavior: 'auto',
        });
      }, 60);
    },
    [scrollContainerRef, stopHoldScroll, pulseActiveState]
  );

  if (!isScrollable) {
    return null;
  }

  const isLibrarian = variant === 'librarian';

  return (
    <div
      className="lg:hidden fixed right-1.5 bottom-3 z-40 flex flex-col items-center select-none pointer-events-none"
      aria-label="Kontrol Scroll Layar Mobile"
    >
      <div
        className={`pointer-events-auto flex flex-col items-center rounded-xl p-0.5 shadow-[0_4px_14px_rgba(0,0,0,0.32)] backdrop-blur-md border transition-all duration-200 ${
          isInteracting ? 'opacity-100 scale-100' : 'opacity-70 hover:opacity-100'
        } ${
          isLibrarian
            ? 'bg-[#1D1A15]/85 border-[#D9B76A]/40 text-[#F5E6C8]'
            : 'bg-[#123B2A]/85 border-[#D9B76A]/40 text-[#F5F0E6]'
        }`}
      >
        {/* Tombol Cepat ke Puncak Layar (Muncul saat sudah scroll > 35%) */}
        {canScrollUp && scrollProgress > 35 && (
          <button
            type="button"
            onClick={() => scrollToEdge('top')}
            title="Ke Puncak Halaman"
            aria-label="Kembali ke puncak halaman"
            className="w-6 h-4 flex items-center justify-center rounded-t-lg text-[#D9B76A] hover:bg-white/10 active:scale-90 transition-all border-b border-white/10 cursor-pointer"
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
          title="Scroll ke Atas"
          aria-label="Scroll layar ke atas"
          className={`w-6 h-6 flex items-center justify-center rounded-lg transition-all ${
            canScrollUp
              ? 'text-[#F5E6C8] hover:bg-[#D9B76A]/20 active:bg-[#D9B76A] active:text-[#1D1A15] active:scale-90 cursor-pointer'
              : 'text-white/20 cursor-not-allowed'
          }`}
        >
          <ChevronUp className="w-3.5 h-3.5 stroke-[2.5]" />
        </button>

        {/* Indikator Posisi Scroll Mikro (%) */}
        <div
          className="px-0.5 py-[1px] text-[7.5px] leading-none font-mono font-bold tracking-tighter text-[#D9B76A]/90 border-y border-white/10 w-full text-center"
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
          title="Scroll ke Bawah"
          aria-label="Scroll layar ke bawah"
          className={`w-6 h-6 flex items-center justify-center rounded-lg transition-all ${
            canScrollDown
              ? 'text-[#F5E6C8] hover:bg-[#D9B76A]/20 active:bg-[#D9B76A] active:text-[#1D1A15] active:scale-90 cursor-pointer'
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
            title="Ke Bawah Halaman"
            aria-label="Langsung ke bawah halaman"
            className="w-6 h-4 flex items-center justify-center rounded-b-lg text-[#D9B76A] hover:bg-white/10 active:scale-90 transition-all border-t border-white/10 cursor-pointer"
          >
            <ChevronsDown className="w-3 h-3 stroke-[2.25]" />
          </button>
        )}
      </div>
    </div>
  );
};
