import React, { useEffect, useRef, useState } from 'react';

export const STREAK_FLAME_WEBM_NOBG_URL = '/assets/aistudio/streak_flame_4s_nobg.webm';
export const STREAK_FLAME_VIDEO_URL = '/assets/aistudio/streak_flame_4s.mp4';
export const STREAK_FLAME_ASSET_URL = '/assets/aistudio/streak_flame_nobg.png';
export const STREAK_BRAZIER_EXTINGUISHED_URL = '/assets/aistudio/streak_brazier_extinguished_nobg.png';

export interface Flame3DCanvasProps {
  /** Apakah streak harian hari ini sudah menyala (>= 5 menit baca) */
  isActive?: boolean;
  /** Status visual detail: 'inactive' (api mati/padam), 'in_progress' (api masih padam, bara memanas), 'active' (api menyala 4 detik) */
  intensity?: 'inactive' | 'in_progress' | 'active';
  size?: number;
  className?: string;
}

interface SmokeWisp {
  id: number;
  left: string;
  sizePx: number;
  durationSec: number;
  delaySec: number;
  driftPx: number;
}

const SMOKE_WISPS: SmokeWisp[] = [
  { id: 1, left: '44%', sizePx: 18, durationSec: 3.1, delaySec: 0.0, driftPx: -12 },
  { id: 2, left: '52%', sizePx: 22, durationSec: 3.6, delaySec: 0.8, driftPx: 14 },
  { id: 3, left: '48%', sizePx: 16, durationSec: 2.9, delaySec: 1.6, driftPx: -8 },
  { id: 4, left: '39%', sizePx: 20, durationSec: 3.4, delaySec: 2.2, driftPx: 11 },
  { id: 5, left: '56%', sizePx: 17, durationSec: 3.2, delaySec: 1.2, driftPx: -10 },
];

/**
 * Komponen Api Streak 3D Resmi Maktabah Elektronik
 * - Ketika streak harian SUDAH menyala ('active'): Memutar video 4 detik yang telah dihapus
 *   latar belakangnya (/assets/aistudio/streak_flame_4s_nobg.webm & streak_flame_4s.mp4).
 * - Ketika streak harian BELUM menyala ('inactive' atau 'in_progress'): Api PADAM / MATI,
 *   menampilkan cawan perunggu 3D dengan kayu arang padam (/assets/aistudio/streak_brazier_extinguished_nobg.png)
 *   beserta efek kepulan asap tipis dari bara yang padam.
 */
export function Flame3DCanvas({
  isActive = true,
  intensity,
  size = 136,
  className = '',
}: Flame3DCanvasProps) {
  const videoRef = useRef<HTMLVideoElement | null>(null);
  const canvasRef = useRef<HTMLCanvasElement | null>(null);
  const [canvasReady, setCanvasReady] = useState(false);

  const resolvedState: 'inactive' | 'in_progress' | 'active' =
    intensity || (isActive ? 'active' : 'inactive');

  // Api HANYA menyala apabila streak harian telah tercapai ('active')
  const isIgnited = resolvedState === 'active';
  const isWarming = resolvedState === 'in_progress';

  useEffect(() => {
    if (!isIgnited) {
      setCanvasReady(false);
      return;
    }

    const video = videoRef.current;
    const canvas = canvasRef.current;
    if (!video || !canvas) return;

    video.muted = true;
    video.playsInline = true;
    video.loop = true;
    video.playbackRate = 1.0;

    const playPromise = video.play();
    if (playPromise && typeof playPromise.catch === 'function') {
      playPromise.catch(() => {
        // Fallback ditangani oleh poster transparan
      });
    }

    const internalSize = 260;
    canvas.width = internalSize;
    canvas.height = internalSize;

    const ctx = canvas.getContext('2d', { willReadFrequently: true });
    if (!ctx) return;

    let animId = 0;
    let isMounted = true;

    const renderFrame = () => {
      if (!isMounted) return;

      if (video.readyState >= 2 && !video.paused && !video.ended) {
        try {
          ctx.clearRect(0, 0, internalSize, internalSize);
          ctx.drawImage(video, 0, 0, internalSize, internalSize);

          const frame = ctx.getImageData(0, 0, internalSize, internalSize);
          const data = frame.data;
          const total = internalSize * internalSize;

          // Video streak_flame_4s.mp4 sudah dibersihkan latar belakangnya secara offline menjadi hitam murni (0,0,0)
          // dan streak_flame_4s_nobg.webm sudah memiliki alpha channel bawaan (yuva420p).
          // Keyer ini memastikan di seluruh browser (termasuk Safari/MP4 fallback) piksel latar (0,0,0) 100% transparan.
          for (let p = 0; p < total; p++) {
            const idx = p * 4;
            if (data[idx + 3] < 250) {
              // WebM yuva420p native alpha sudah aktif
              continue;
            }
            const r = data[idx];
            const g = data[idx + 1];
            const b = data[idx + 2];
            const maxC = r > g ? (r > b ? r : b) : g > b ? g : b;

            const y = (p / internalSize) | 0;
            // Di luar cawan perunggu (y < 164), piksel gelap (< 24) adalah latar belakang hitam hasil pre-clean
            if (maxC <= 10) {
              data[idx + 3] = 0;
            } else if (y < 164 && maxC < 42) {
              data[idx + 3] = Math.round(((maxC - 10) / 32) * 255);
            }
          }

          ctx.putImageData(frame, 0, 0);
          if (!canvasReady) {
            setCanvasReady(true);
          }
        } catch {
          // Abaikan jika frame belum siap
        }
      }

      animId = requestAnimationFrame(renderFrame);
    };

    animId = requestAnimationFrame(renderFrame);

    return () => {
      isMounted = false;
      cancelAnimationFrame(animId);
    };
  }, [isIgnited, canvasReady]);

  return (
    <div
      className={`relative flex items-center justify-center shrink-0 select-none ${className}`}
      style={{ width: size, height: size }}
      data-testid="streak-flame-3d"
      data-flame-state={resolvedState}
    >
      <style>{`
        @keyframes maktabahSmokeRise {
          0% {
            transform: translate3d(0px, 6px, 0) scale(0.45);
            opacity: 0;
          }
          25% {
            opacity: 0.42;
          }
          70% {
            opacity: 0.22;
            transform: translate3d(calc(var(--smoke-drift, 10px) * 0.7), -34px, 0) scale(1.25);
          }
          100% {
            transform: translate3d(var(--smoke-drift, 10px), -58px, 0) scale(1.65);
            opacity: 0;
          }
        }

        @keyframes maktabahSmolderGlow {
          0%, 100% {
            opacity: 0.25;
            transform: scale(0.92);
          }
          50% {
            opacity: 0.65;
            transform: scale(1.06);
          }
        }
      `}</style>

      {isIgnited ? (
        /* ================================================================= */
        /* KONDISI 1: STREAK HARIAN MENYALA ('active') — VIDEO API 4 DETIK   */
        /* ================================================================= */
        <>
          {/* Ambient Firelight Glow di Belakang Api */}
          <div
            className="absolute rounded-full pointer-events-none animate-pulse"
            style={{
              width: size * 0.84,
              height: size * 0.84,
              background:
                'radial-gradient(circle, rgba(255,175,35,0.42) 0%, rgba(255,85,0,0.18) 50%, transparent 74%)',
              filter: 'blur(8px)',
            }}
          />

          {/* Poster Transparan Sementara Sebelum Frame Pertama Video Siap */}
          {!canvasReady && (
            <img
              src={STREAK_FLAME_ASSET_URL}
              alt="Api Streak Menyala"
              draggable={false}
              decoding="async"
              className="w-full h-full object-contain pointer-events-none select-none relative z-10 drop-shadow-[0_0_12px_rgba(255,135,0,0.5)]"
            />
          )}

          {/* Video 4 Detik Tanpa Background (WebM Alpha + MP4 Pre-Cleaned) */}
          <video
            ref={videoRef}
            poster={STREAK_FLAME_ASSET_URL}
            autoPlay
            loop
            muted
            playsInline
            preload="auto"
            onTimeUpdate={(e) => {
              const v = e.currentTarget;
              if (v.currentTime >= 4.0) {
                v.currentTime = 0;
              }
            }}
            className="opacity-0 absolute inset-0 w-full h-full pointer-events-none"
          >
            <source src={STREAK_FLAME_WEBM_NOBG_URL} type="video/webm" />
            <source src={STREAK_FLAME_VIDEO_URL} type="video/mp4" />
          </video>

          {/* Canvas Real-Time Video 4 Detik Tanpa Latar Belakang */}
          <canvas
            ref={canvasRef}
            className={`w-full h-full object-contain pointer-events-none select-none relative z-10 transition-opacity duration-200 ${
              canvasReady ? 'opacity-100' : 'opacity-0'
            }`}
            style={{
              filter: 'drop-shadow(0 0 12px rgba(255, 135, 0, 0.52)) brightness(1.04)',
            }}
          />
        </>
      ) : (
        /* ================================================================= */
        /* KONDISI 2: STREAK HARIAN BELUM TERLAKSANA — EFEK API MATI / PADAM */
        /* ================================================================= */
        <>
          {/* Jika sedang membaca (< 5 menit / in_progress), tampilkan pendar bara hangat tipis di dalam cawan */}
          {isWarming && (
            <div
              className="absolute rounded-full pointer-events-none z-20"
              style={{
                width: size * 0.42,
                height: size * 0.16,
                bottom: '28%',
                background:
                  'radial-gradient(ellipse at center, rgba(255,95,0,0.55) 0%, rgba(255,60,0,0.18) 60%, transparent 100%)',
                filter: 'blur(4px)',
                animation: 'maktabahSmolderGlow 2.2s ease-in-out infinite',
              }}
            />
          )}

          {/* Kepulan Asap Tipis dari Arang/Kayu yang Padam */}
          <div className="absolute inset-0 pointer-events-none z-20 overflow-visible">
            {SMOKE_WISPS.map((wisp) => (
              <span
                key={wisp.id}
                className="absolute rounded-full"
                style={
                  {
                    left: wisp.left,
                    bottom: '34%',
                    width: `${wisp.sizePx}px`,
                    height: `${wisp.sizePx}px`,
                    background: isWarming
                      ? 'radial-gradient(circle, rgba(215,190,170,0.42) 0%, rgba(160,145,135,0.18) 55%, transparent 75%)'
                      : 'radial-gradient(circle, rgba(175,180,185,0.34) 0%, rgba(130,135,140,0.14) 55%, transparent 75%)',
                    filter: 'blur(3px)',
                    '--smoke-drift': `${wisp.driftPx}px`,
                    animation: `maktabahSmokeRise ${wisp.durationSec}s ease-out ${wisp.delaySec}s infinite`,
                  } as React.CSSProperties
                }
              />
            ))}
          </div>

          {/* Cawan Perunggu 3D dengan Kayu & Arang Padam (Tanpa Lidah Api) */}
          <img
            src={STREAK_BRAZIER_EXTINGUISHED_URL}
            alt="Api Streak Padam"
            draggable={false}
            decoding="async"
            className="w-full h-full object-contain pointer-events-none select-none relative z-10 transition-all duration-300"
            style={{
              filter: isWarming
                ? 'brightness(0.95) contrast(1.04) drop-shadow(0 6px 14px rgba(0,0,0,0.45))'
                : 'grayscale(0.35) brightness(0.82) contrast(1.05) drop-shadow(0 6px 14px rgba(0,0,0,0.5))',
            }}
          />
        </>
      )}
    </div>
  );
}

/**
 * Ikon Api Streak Mini dengan Aset Resmi (Menyala vs Padam)
 * Digunakan pada Kalender Api Mingguan, Tab Mobile, dan Modal Detail Hari.
 */
export function StreakFlameMiniIcon({
  state = 'active',
  size = 22,
  className = '',
}: {
  state?: 'inactive' | 'in_progress' | 'active';
  size?: number;
  className?: string;
}) {
  const isIgnited = state === 'active';
  const isWarming = state === 'in_progress';

  return (
    <span
      className={`relative inline-flex items-center justify-center shrink-0 select-none ${className}`}
      style={{ width: size, height: size }}
    >
      {isIgnited && (
        <span
          className="absolute inset-0 rounded-full pointer-events-none animate-pulse"
          style={{
            background: 'radial-gradient(circle, rgba(255,165,0,0.45) 0%, transparent 72%)',
          }}
        />
      )}
      <img
        src={isIgnited ? STREAK_FLAME_ASSET_URL : STREAK_BRAZIER_EXTINGUISHED_URL}
        alt={isIgnited ? 'Streak Menyala' : 'Streak Padam'}
        draggable={false}
        decoding="async"
        className="w-full h-full object-contain select-none"
        style={{
          filter: isIgnited
            ? 'drop-shadow(0 0 5px rgba(255, 145, 0, 0.75)) brightness(1.08)'
            : isWarming
            ? 'brightness(0.92) drop-shadow(0 0 3px rgba(255, 110, 0, 0.35))'
            : 'grayscale(0.5) brightness(0.75) opacity(0.75)',
        }}
      />
    </span>
  );
}
