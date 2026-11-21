import React, { useState, useEffect, useCallback } from 'react';
import {
  HardDrive,
  Lock,
  Trash2,
  RefreshCw,
  CheckCircle2,
  AlertCircle,
  CloudUpload,
  BookOpen,
  Monitor,
  Smartphone,
  Globe,
  ShieldCheck,
  Loader2
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import {
  VAULT_QUOTA_PRESETS,
  VAULT_UPDATED_EVENT,
  VaultStats,
  formatBytesLabel,
  localFileVault
} from '../../lib/platform/localFileVault';
import {
  OFFLINE_SYNC_UPDATED_EVENT,
  offlineSyncService
} from '../../services/offlineSyncService';
import { APP_VERSION, getPlatformDisplayLabel, getPlatformKind, isNetworkOnline } from '../../lib/platform/runtime';

interface LocalVaultSettingsCardProps {
  className?: string;
}

export function LocalVaultSettingsCard({ className = '' }: LocalVaultSettingsCardProps) {
  const { user } = useAuth();
  const { isIndonesian } = useLanguage();
  const userId = user?.id || '';

  const [stats, setStats] = useState<VaultStats | null>(() =>
    userId ? localFileVault.getVaultStats(userId) : null
  );
  const [pendingSyncCount, setPendingSyncCount] = useState<number>(() =>
    userId ? offlineSyncService.getPendingSyncCount(userId) : 0
  );
  const [busyAction, setBusyAction] = useState<string | null>(null);
  const [confirmClearAll, setConfirmClearAll] = useState(false);
  const [feedback, setFeedback] = useState<{ text: string; error?: boolean } | null>(null);

  const refreshState = useCallback(() => {
    if (!userId) return;
    setStats(localFileVault.getVaultStats(userId));
    setPendingSyncCount(offlineSyncService.getPendingSyncCount(userId));
  }, [userId]);

  useEffect(() => {
    refreshState();
    const onUpdate = () => refreshState();
    window.addEventListener(VAULT_UPDATED_EVENT, onUpdate);
    window.addEventListener(OFFLINE_SYNC_UPDATED_EVENT, onUpdate);
    return () => {
      window.removeEventListener(VAULT_UPDATED_EVENT, onUpdate);
      window.removeEventListener(OFFLINE_SYNC_UPDATED_EVENT, onUpdate);
    };
  }, [refreshState]);

  if (!userId || !stats) return null;

  const platformKind = getPlatformKind();
  const platformLabel = getPlatformDisplayLabel(isIndonesian, platformKind);

  const handleQuotaChange = async (bytes: number) => {
    setBusyAction(`quota_${bytes}`);
    setFeedback(null);
    try {
      const updated = await localFileVault.setVaultQuotaLimit(userId, bytes);
      setStats(updated);
      setFeedback({
        text: isIndonesian
          ? `Batas kuota brankas diperbarui menjadi ${formatBytesLabel(bytes)}.`
          : `Vault quota updated to ${formatBytesLabel(bytes)}.`
      });
    } finally {
      setBusyAction(null);
    }
  };

  const handleRemoveBook = async (bookId: string, title: string) => {
    setBusyAction(`del_${bookId}`);
    setFeedback(null);
    try {
      await localFileVault.removeBookFromVault(userId, bookId);
      refreshState();
      setFeedback({
        text: isIndonesian
          ? `Salinan offline "${title}" dihapus dari perangkat.`
          : `Offline copy of "${title}" removed from device.`
      });
    } finally {
      setBusyAction(null);
    }
  };

  const handleClearAllVault = async () => {
    setBusyAction('clear_all');
    setFeedback(null);
    try {
      await localFileVault.clearUserVault(userId);
      // Pertahankan verifikasi online saat pengguna masih login aktif
      if (isNetworkOnline()) {
        localFileVault.recordOnlineVerification(userId);
      }
      setConfirmClearAll(false);
      refreshState();
      setFeedback({
        text: isIndonesian
          ? 'Seluruh berkas PDF terenkripsi dan kunci brankas berhasil dikosongkan.'
          : 'All encrypted PDF files and local vault keys have been cleared.'
      });
    } finally {
      setBusyAction(null);
    }
  };

  const handleManualSync = async () => {
    if (!isNetworkOnline()) {
      setFeedback({
        text: isIndonesian
          ? 'Perangkat masih offline. Sinkronisasi akan berjalan otomatis saat internet tersambung.'
          : 'Device is still offline. Sync will run automatically when back online.',
        error: true
      });
      return;
    }
    setBusyAction('sync_now');
    setFeedback(null);
    try {
      const summary = await offlineSyncService.flushOfflineSyncQueue(userId);
      refreshState();
      setFeedback({
        text: isIndonesian
          ? summary.remaining === 0
            ? `Sinkronisasi selesai (${summary.synced} pembaruan terkirim ke cloud).`
            : `${summary.synced} pembaruan terkirim, ${summary.remaining} menunggu percobaan ulang.`
          : summary.remaining === 0
          ? `Sync complete (${summary.synced} updates sent to cloud).`
          : `${summary.synced} updates sent, ${summary.remaining} pending retry.`,
        error: summary.failed > 0 && summary.synced === 0
      });
    } finally {
      setBusyAction(null);
    }
  };

  return (
    <div
      data-testid="local-vault-settings-card"
      className={`p-4 sm:p-5 rounded-2xl bg-white border border-[#2EAF90]/20 space-y-4 ${className}`}
    >
      {/* Header */}
      <div className="flex flex-wrap items-center justify-between gap-2 pb-2.5 border-b border-[#2EAF90]/15">
        <div className="flex items-center space-x-2">
          <HardDrive className="w-4 h-4 text-[#166554]" />
          <h3 className="text-xs sm:text-sm font-bold text-[#0D3222]">
            {isIndonesian ? 'Brankas PDF Lokal & Mode Offline' : 'Encrypted Local PDF Vault & Offline'}
          </h3>
        </div>
        <span
          data-testid="platform-version-badge"
          className="inline-flex items-center gap-1.5 text-[10px] font-semibold px-2.5 py-1 rounded-lg bg-[#FAF7F0] border border-[#2EAF90]/25 text-[#166554]"
        >
          {platformKind === 'android_tauri' ? (
            <Smartphone className="w-3 h-3" />
          ) : platformKind === 'desktop_tauri' ? (
            <Monitor className="w-3 h-3" />
          ) : (
            <Globe className="w-3 h-3" />
          )}
          <span>{platformLabel}</span>
          <span className="opacity-50" aria-hidden="true">·</span>
          <span className="font-mono tabular-nums font-bold">v{APP_VERSION}</span>
        </span>
      </div>

      {/* Deskripsi Keamanan & Penghematan Egress */}
      <div className="p-3 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/20 flex items-start gap-2.5 text-[11px] text-[#2E5244] leading-relaxed">
        <Lock className="w-4 h-4 text-[#166554] shrink-0 mt-0.5" />
        <div className="space-y-1">
          <p>
            {isIndonesian
              ? 'Naskah yang Anda buka atau simpan offline dienkripsi dengan AES-256-GCM khusus akun ini. Pembacaan ulang berjalan 0 KB egress dan tetap bisa dibuka saat offline.'
              : 'Manuscripts you open or save offline are encrypted with per-account AES-256-GCM. Re-reading uses 0 KB egress and works offline.'}
          </p>
          <p className="text-[10px] text-[#166554] font-medium flex items-center gap-1">
            <ShieldCheck className="w-3 h-3 shrink-0" />
            <span>
              {isIndonesian
                ? `Bertahan saat Auto-Lock 2 menit · Dihapus otomatis saat Logout manual · Masa tenggang offline: ${stats.graceDaysRemaining} hari tersisa.`
                : `Kept across 2m Auto-Lock · Wiped on manual Logout · Offline grace window: ${stats.graceDaysRemaining} days left.`}
            </span>
          </p>
        </div>
      </div>

      {feedback && (
        <div
          className={`p-3 rounded-xl text-xs flex items-center space-x-2 ${
            feedback.error
              ? 'bg-red-50 border border-red-200 text-red-700'
              : 'bg-emerald-50 border border-emerald-200 text-emerald-800'
          }`}
        >
          {feedback.error ? (
            <AlertCircle className="w-4 h-4 shrink-0" />
          ) : (
            <CheckCircle2 className="w-4 h-4 shrink-0" />
          )}
          <span>{feedback.text}</span>
        </div>
      )}

      {/* Ringkasan Kuota & Progress Bar */}
      <div className="space-y-2.5">
        <div className="flex items-center justify-between text-xs">
          <span className="font-semibold text-[#0D3222]">
            {isIndonesian ? 'Penggunaan Penyimpanan Lokal' : 'Local Storage Usage'}
          </span>
          <span className="font-mono tabular-nums font-bold text-[#166554]">
            {formatBytesLabel(stats.totalUsedBytes)} / {formatBytesLabel(stats.quotaLimitBytes)} ({stats.usagePercent}%)
          </span>
        </div>
        <div className="w-full h-2 rounded-full bg-gray-100 overflow-hidden border border-[#2EAF90]/15">
          <div
            className={`h-full rounded-full transition-all duration-300 ${
              stats.usagePercent >= 90 ? 'bg-amber-600' : 'bg-[#166554]'
            }`}
            style={{ width: `${Math.min(100, stats.usagePercent)}%` }}
          />
        </div>

        {/* Pemilih Batas Kuota */}
        <div className="flex flex-wrap items-center justify-between gap-2 pt-1">
          <span className="text-[11px] font-medium text-[#2E5244]">
            {isIndonesian ? 'Batas Kuota Brankas (LRU Otomatis):' : 'Vault Quota Limit (Auto LRU):'}
          </span>
          <div className="flex flex-wrap items-center gap-1.5">
            {VAULT_QUOTA_PRESETS.map((preset) => {
              const active = stats.quotaLimitBytes === preset.bytes;
              const isBusy = busyAction === `quota_${preset.bytes}`;
              return (
                <button
                  key={preset.label}
                  type="button"
                  disabled={Boolean(busyAction)}
                  onClick={() => handleQuotaChange(preset.bytes)}
                  className={`px-2.5 py-1 rounded-lg text-[11px] font-mono font-semibold border transition-colors cursor-pointer ${
                    active
                      ? 'bg-[#166554] text-white border-[#166554]'
                      : 'bg-white text-[#2E5244] border-gray-200 hover:border-[#166554] hover:text-[#166554]'
                  } disabled:opacity-50`}
                >
                  {isBusy ? '...' : preset.label}
                </button>
              );
            })}
          </div>
        </div>
      </div>

      {/* Status Antrean Sinkronisasi Offline */}
      <div className="p-3 rounded-xl border border-[#2EAF90]/20 bg-white flex flex-wrap items-center justify-between gap-2.5">
        <div className="flex items-center gap-2.5 min-w-0">
          <CloudUpload
            className={`w-4 h-4 shrink-0 ${
              pendingSyncCount > 0 ? 'text-amber-600' : 'text-[#166554]'
            }`}
          />
          <div className="min-w-0">
            <p className="text-xs font-semibold text-[#0D3222]">
              {isIndonesian ? 'Antrean Sinkronisasi Offline' : 'Offline Sync Queue'}
            </p>
            <p className="text-[11px] text-[#2E5244]">
              {pendingSyncCount > 0
                ? isIndonesian
                  ? `${pendingSyncCount} pembaruan (progres / sesi baca / bookmark) menunggu sinkronisasi ke cloud.`
                  : `${pendingSyncCount} updates (progress / sessions / bookmarks) pending cloud sync.`
                : isIndonesian
                ? 'Semua progres baca dan bookmark telah tersinkron dengan server.'
                : 'All reading progress and bookmarks are synced with cloud.'}
            </p>
          </div>
        </div>
        {pendingSyncCount > 0 && (
          <button
            type="button"
            disabled={busyAction === 'sync_now'}
            onClick={handleManualSync}
            className="px-3 py-1.5 rounded-lg bg-[#166554] hover:bg-[#0D3222] text-white text-[11px] font-semibold flex items-center gap-1.5 transition-colors cursor-pointer disabled:opacity-50"
          >
            {busyAction === 'sync_now' ? (
              <Loader2 className="w-3.5 h-3.5 animate-spin" />
            ) : (
              <RefreshCw className="w-3.5 h-3.5" />
            )}
            <span>{isIndonesian ? 'Sinkronkan Sekarang' : 'Sync Now'}</span>
          </button>
        )}
      </div>

      {/* Daftar Naskah Tersimpan Lokal */}
      <div className="space-y-2">
        <div className="flex items-center justify-between">
          <h4 className="text-xs font-bold text-[#0D3222] flex items-center gap-1.5">
            <BookOpen className="w-3.5 h-3.5 text-[#166554]" />
            <span>
              {isIndonesian
                ? `Naskah Tersimpan di Perangkat (${stats.bookCount})`
                : `Manuscripts Stored on Device (${stats.bookCount})`}
            </span>
          </h4>
          {stats.bookCount > 0 && !confirmClearAll && (
            <button
              type="button"
              disabled={Boolean(busyAction)}
              onClick={() => setConfirmClearAll(true)}
              className="text-[11px] font-semibold text-rose-600 hover:text-rose-700 hover:underline cursor-pointer"
            >
              {isIndonesian ? 'Kosongkan Brankas' : 'Clear Vault'}
            </button>
          )}
        </div>

        {confirmClearAll && (
          <div className="p-3 rounded-xl bg-rose-50 border border-rose-200 flex flex-wrap items-center justify-between gap-2 text-xs text-rose-800">
            <span>
              {isIndonesian
                ? `Hapus semua ${stats.bookCount} naskah terenkripsi (${formatBytesLabel(stats.totalUsedBytes)}) dari perangkat ini?`
                : `Delete all ${stats.bookCount} encrypted books (${formatBytesLabel(stats.totalUsedBytes)}) from this device?`}
            </span>
            <div className="flex items-center gap-2">
              <button
                type="button"
                onClick={() => setConfirmClearAll(false)}
                className="px-2.5 py-1 rounded-lg bg-white border border-rose-200 text-rose-700 text-[11px] font-semibold cursor-pointer"
              >
                {isIndonesian ? 'Batal' : 'Cancel'}
              </button>
              <button
                type="button"
                disabled={busyAction === 'clear_all'}
                onClick={handleClearAllVault}
                className="px-2.5 py-1 rounded-lg bg-rose-600 hover:bg-rose-700 text-white text-[11px] font-semibold cursor-pointer disabled:opacity-50"
              >
                {busyAction === 'clear_all'
                  ? isIndonesian
                    ? 'Menghapus...'
                    : 'Clearing...'
                  : isIndonesian
                  ? 'Ya, Kosongkan'
                  : 'Yes, Clear All'}
              </button>
            </div>
          </div>
        )}

        {stats.entries.length === 0 ? (
          <div className="p-4 rounded-xl bg-[#FAF7F0] border border-dashed border-[#2EAF90]/30 text-center text-xs text-[#2E5244]">
            {isIndonesian
              ? 'Belum ada naskah di brankas lokal. Buka buku atau klik tombol "Simpan Offline" pada detail buku agar tersimpan terenkripsi di perangkat ini.'
              : 'No manuscripts in local vault yet. Open a book or click "Save Offline" on book details to store it encrypted on this device.'}
          </div>
        ) : (
          <div className="divide-y divide-[#2EAF90]/15 rounded-xl border border-[#2EAF90]/20 max-h-60 overflow-y-auto">
            {stats.entries.map((entry) => {
              const isDeleting = busyAction === `del_${entry.bookId}`;
              return (
                <div
                  key={entry.bookId}
                  className="p-2.5 sm:p-3 flex items-center justify-between gap-3 bg-white hover:bg-[#FAF7F0]/60 transition-colors"
                >
                  <div className="min-w-0 flex-1">
                    <div className="flex items-center gap-2">
                      <p className="text-xs font-semibold text-[#0D3222] truncate">
                        {entry.title}
                      </p>
                      <span
                        className={`text-[9px] font-semibold px-1.5 py-0.5 rounded shrink-0 ${
                          entry.savedMode === 'manual_offline'
                            ? 'bg-emerald-50 text-[#166554] border border-emerald-200'
                            : 'bg-gray-100 text-gray-600 border border-gray-200'
                        }`}
                      >
                        {entry.savedMode === 'manual_offline'
                          ? isIndonesian
                            ? 'Simpan Offline'
                            : 'Saved Offline'
                          : isIndonesian
                          ? 'Otomatis'
                          : 'Auto-Cached'}
                      </span>
                    </div>
                    <p className="text-[10px] text-[#2E5244] truncate mt-0.5">
                      {entry.author} · <span className="font-mono tabular-nums">{formatBytesLabel(entry.encryptedSizeBytes)}</span>
                    </p>
                  </div>
                  <button
                    type="button"
                    disabled={isDeleting || Boolean(busyAction)}
                    onClick={() => handleRemoveBook(entry.bookId, entry.title)}
                    className="p-1.5 rounded-lg text-gray-400 hover:text-rose-600 hover:bg-rose-50 transition-colors cursor-pointer shrink-0 disabled:opacity-50"
                    title={isIndonesian ? 'Hapus salinan offline' : 'Remove offline copy'}
                  >
                    {isDeleting ? (
                      <Loader2 className="w-3.5 h-3.5 animate-spin text-rose-600" />
                    ) : (
                      <Trash2 className="w-3.5 h-3.5" />
                    )}
                  </button>
                </div>
              );
            })}
          </div>
        )}
      </div>
    </div>
  );
}
