import React, { useState, useEffect, useCallback } from 'react';
import { WifiOff, CloudUpload, Loader2 } from 'lucide-react';
import { useOnlineStatus } from '../../hooks/useOnlineStatus';
import { useLanguage } from '../../contexts/LanguageContext';
import { useAuth } from '../../contexts/AuthContext';
import { VAULT_UPDATED_EVENT, localFileVault } from '../../lib/platform/localFileVault';
import { OFFLINE_SYNC_UPDATED_EVENT, offlineSyncService } from '../../services/offlineSyncService';

export const OfflineIndicator: React.FC = () => {
  const isOnline = useOnlineStatus();
  const { isIndonesian } = useLanguage();
  const { user } = useAuth();
  const userId = user?.id || '';

  const [savedBookCount, setSavedBookCount] = useState<number>(() =>
    userId ? localFileVault.listVaultEntries(userId).length : 0
  );
  const [pendingSyncCount, setPendingSyncCount] = useState<number>(() =>
    userId ? offlineSyncService.getPendingSyncCount(userId) : 0
  );
  const [isSyncing, setIsSyncing] = useState(false);

  const refreshCounts = useCallback(() => {
    if (!userId) {
      setSavedBookCount(0);
      setPendingSyncCount(0);
      return;
    }
    setSavedBookCount(localFileVault.listVaultEntries(userId).length);
    setPendingSyncCount(offlineSyncService.getPendingSyncCount(userId));
  }, [userId]);

  useEffect(() => {
    refreshCounts();
    window.addEventListener(VAULT_UPDATED_EVENT, refreshCounts);
    window.addEventListener(OFFLINE_SYNC_UPDATED_EVENT, refreshCounts);
    return () => {
      window.removeEventListener(VAULT_UPDATED_EVENT, refreshCounts);
      window.removeEventListener(OFFLINE_SYNC_UPDATED_EVENT, refreshCounts);
    };
  }, [refreshCounts]);

  const handleManualFlush = async () => {
    if (!userId || !isOnline || isSyncing) return;
    setIsSyncing(true);
    try {
      await offlineSyncService.flushOfflineSyncQueue(userId);
      refreshCounts();
    } finally {
      setIsSyncing(false);
    }
  };

  if (isOnline && pendingSyncCount === 0) return null;

  if (isOnline && pendingSyncCount > 0) {
    return (
      <div
        role="status"
        aria-live="polite"
        className="fixed bottom-4 left-4 z-50 flex items-center gap-2.5 rounded-2xl bg-[#0D3222] border border-[#2EAF90]/60 px-3.5 py-2 text-xs font-semibold text-[#FAF7F0] shadow-xl"
      >
        {isSyncing ? (
          <Loader2 className="w-3.5 h-3.5 text-[#2EAF90] animate-spin shrink-0" />
        ) : (
          <CloudUpload className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
        )}
        <span>
          {isIndonesian
            ? `${pendingSyncCount} pembaruan offline siap disinkronkan`
            : `${pendingSyncCount} offline updates ready to sync`}
        </span>
        <button
          type="button"
          onClick={handleManualFlush}
          disabled={isSyncing}
          className="px-2 py-0.5 rounded-lg bg-[#2EAF90] text-[#0D3222] hover:bg-[#38c4a3] text-[11px] font-bold transition-colors cursor-pointer disabled:opacity-50"
        >
          {isIndonesian ? 'Sinkronkan' : 'Sync'}
        </button>
      </div>
    );
  }

  return (
    <div
      role="status"
      aria-live="polite"
      className="fixed bottom-4 left-4 z-50 flex items-center gap-2 rounded-2xl bg-[#0D3222] border border-amber-400/60 px-3.5 py-2 text-xs font-semibold text-amber-200 shadow-xl max-w-[calc(100vw-2rem)]"
    >
      <span className="h-2 w-2 rounded-full bg-amber-400 animate-pulse shrink-0" />
      <WifiOff className="w-3.5 h-3.5 text-amber-400 shrink-0" />
      <span className="truncate">
        {userId
          ? isIndonesian
            ? `Mode Luring — ${savedBookCount} naskah tersimpan offline${pendingSyncCount > 0 ? ` · ${pendingSyncCount} antrean sync` : ''}`
            : `Offline Mode — ${savedBookCount} books available offline${pendingSyncCount > 0 ? ` · ${pendingSyncCount} queued` : ''}`
          : isIndonesian
          ? 'Mode Luring (Offline) — Menampilkan antarmuka tersimpan.'
          : 'Offline Mode — Using cached application shell.'}
      </span>
    </div>
  );
};
