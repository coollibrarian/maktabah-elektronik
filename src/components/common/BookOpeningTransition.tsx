import React, { useState, useEffect, useRef } from 'react';
import { ShieldCheck, Sparkles, ArrowRight, Loader2 } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from './MaktabahLogo';
import {
  LOGIN_ANIMATION_WEBM_NOBG_URL,
  LOGIN_ANIMATION_MP4_CLEAN_URL,
  CachedLoginVideo,
  getCachedLoginVideo,
  preloadLoginTransitionVideo,
} from '../../lib/loginTransitionPreload';

export { LOGIN_ANIMATION_WEBM_NOBG_URL, LOGIN_ANIMATION_MP4_CLEAN_URL };

interface BookOpeningTransitionProps {
  role?: 'member' | 'librarian' | null;
  onComplete: () => void;
  durationMs?: number; // Default 10.000 ms (10 detik, sinkron dengan durasi video 10 detik)
}

export function BookOpeningTransition({
  role = 'member',
  onComplete,
  durationMs = 10000
}: BookOpeningTransitionProps) {
  const { isIndonesian } = useLanguage();
  const [progress, setProgress] = useState(0);
  const [isFadingOut, setIsFadingOut] = useState(false);
  const [videoReady, setVideoReady] = useState(false);
  const [useCanvasKeyer, setUseCanvasKeyer] = useState(false);
  const [preloadedVideo, setPreloadedVideo] = useState<CachedLoginVideo | null>(() => getCachedLoginVideo());
  const [streamFallback, setStreamFallback] = useState(false);

  const startTimeRef = useRef<number | null>(null);
  const animFrameRef = useRef<number | null>(null);
  const fallbackTimerRef = useRef<number | null>(null);
  const fadeTimerRef = useRef<number | null>(null);
  const hasFinishedRef = useRef(false);
  const videoRef = useRef<HTMLVideoElement | null>(null);
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const onCompleteRef = useRef(onComplete);
  onCompleteRef.current = onComplete;

  const triggerFinish = (fadeDelayMs: number) => {
    if (hasFinishedRef.current) return;
    hasFinishedRef.current = true;
    if (animFrameRef.current !== null) {
      cancelAnimationFrame(animFrameRef.current);
      animFrameRef.current = null;
    }
    if (fallbackTimerRef.current !== null) {
      window.clearInterval(fallbackTimerRef.current);
      fallbackTimerRef.current = null;
    }
    setProgress(100);
    setIsFadingOut(true);
    fadeTimerRef.current = window.setTimeout(() => {
      fadeTimerRef.current = null;
      onCompleteRef.current();
    }, fadeDelayMs);
  };

  useEffect(() => {
    const safeDurationMs = Math.max(1000, durationMs);
    startTimeRef.current = Date.now();
    hasFinishedRef.current = false;
    setProgress(0);
    setIsFadingOut(false);

    const updateProgress = () => {
      if (hasFinishedRef.current) return true;
      const startedAt = startTimeRef.current ?? Date.now();
      const elapsed = Math.max(0, Date.now() - startedAt);
      const currentProgress = Math.min(100, (elapsed / safeDurationMs) * 100);
      setProgress(currentProgress);

      if (currentProgress >= 100) {
        triggerFinish(450);
        return true;
      }
      return false;
    };

    const animate = () => {
      if (updateProgress()) return;
      animFrameRef.current = requestAnimationFrame(animate);
    };

    animFrameRef.current = requestAnimationFrame(animate);
    // Fallback interval agar progress bar tidak membeku jika browser men-throttle rAF
    fallbackTimerRef.current = window.setInterval(() => {
      if (updateProgress() && fallbackTimerRef.current !== null) {
        window.clearInterval(fallbackTimerRef.current);
        fallbackTimerRef.current = null;
      }
    }, 150);

    return () => {
      if (animFrameRef.current !== null) {
        cancelAnimationFrame(animFrameRef.current);
        animFrameRef.current = null;
      }
      if (fallbackTimerRef.current !== null) {
        window.clearInterval(fallbackTimerRef.current);
        fallbackTimerRef.current = null;
      }
      if (fadeTimerRef.current !== null) {
        window.clearTimeout(fadeTimerRef.current);
        fadeTimerRef.current = null;
      }
      startTimeRef.current = null;
    };
  }, [durationMs]);

  useEffect(() => {
    if (preloadedVideo || streamFallback) return;
    let active = true;
    let timedOut = false;
    const timeoutId = window.setTimeout(() => {
      if (active) {
        timedOut = true;
        setStreamFallback(true);
      }
    }, 1800);

    preloadLoginTransitionVideo().then((res) => {
      if (!active) return;
      window.clearTimeout(timeoutId);
      if (res && !timedOut) {
        setPreloadedVideo(res);
      } else if (!timedOut) {
        setStreamFallback(true);
      }
    });

    return () => {
      active = false;
      window.clearTimeout(timeoutId);
    };
  }, [preloadedVideo, streamFallback]);

  useEffect(() => {
    const video = videoRef.current;
    if (!video || (!preloadedVideo && !streamFallback)) return;

    video.muted = true;
    video.playsInline = true;
    video.playbackRate = 1.0;

    // Deteksi apakah browser memakai fallback MP4 (mis. Safari/iOS yang belum mendukung WebM VP9 alpha)
    const detectModeAndPlay = () => {
      const src = video.currentSrc || video.src || '';
      const isSafariUa =
        typeof navigator !== 'undefined' &&
        /^((?!chrome|chromium|android|crios|fxios).)*safari/i.test(navigator.userAgent);
      const needsCanvasKey =
        preloadedVideo?.format === 'mp4' || src.endsWith('.mp4') || isSafariUa;
      setUseCanvasKeyer(needsCanvasKey);
      setVideoReady(true);

      const p = video.play();
      if (p && typeof p.catch === 'function') {
        p.catch(() => {
          // Abaikan bila autoplay tertunda sebelum siap
        });
      }
    };

    if (video.readyState >= 2) {
      detectModeAndPlay();
    }
    video.addEventListener('loadeddata', detectModeAndPlay);
    video.addEventListener('canplay', detectModeAndPlay);
    const p = video.play();
    if (p && typeof p.catch === 'function') {
      p.catch(() => {});
    }

    return () => {
      video.removeEventListener('loadeddata', detectModeAndPlay);
      video.removeEventListener('canplay', detectModeAndPlay);
    };
  }, [preloadedVideo, streamFallback]);

  // Real-time black-background keyer khusus saat fallback MP4 (Safari/iOS) aktif
  useEffect(() => {
    if (!useCanvasKeyer) return;
    const video = videoRef.current;
    const canvas = canvasRef.current;
    if (!video || !canvas) return;

    const W = 640;
    const H = 360;
    canvas.width = W;
    canvas.height = H;
    const ctx = canvas.getContext('2d', { willReadFrequently: true });
    if (!ctx) return;

    let rafId = 0;
    let active = true;

    const renderKeyedFrame = () => {
      if (!active) return;
      if (video.readyState >= 2) {
        try {
          ctx.clearRect(0, 0, W, H);
          ctx.drawImage(video, 0, 0, W, H);
          const frame = ctx.getImageData(0, 0, W, H);
          const data = frame.data;
          const total = W * H;

          for (let i = 0; i < total; i++) {
            const idx = i * 4;
            const r = data[idx];
            const g = data[idx + 1];
            const b = data[idx + 2];
            const maxC = r > g ? (r > b ? r : b) : g > b ? g : b;
            if (maxC <= 22) {
              data[idx + 3] = 0;
            } else if (maxC < 48 || (r >= g && r - b >= 16 && maxC < 104)) {
              const isWarmGlow = r >= g && r - b >= 16 && maxC < 104;
              const a = isWarmGlow
                ? Math.max(0, Math.min(1, (maxC - 22) / 82))
                : Math.max(0, Math.min(1, (maxC - 22) / 26));
              const invA = 1 / Math.max(0.2, a);
              data[idx] = Math.min(255, Math.round(r * invA));
              data[idx + 1] = Math.min(255, Math.round(g * invA));
              data[idx + 2] = Math.min(255, Math.round(b * invA));
              data[idx + 3] = Math.round(a * 255);
            }
          }
          ctx.putImageData(frame, 0, 0);
        } catch {
          // Abaikan jika frame belum siap
        }
      }
      rafId = requestAnimationFrame(renderKeyedFrame);
    };

    rafId = requestAnimationFrame(renderKeyedFrame);
    return () => {
      active = false;
      cancelAnimationFrame(rafId);
    };
  }, [useCanvasKeyer]);

  const handleSkip = () => {
    triggerFinish(200);
  };

  // Teks tahapan loading adaptif peran (Pustakawan vs Pemustaka)
  const isLibrarian = role === 'librarian';

  const getStageMessage = () => {
    if (progress < 25) {
      if (isLibrarian) {
        return isIndonesian
          ? 'Memverifikasi kredensial otoritatif Pustakawan...'
          : 'Verifying authoritative Librarian credentials...';
      }
      return isIndonesian
        ? 'Memverifikasi keanggotaan resmi Pemustaka...'
        : 'Verifying official Member credentials...';
    } else if (progress < 50) {
      if (isLibrarian) {
        return isIndonesian
          ? 'Membuka lembaran naskah & sistem taksonomi DDC...'
          : 'Unfolding manuscripts & DDC taxonomy engine...';
      }
      return isIndonesian
        ? 'Membuka khazanah naskah klasik & literatur digital...'
        : 'Opening classical manuscripts & digital library codex...';
    } else if (progress < 75) {
      if (isLibrarian) {
        return isIndonesian
          ? 'Menyelaraskan basis data audit log & repositori naskah...'
          : 'Synchronizing audit logs & secure storage repository...';
      }
      return isIndonesian
        ? 'Menyiapkan meja baca pribadi, My Library & naskah pilihan...'
        : 'Preparing your study desk, My Library & personal collection...';
    } else if (progress < 95) {
      if (isLibrarian) {
        return isIndonesian
          ? 'Menyiapkan dashboard pustakawan & hak kelola katalog...'
          : 'Finalizing librarian dashboard & catalog management...';
      }
      return isIndonesian
        ? 'Menyelaraskan katalog terproteksi & kenyamanan membaca...'
        : 'Synchronizing protected catalog & reader interface...';
    } else {
      if (isLibrarian) {
        return isIndonesian
          ? 'Gerbang terbuka. Selamat bertugas di Maktabah Elektronik.'
          : 'Gate unlocked. Welcome to your librarian station.';
      }
      return isIndonesian
        ? 'Gerbang terbuka. Selamat menikmati bacaan ilmiah yang berkah.'
        : 'Gate unlocked. Enjoy your scholarly reading journey.';
    }
  };

  return (
    <div 
      className={`fixed inset-0 z-50 h-[100dvh] bg-gradient-to-br from-[#0D3222] via-[#166554] to-[#0D3222] text-white flex flex-col items-center justify-between gap-2 sm:gap-3 px-4 py-4 sm:px-8 sm:py-6 md:px-10 md:py-7 select-none transition-opacity duration-500 overflow-x-hidden overflow-y-auto ${
        isFadingOut ? 'opacity-0 pointer-events-none' : 'opacity-100'
      }`}
    >
      {/* Background Islamic Aura & Mint Motes (Tetap Sama Seperti Sebelumnya) */}
      <div className="fixed inset-0 pointer-events-none overflow-hidden">
        {/* Glow Radial Sentral */}
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[550px] h-[550px] rounded-full bg-[#2EAF90]/15 blur-3xl animate-pulse-glow" />

        {/* Bintang Geometris Rub el Hizb Berputar Lambat */}
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[600px] h-[600px] opacity-15">
          <svg viewBox="0 0 200 200" className="w-full h-full animate-spin-arabesque" fill="none" stroke="#2EAF90" strokeWidth="0.6">
            <rect x="45" y="45" width="110" height="110" rx="4" />
            <rect x="45" y="45" width="110" height="110" rx="4" transform="rotate(45 100 100)" />
            <circle cx="100" cy="100" r="40" stroke="#2EAF90" strokeWidth="0.5" strokeDasharray="3 3" />
            <circle cx="100" cy="100" r="75" stroke="#2EAF90" strokeWidth="0.4" />
            <circle cx="100" cy="100" r="92" stroke="#2EAF90" strokeWidth="0.3" strokeDasharray="2 4" />
          </svg>
        </div>

        {/* Partikel Mint Melayang */}
        <div className="absolute top-1/4 left-1/6 w-2 h-2 rounded-full bg-[#2EAF90] animate-pulse-glow" style={{ animationDelay: '0.4s' }} />
        <div className="absolute top-1/3 right-1/5 w-1.5 h-1.5 rounded-full bg-[#2EAF90]/80 animate-pulse-glow" style={{ animationDelay: '1.2s' }} />
        <div className="absolute bottom-1/3 left-1/4 w-2 h-2 rounded-full bg-[#2EAF90]/70 animate-pulse-glow" style={{ animationDelay: '2.1s' }} />
        <div className="absolute bottom-1/4 right-1/6 w-1 h-1 rounded-full bg-[#2EAF90] animate-pulse-glow" style={{ animationDelay: '3.0s' }} />
      </div>

      {/* Header Loading: Logo 3D Transparan & Tombol Lewati */}
      <div className="relative z-10 w-full max-w-2xl flex items-center justify-between shrink-0">
        <MaktabahLogo
          size="md"
          imageClassName="h-14 sm:h-20 w-auto"
          interactive={false}
        />

        <button
          type="button"
          onClick={handleSkip}
          className="text-xs font-semibold text-white/85 hover:text-white px-3 py-1.5 rounded-xl border border-[#2EAF90]/35 hover:border-[#2EAF90] bg-[#0D3222]/50 hover:bg-[#0D3222]/80 backdrop-blur-md transition-all flex items-center space-x-1 cursor-pointer"
        >
          <span>{isIndonesian ? 'Lewati & Masuk' : 'Skip & Enter'}</span>
          <ArrowRight className="w-3.5 h-3.5 text-[#2EAF90]" />
        </button>
      </div>

      {/* Bagian Tengah: Elemen Video Animasi 3D (Fleksibel mengikuti sisa tinggi layar agar bar loading tidak terpotong) */}
      <div className="relative z-20 flex-1 min-h-[160px] w-full max-w-3xl flex flex-col items-center justify-center px-2 overflow-hidden">
        {/* Ambient Glow Lembut di Belakang Objek 3D */}
        <div
          className="absolute w-56 sm:w-72 h-56 sm:h-72 rounded-full bg-[#2EAF90]/18 blur-3xl pointer-events-none transition-opacity duration-700"
          style={{ opacity: videoReady ? 0.9 : 0.35 }}
        />

        <div className="relative w-full h-full max-w-[360px] sm:max-w-[520px] md:max-w-[620px] lg:max-w-[680px] max-h-full flex items-center justify-center">
          {/* Indikator singkat bila buffer video belum selesai pada koneksi sangat lambat */}
          {!videoReady && (
            <div className="absolute inset-0 flex items-center justify-center pointer-events-none z-0">
              <div className="w-12 h-12 rounded-full border border-[#2EAF90]/35 bg-[#0D3222]/60 flex items-center justify-center">
                <Loader2 className="w-5 h-5 animate-spin text-[#2EAF90]" />
              </div>
            </div>
          )}

          {/* Elemen Video 3D Transparan (WebM VP9 yuva420p Native Alpha + MP4 Fallback) */}
          {(preloadedVideo || streamFallback) && (
            <video
              ref={videoRef}
              src={preloadedVideo ? preloadedVideo.blobUrl : undefined}
              autoPlay
              muted
              playsInline
              preload="auto"
              onPlaying={() => setVideoReady(true)}
              onError={() => setVideoReady(true)}
              className={`w-full h-full object-contain pointer-events-none select-none transition-opacity duration-150 ${
                useCanvasKeyer
                  ? 'opacity-0 absolute inset-0 m-auto'
                  : videoReady
                  ? 'opacity-100 relative z-10'
                  : 'opacity-0 relative z-10'
              }`}
              style={{
                filter: 'drop-shadow(0 12px 24px rgba(6, 28, 19, 0.32))',
              }}
            >
              {!preloadedVideo && (
                <>
                  <source src={LOGIN_ANIMATION_WEBM_NOBG_URL} type="video/webm" />
                  <source src={LOGIN_ANIMATION_MP4_CLEAN_URL} type="video/mp4" />
                </>
              )}
            </video>
          )}

          {/* Canvas Keyer Khusus Safari/iOS Fallback */}
          {useCanvasKeyer && (
            <canvas
              ref={canvasRef}
              className={`w-full h-full object-contain pointer-events-none select-none relative z-10 transition-opacity duration-150 ${
                videoReady ? 'opacity-100' : 'opacity-0'
              }`}
              style={{
                filter: 'drop-shadow(0 12px 24px rgba(6, 28, 19, 0.32))',
              }}
            />
          )}
        </div>
      </div>

      {/* Bagian Bawah: Progress Bar & Status Loading Real-Time (Selalu tampil penuh di layar) */}
      <div className="relative z-10 w-full max-w-md space-y-2 sm:space-y-2.5 text-center shrink-0 pb-1">
        {/* Role Badge Indicator */}
        <div className="inline-flex items-center space-x-2 px-3 py-1 rounded-full bg-[#166554]/70 border border-[#2EAF90]/40 text-xs text-[#2EAF90] backdrop-blur-md shadow-xs">
          {isLibrarian ? (
            <>
              <ShieldCheck className="w-3.5 h-3.5 text-[#2EAF90]" />
              <span className="font-semibold">{isIndonesian ? 'Akun Pustakawan (Librarian)' : 'Librarian Station'}</span>
            </>
          ) : (
            <>
              <Sparkles className="w-3.5 h-3.5 text-[#2EAF90]" />
              <span className="font-semibold">{isIndonesian ? 'Akun Pemustaka (Member)' : 'Member Study Space'}</span>
            </>
          )}
        </div>

        {/* Teks Deskripsi Tahapan Loading */}
        <p className="text-xs sm:text-sm font-medium text-white/95 min-h-[20px] transition-all duration-300">
          {getStageMessage()}
        </p>

        {/* Progress Bar Track */}
        <div
          role="progressbar"
          aria-valuenow={Math.round(progress)}
          aria-valuemin={0}
          aria-valuemax={100}
          className="w-full bg-[#071D14]/80 rounded-full h-3 p-[2px] border border-[#2EAF90]/45 overflow-hidden backdrop-blur-sm shadow-inner"
        >
          <div
            className="h-full bg-gradient-to-r from-[#1D8A70] via-[#2EAF90] to-[#F4E3B2] rounded-full shadow-[0_0_10px_rgba(46,175,144,0.45)] relative overflow-hidden"
            style={{ width: `${Math.min(100, Math.max(2, progress))}%` }}
          >
            {/* Shimmer menyapu halus di atas progress bar */}
            <div className="absolute inset-0 w-full h-full bg-gradient-to-r from-transparent via-white/35 to-transparent animate-shimmer pointer-events-none" />
          </div>
        </div>

        {/* Persentase Numerik & Estimasi Waktu */}
        <div className="flex items-center justify-between text-[11px] text-white/80 font-mono tabular-nums px-1">
          <span>{Math.round(progress)}%</span>
          <span>{Math.max(0, Math.ceil((Math.max(1000, durationMs) * (1 - progress / 100)) / 1000))}s</span>
        </div>
      </div>
    </div>
  );
}
