import React, { useState, useEffect, useRef } from 'react';
import { ShieldAlert, Wifi, WifiOff, Check, X, Clock } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';
import {
  RealtimeMonitorConnectionStatus,
  SessionSecurityAlertItem,
  formatAlertTimeLabel
} from '../../services/sessionSecurityMonitorService';

interface SessionSecurityIndicatorProps {
  alerts: SessionSecurityAlertItem[];
  connectionStatus: RealtimeMonitorConnectionStatus;
  acknowledging?: boolean;
  onAcknowledgeAll: () => Promise<void> | void;
  onAcknowledgeSingle: (eventId: number) => Promise<void> | void;
}

export function SessionSecurityIndicator({
  alerts,
  connectionStatus,
  acknowledging = false,
  onAcknowledgeAll,
  onAcknowledgeSingle
}: SessionSecurityIndicatorProps) {
  const { isIndonesian } = useLanguage();
  const [isOpen, setIsOpen] = useState(false);
  const containerRef = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    if (alerts.length === 0 && isOpen) {
      setIsOpen(false);
    }
  }, [alerts.length, isOpen]);

  useEffect(() => {
    if (!isOpen) return;

    const handleOutsideClick = (event: MouseEvent | TouchEvent) => {
      const target = event.target as Node | null;
      if (containerRef.current && target && !containerRef.current.contains(target)) {
        setIsOpen(false);
      }
    };

    const handleEscape = (event: KeyboardEvent) => {
      if (event.key === 'Escape') {
        setIsOpen(false);
      }
    };

    document.addEventListener('mousedown', handleOutsideClick);
    document.addEventListener('touchstart', handleOutsideClick, { passive: true });
    document.addEventListener('keydown', handleEscape);
    return () => {
      document.removeEventListener('mousedown', handleOutsideClick);
      document.removeEventListener('touchstart', handleOutsideClick);
      document.removeEventListener('keydown', handleEscape);
    };
  }, [isOpen]);

  // Muncul hanya saat ada upaya login dari device lain yang belum ditinjau
  if (alerts.length === 0) {
    return null;
  }

  const isConnected = connectionStatus === 'connected';
  const connectionText = (() => {
    if (connectionStatus === 'connected') {
      return isIndonesian ? 'Terhubung Real-Time' : 'Connected Real-Time';
    }
    if (connectionStatus === 'reconnecting' || connectionStatus === 'connecting') {
      return isIndonesian ? 'Menyambung Ulang' : 'Reconnecting';
    }
    return isIndonesian ? 'Koneksi Terputus' : 'Disconnected';
  })();

  const compactConnectionLabel = isConnected
    ? 'Live'
    : connectionStatus === 'disconnected'
    ? 'Offline'
    : 'Sync';

  return (
    <div ref={containerRef} className="relative inline-flex shrink-0">
      <button
        type="button"
        onClick={() => setIsOpen((prev) => !prev)}
        aria-expanded={isOpen}
        aria-haspopup="dialog"
        aria-label={
          isIndonesian
            ? `${alerts.length} peringatan upaya login perangkat lain (${connectionText})`
            : `${alerts.length} cross-device login attempt alerts (${connectionText})`
        }
        title={
          isIndonesian
            ? `Peringatan Keamanan Sesi (${connectionText})`
            : `Session Security Alert (${connectionText})`
        }
        className="inline-flex items-center space-x-1.5 py-1.5 px-2.5 sm:px-3 rounded-xl bg-rose-50 hover:bg-rose-100/90 border border-rose-300 text-rose-900 text-[11px] sm:text-xs font-semibold shadow-[0_2px_0_0_rgba(190,18,60,0.22)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer whitespace-nowrap shrink-0 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-rose-500 motion-reduce:transform-none"
      >
        <ShieldAlert className="w-3.5 h-3.5 text-rose-600 shrink-0" />
        <span className="hidden sm:inline">
          {isIndonesian ? 'Upaya Login Lain' : 'Device Alert'}
        </span>
        <span className="font-mono tabular-nums font-bold px-1.5 py-0.5 rounded-md bg-rose-600 text-white text-[10px] leading-none">
          {alerts.length}
        </span>
        <span className="inline-flex items-center space-x-1 text-[10px] font-mono text-rose-800/90 pl-0.5 border-l border-rose-300/80">
          {isConnected ? (
            <Wifi className="w-3 h-3 text-emerald-700 shrink-0" />
          ) : (
            <WifiOff className="w-3 h-3 text-amber-700 shrink-0" />
          )}
          <span className="hidden md:inline">{compactConnectionLabel}</span>
        </span>
      </button>

      {isOpen && (
        <div
          role="dialog"
          aria-label={isIndonesian ? 'Rincian Peringatan Keamanan Sesi' : 'Session Security Alert Details'}
          className="fixed sm:absolute left-3 right-3 sm:left-auto sm:right-0 top-20 sm:top-full sm:mt-2 sm:w-96 z-50 bg-white rounded-2xl border border-rose-200 shadow-[0_18px_40px_-14px_rgba(13,50,34,0.28)] overflow-hidden"
        >
          {/* Header Popover */}
          <div className="px-4 py-3 bg-rose-50/90 border-b border-rose-200/80 flex items-start justify-between gap-3">
            <div className="min-w-0 space-y-0.5">
              <div className="flex items-center space-x-1.5">
                <ShieldAlert className="w-4 h-4 text-rose-600 shrink-0" />
                <h3 className="text-xs font-bold text-rose-950 truncate">
                  {isIndonesian ? 'Upaya Login dari Device Lain' : 'Cross-Device Login Attempts'}
                </h3>
              </div>
              <div className="flex items-center space-x-1.5 text-[11px] text-rose-800">
                {isConnected ? (
                  <Wifi className="w-3 h-3 text-emerald-700 shrink-0" />
                ) : (
                  <WifiOff className="w-3 h-3 text-amber-700 shrink-0" />
                )}
                <span>{connectionText}</span>
                <span aria-hidden="true">&middot;</span>
                <span className="font-mono tabular-nums font-semibold">
                  {alerts.length} {isIndonesian ? 'kejadian' : 'events'}
                </span>
              </div>
            </div>

            <button
              type="button"
              onClick={() => setIsOpen(false)}
              aria-label={isIndonesian ? 'Tutup' : 'Close'}
              className="min-h-[36px] min-w-[36px] -mt-1 -mr-1.5 rounded-lg flex items-center justify-center text-rose-700 hover:text-rose-950 hover:bg-rose-100 transition-colors cursor-pointer shrink-0 focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-rose-500"
            >
              <X className="w-4 h-4" />
            </button>
          </div>

          {/* Daftar Akun & Waktu Kejadian */}
          <div className="max-h-72 overflow-y-auto divide-y divide-gray-100">
            {alerts.map((alert) => (
              <div
                key={alert.id}
                className="px-4 py-3 hover:bg-[#FAF7F0]/70 transition-colors flex items-start justify-between gap-3"
              >
                <div className="min-w-0 space-y-1">
                  <div className="flex flex-wrap items-center gap-x-1.5 gap-y-0.5">
                    <span className="text-xs font-bold text-[#0D3222] truncate max-w-[180px]">
                      {alert.displayName}
                    </span>
                    <span aria-hidden="true" className="text-gray-400 text-[11px]">&middot;</span>
                    <span className="text-[11px] font-semibold text-[#166554]">
                      {alert.role === 'librarian'
                        ? isIndonesian
                          ? 'Pustakawan'
                          : 'Librarian'
                        : isIndonesian
                        ? 'Pemustaka'
                        : 'Member'}
                    </span>
                  </div>

                  {alert.email && (
                    <p className="text-[11px] font-mono text-[#2E5244] truncate">
                      {alert.email}
                    </p>
                  )}

                  <div className="flex items-center space-x-1.5 text-[11px] text-[#2E5244]">
                    <Clock className="w-3 h-3 text-rose-500 shrink-0" />
                    <span className="font-mono tabular-nums">
                      {formatAlertTimeLabel(alert.occurredAt, { isIndonesian })}
                    </span>
                  </div>
                </div>

                <button
                  type="button"
                  disabled={acknowledging}
                  onClick={() => void onAcknowledgeSingle(alert.id)}
                  title={isIndonesian ? 'Tandai kejadian ini sudah ditinjau' : 'Mark event as reviewed'}
                  aria-label={isIndonesian ? `Tandai ${alert.displayName} ditinjau` : `Mark ${alert.displayName} reviewed`}
                  className="shrink-0 min-h-[36px] min-w-[36px] rounded-xl border border-gray-200 bg-white hover:bg-emerald-50 hover:border-emerald-300 text-[#166554] flex items-center justify-center transition-colors cursor-pointer disabled:opacity-50"
                >
                  <Check className="w-3.5 h-3.5" />
                </button>
              </div>
            ))}
          </div>

          {/* Footer Aksi */}
          <div className="px-4 py-2.5 bg-[#FAF7F0] border-t border-gray-200/80 flex items-center justify-between gap-2">
            <button
              type="button"
              disabled={acknowledging}
              onClick={async () => {
                await onAcknowledgeAll();
                setIsOpen(false);
              }}
              className="py-1.5 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-[11px] font-semibold transition-colors cursor-pointer disabled:opacity-50 whitespace-nowrap"
            >
              {acknowledging
                ? isIndonesian
                  ? 'Menyimpan...'
                  : 'Saving...'
                : isIndonesian
                ? 'Tandai Semua Ditinjau'
                : 'Mark All Reviewed'}
            </button>

            <button
              type="button"
              onClick={() => setIsOpen(false)}
              className="py-1.5 px-3 rounded-xl bg-white hover:bg-gray-100 border border-gray-200 text-[#0D3222] text-[11px] font-semibold transition-colors cursor-pointer whitespace-nowrap"
            >
              {isIndonesian ? 'Tutup' : 'Close'}
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
