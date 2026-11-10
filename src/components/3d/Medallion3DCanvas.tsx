import React, { useState } from 'react';
import { Flame, Compass, BookOpen } from 'lucide-react';

interface Medallion3DCanvasProps {
  unlocked?: boolean;
  color?: string;
  size?: 'sm' | 'md' | 'lg' | number;
  iconSymbol?: string | React.ReactNode;
  title?: string;
  badgeId?: string;
  useGraphicArt?: boolean;
}

export function Medallion3DCanvas({
  unlocked = true,
  color = 'amber',
  size = 'md',
  iconSymbol = '🔥',
  title = 'Penjaga Obor',
  badgeId,
  useGraphicArt = true
}: Medallion3DCanvasProps) {
  const [isHovered, setIsHovered] = useState(false);

  // Tentukan apakah ada gambar grafis khusus untuk badge ini (1: Penjaga Obor, 2: Penjelajah DDC, 3: Penuntas Naskah)
  const graphicUrl = React.useMemo(() => {
    if (!useGraphicArt) return null;
    if (badgeId === 'penjaga_obor' || badgeId === 'torch_keeper' || (title && title.includes('Obor'))) {
      return '/assets/aistudio/penjaga_obor_nobg.png';
    }
    if (badgeId === 'penjelajah_ddc' || badgeId === 'ddc_explorer' || (title && title.includes('DDC'))) {
      return '/assets/aistudio/penjelajah_ddc_nobg.png';
    }
    if (badgeId === 'penuntas_naskah' || badgeId === 'manuscript_finisher' || (title && title.includes('Naskah'))) {
      return '/assets/aistudio/penuntas_naskah_nobg.png';
    }
    return null;
  }, [badgeId, title, useGraphicArt]);

  // Tema fallback jika tidak menggunakan gambar artwork
  const theme = React.useMemo(() => {
    if (badgeId === 'penjaga_obor' || badgeId === 'torch_keeper' || (title && title.includes('Obor'))) {
      return {
        bgGradient: 'from-[#2E1800] via-[#593400] to-[#1F0F00]',
        ringBorder: 'from-[#FFE599] via-[#D9B76A] to-[#8C6218]',
        glowColor: 'rgba(245, 158, 11, 0.5)',
        icon: <Flame className="w-6 h-6 text-amber-300 fill-amber-400 animate-pulse drop-shadow-[0_0_8px_rgba(245,158,11,0.8)]" />,
        defaultTitle: 'Penjaga Obor'
      };
    }
    if (badgeId === 'penjelajah_ddc' || badgeId === 'ddc_explorer' || (title && title.includes('DDC'))) {
      return {
        bgGradient: 'from-[#052217] via-[#0E422D] to-[#03170F]',
        ringBorder: 'from-[#A7F3D0] via-[#10B981] to-[#047857]',
        glowColor: 'rgba(16, 185, 129, 0.5)',
        icon: <Compass className="w-6 h-6 text-emerald-300 fill-emerald-950 drop-shadow-[0_0_8px_rgba(16,185,129,0.8)]" />,
        defaultTitle: 'Penjelajah DDC'
      };
    }
    if (badgeId === 'penuntas_naskah' || badgeId === 'manuscript_finisher' || (title && title.includes('Naskah'))) {
      return {
        bgGradient: 'from-[#174B35] via-[#246B4E] to-[#0A2217]',
        ringBorder: 'from-[#FFE599] via-[#D9B76A] to-[#9E7A2B]',
        glowColor: 'rgba(217, 183, 106, 0.5)',
        icon: <BookOpen className="w-6 h-6 text-amber-200 fill-amber-400/40 drop-shadow-[0_0_8px_rgba(217,183,106,0.8)]" />,
        defaultTitle: 'Penuntas Naskah'
      };
    }
    return {
      bgGradient: 'from-[#174B35] via-[#246B4E] to-[#0A2217]',
      ringBorder: 'from-[#FFE599] via-[#D9B76A] to-[#8C6218]',
      glowColor: 'rgba(217, 183, 106, 0.5)',
      icon: typeof iconSymbol === 'string' ? <span className="text-xl">{iconSymbol}</span> : iconSymbol,
      defaultTitle: title
    };
  }, [badgeId, title, iconSymbol]);

  const numSize = typeof size === 'number' ? size : size === 'sm' ? 56 : size === 'lg' ? 120 : 84;
  const displayTitle = title || theme.defaultTitle;

  return (
    <div
      className="relative flex flex-col items-center justify-center select-none cursor-pointer group"
      style={{ width: numSize, height: graphicUrl ? numSize * 1.1 : numSize + (size === 'sm' ? 12 : 20) }}
      onMouseEnter={() => setIsHovered(true)}
      onMouseLeave={() => setIsHovered(false)}
    >
      {/* 3D CONTAINER */}
      <div
        className="relative flex flex-col items-center justify-center transition-all duration-300 ease-out w-full h-full"
        style={{
          perspective: '800px',
          transformStyle: 'preserve-3d',
          transform: isHovered
            ? 'rotateY(10deg) rotateX(-6deg) scale(1.08) translateZ(8px)'
            : 'rotateY(0deg) rotateX(0deg) scale(1)',
        }}
      >
        {/* GLOW EFFECT */}
        <div
          className="absolute inset-0 rounded-full blur-md transition-opacity duration-300 pointer-events-none"
          style={{
            background: unlocked ? (theme.glowColor || 'rgba(245, 158, 11, 0.5)') : 'rgba(0,0,0,0)',
            opacity: isHovered ? 0.9 : 0.4,
          }}
        />

        {graphicUrl ? (
          /* DISPLAY GRAFIS ARTWORK HIGH-FIDELITY (GAMBAR 1 & 2) */
          <div className="relative w-full h-full flex items-center justify-center">
            <img
              src={graphicUrl}
              alt={displayTitle}
              className={`w-full h-full object-contain transition-all duration-300 drop-shadow-xl ${
                unlocked ? '' : 'grayscale opacity-50 contrast-75'
              }`}
              style={{
                filter: isHovered && unlocked
                  ? 'drop-shadow(0 12px 25px rgba(217, 183, 106, 0.6))'
                  : 'drop-shadow(0 6px 14px rgba(0,0,0,0.5))'
              }}
            />
          </div>
        ) : (
          /* FALLBACK CLEAN CSS METALLIC MEDALLION */
          <div className="relative flex flex-col items-center justify-center">
            <div
              className={`relative rounded-full p-1 bg-gradient-to-b ${theme.ringBorder} shadow-xl flex items-center justify-center transition-all ${
                unlocked ? '' : 'grayscale opacity-50'
              }`}
              style={{
                width: numSize * 0.85,
                height: numSize * 0.85,
                boxShadow: unlocked
                  ? '0 8px 20px -3px rgba(0,0,0,0.5), inset 0 2px 4px rgba(255,255,255,0.7)'
                  : '0 4px 10px rgba(0,0,0,0.3)'
              }}
            >
              <div className={`w-full h-full rounded-full bg-gradient-to-br ${theme.bgGradient} flex items-center justify-center relative overflow-hidden border border-amber-300/30 shadow-inner p-2`}>
                <div className="absolute inset-0 bg-[radial-gradient(circle_at_center,rgba(255,255,255,0.2)_0%,transparent_70%)] pointer-events-none" />
                <div className="relative z-10 flex items-center justify-center transform group-hover:scale-110 transition-transform duration-300">
                  {theme.icon}
                </div>
              </div>
            </div>

            {displayTitle && size !== 'sm' && (
              <div
                className={`mt-1.5 px-2.5 py-0.5 rounded-full bg-[#174B35] text-[#D9B76A] border border-[#D9B76A]/40 font-serif font-bold text-[10px] text-center shadow-md whitespace-nowrap max-w-[110px] truncate ${
                  unlocked ? '' : 'grayscale opacity-70'
                }`}
              >
                {displayTitle}
              </div>
            )}
          </div>
        )}
      </div>
    </div>
  );
}
