import React from 'react';
import { WifiOff } from 'lucide-react';
import { useOnlineStatus } from '../../hooks/useOnlineStatus';
import { useLanguage } from '../../contexts/LanguageContext';

export const OfflineIndicator: React.FC = () => {
  const isOnline = useOnlineStatus();
  const { isIndonesian } = useLanguage();

  if (isOnline) return null;

  return (
    <div
      role="status"
      aria-live="polite"
      className="fixed bottom-4 left-4 z-50 flex items-center gap-2 rounded-2xl bg-[#0D3222] border border-amber-400/60 px-3.5 py-2 text-xs font-semibold text-amber-200 shadow-xl"
    >
      <span className="h-2 w-2 rounded-full bg-amber-400 animate-pulse shrink-0" />
      <WifiOff className="w-3.5 h-3.5 text-amber-400 shrink-0" />
      <span>
        {isIndonesian
          ? 'Mode Luring (Offline) — Menampilkan antarmuka tersimpan.'
          : 'Offline Mode — Using cached application shell.'}
      </span>
    </div>
  );
};
