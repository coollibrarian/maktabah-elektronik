import React from 'react';
import { BookmarkCheck, FileText, Clock, TrendingUp } from 'lucide-react';

interface Stats3DCardProps {
  title: string;
  value: string | number;
  iconType: 'completed' | 'pages' | 'hours';
  colorGradient: string;
  accentBorder: string;
  sublabel?: string;
}

export function Stats3DCard({
  title,
  value,
  iconType,
  colorGradient,
  accentBorder,
  sublabel
}: Stats3DCardProps) {
  return (
    <div
      className={`group relative p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-[#FAF7F0] border ${accentBorder} shadow-xs hover:shadow-xl transition-all duration-300 hover:-translate-y-0.5 select-none flex items-center justify-between space-x-1.5 sm:space-x-3 overflow-hidden`}
      style={{
        perspective: '800px'
      }}
    >
      {/* Background Ambient Glow */}
      <div className={`absolute -right-4 -bottom-4 w-16 sm:w-20 h-16 sm:h-20 bg-gradient-to-br ${colorGradient} opacity-15 rounded-full blur-xl group-hover:opacity-30 transition-opacity`} />

      {/* Info Left */}
      <div className="min-w-0 flex-1 space-y-0.5">
        <span className="text-[9px] sm:text-[10px] lg:text-[11px] text-[#2E5244] font-bold uppercase tracking-wider block font-sans truncate">
          {title}
        </span>
        <span className="text-base sm:text-xl lg:text-2xl font-extrabold font-serif text-[#166554] block tracking-tight truncate">
          {value}
        </span>
        {sublabel && (
          <span className="text-[8px] sm:text-[9px] font-mono text-stone-500 hidden sm:block truncate">
            {sublabel}
          </span>
        )}
      </div>

      {/* 3D Skeuomorphic Icon Object Right */}
      <div
        className={`w-8 h-8 sm:w-10 sm:h-10 lg:w-12 lg:h-12 rounded-xl sm:rounded-2xl bg-gradient-to-br ${colorGradient} text-white flex items-center justify-center shrink-0 shadow-md sm:shadow-lg border border-white/40 transition-transform duration-500`}
        style={{
          transformStyle: 'preserve-3d',
          transform: 'rotateY(-15deg) rotateX(10deg) translateZ(6px)',
          boxShadow: '0 8px 16px -4px rgba(13, 50, 34,0.35)'
        }}
      >
        {iconType === 'completed' && <BookmarkCheck className="w-4 h-4 sm:w-5 sm:h-5 lg:w-6 lg:h-6 text-white drop-shadow-md" />}
        {iconType === 'pages' && <FileText className="w-4 h-4 sm:w-5 sm:h-5 lg:w-6 lg:h-6 text-white drop-shadow-md" />}
        {iconType === 'hours' && <Clock className="w-4 h-4 sm:w-5 sm:h-5 lg:w-6 lg:h-6 text-white drop-shadow-md" />}
      </div>
    </div>
  );
}
