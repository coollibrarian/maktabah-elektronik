import React from 'react';
import {
  ChevronLeft,
  ChevronRight,
  Clock,
  Eye,
  EyeOff,
  Keyboard,
  Minimize2,
  Play,
  Sparkles,
  X
} from 'lucide-react';
import {
  EYE_REST_BREAK_SECONDS,
  EYE_REST_INTERVAL_OPTIONS_MINUTES,
  EyeRestIntervalMinutes,
  formatCountdownSeconds
} from '../../lib/reader-helpers';

type ReaderTheme = 'sepia' | 'light' | 'dark';

interface ReaderFocusAndEyeRestOverlayProps {
  isEn: boolean;
  theme: ReaderTheme;
  // Mode Fokus
  focusMode: boolean;
  currentPage: number;
  totalPages: number;
  loading: boolean;
  isFlipping: boolean;
  onPrevPage: () => void;
  onNextPage: () => void;
  onExitFocusMode: () => void;
  // Pengingat Istirahat Mata (20-20-20)
  eyeRestEnabled: boolean;
  eyeRestIntervalMinutes: EyeRestIntervalMinutes;
  eyeRestRemainingSeconds: number;
  showEyeRestReminder: boolean;
  breakRemainingSeconds: number;
  onOpenEyeRestNow: () => void;
  onStartBreak: () => void;
  onSnoozeBreak: () => void;
  onDismissReminder: () => void;
  onFinishBreakEarly: () => void;
  onDisableEyeRest: () => void;
  onToggleEyeRestEnabled: () => void;
  onChangeEyeRestInterval: (minutes: EyeRestIntervalMinutes) => void;
  // Modal Pintasan Keyboard
  showShortcutsModal: boolean;
  onCloseShortcutsModal: () => void;
}

export function ReaderFocusAndEyeRestOverlay({
  isEn,
  theme,
  focusMode,
  currentPage,
  totalPages,
  loading,
  isFlipping,
  onPrevPage,
  onNextPage,
  onExitFocusMode,
  eyeRestEnabled,
  eyeRestIntervalMinutes,
  eyeRestRemainingSeconds,
  showEyeRestReminder,
  breakRemainingSeconds,
  onOpenEyeRestNow,
  onStartBreak,
  onSnoozeBreak,
  onDismissReminder,
  onFinishBreakEarly,
  onDisableEyeRest,
  onToggleEyeRestEnabled,
  onChangeEyeRestInterval,
  showShortcutsModal,
  onCloseShortcutsModal
}: ReaderFocusAndEyeRestOverlayProps) {
  const isBreakActive = breakRemainingSeconds > 0;
  const breakProgressPercent = isBreakActive
    ? Math.max(0, Math.min(100, Math.round(((EYE_REST_BREAK_SECONDS - breakRemainingSeconds) / EYE_REST_BREAK_SECONDS) * 100)))
    : 0;

  const modalSurfaceClass =
    theme === 'light'
      ? 'bg-[#FAF7F2] text-[#1A1A1A] border-[#D8CEBC]'
      : theme === 'sepia'
      ? 'bg-[#241E19] text-[#F2E9D8] border-[#4A3E32]'
      : 'bg-[#161A1D] text-neutral-100 border-neutral-700';

  const subtleCardClass =
    theme === 'light'
      ? 'bg-white border-[#E5DEC9] text-[#4B463C]'
      : theme === 'sepia'
      ? 'bg-[#1B1612] border-[#3C3228] text-[#D8CBB3]'
      : 'bg-[#101316] border-neutral-800 text-neutral-300';

  const kbdClass =
    theme === 'light'
      ? 'bg-[#EFE8D8] border-[#D5C9B0] text-[#163F31]'
      : 'bg-white/10 border-white/15 text-[#F5D77F]';

  const shortcuts: Array<{ keys: string; labelId: string; labelEn: string }> = [
    { keys: '← / →', labelId: 'Halaman sebelumnya / berikutnya', labelEn: 'Previous / next page' },
    { keys: 'Spasi', labelId: 'Balik ke halaman berikutnya', labelEn: 'Next page' },
    { keys: 'Home / End', labelId: 'Sampul depan / halaman terakhir', labelEn: 'First / last page' },
    { keys: '+ / - / 0', labelId: 'Perbesar, perkecil, reset fokus teks', labelEn: 'Zoom in, zoom out, reset zoom' },
    { keys: 'Z', labelId: 'Aktifkan / keluar Mode Fokus', labelEn: 'Toggle Focus Mode' },
    { keys: 'F', labelId: 'Layar penuh (Fullscreen)', labelEn: 'Toggle Fullscreen' },
    { keys: 'M', labelId: 'Ganti mode Flipbook / Tunggal', labelEn: 'Switch Flipbook / Single mode' },
    { keys: 'T', labelId: 'Buka Daftar Isi naskah', labelEn: 'Open Table of Contents' },
    { keys: '/ atau Ctrl+F', labelId: 'Cari kata di dalam buku', labelEn: 'Search inside book' },
    { keys: 'B', labelId: 'Buka Bookmark halaman', labelEn: 'Open page bookmarks' },
    { keys: 'S', labelId: 'Hidup / matikan suara kertas', labelEn: 'Toggle page flip sound' },
    { keys: '?', labelId: 'Tampilkan daftar pintasan ini', labelEn: 'Show this shortcuts guide' },
    { keys: 'Esc', labelId: 'Tutup panel / keluar Mode Fokus / tutup pembaca', labelEn: 'Close overlay / exit Focus / close reader' }
  ];

  return (
    <>
      {/* 1. Bilah Melayang Minimalis saat Mode Fokus Aktif (Desktop, Tablet, Mobile) */}
      {focusMode && (
        <div
          data-testid="reader-focus-floating-bar"
          data-no-3d="true"
          className="fixed top-3 right-3 z-40 pt-safe flex items-center gap-1.5 px-2.5 py-1.5 rounded-xl bg-[#0D2B22]/90 text-[#FAF7F2] border border-[#C5A059]/45 shadow-lg backdrop-blur-md"
        >
          <button
            type="button"
            onClick={onPrevPage}
            disabled={currentPage <= 1 || loading || isFlipping}
            aria-label={isEn ? 'Previous page' : 'Halaman sebelumnya'}
            className="p-1 rounded-lg hover:bg-white/15 disabled:opacity-35 transition-colors cursor-pointer"
          >
            <ChevronLeft className="w-3.5 h-3.5" />
          </button>

          <span className="px-1.5 text-[11px] font-mono tabular-nums font-semibold text-[#F5D77F]">
            {isEn ? 'P.' : 'Hal.'} {currentPage}/{totalPages || '-'}
          </span>

          <button
            type="button"
            onClick={onNextPage}
            disabled={currentPage >= totalPages || loading || isFlipping}
            aria-label={isEn ? 'Next page' : 'Halaman berikutnya'}
            className="p-1 rounded-lg hover:bg-white/15 disabled:opacity-35 transition-colors cursor-pointer"
          >
            <ChevronRight className="w-3.5 h-3.5" />
          </button>

          {eyeRestEnabled && (
            <>
              <span className="h-4 w-px bg-white/15 mx-0.5" aria-hidden="true" />
              <button
                type="button"
                onClick={onOpenEyeRestNow}
                title={
                  isEn
                    ? 'Eye Rest countdown (click to open 20-20-20 break settings)'
                    : 'Hitung mundur istirahat mata (klik untuk buka pengaturan 20-20-20)'
                }
                aria-label={isEn ? 'Eye Rest 20-20-20' : 'Istirahat Mata 20-20-20'}
                className="inline-flex items-center gap-1 px-1.5 sm:px-2 py-1 rounded-lg bg-white/10 hover:bg-white/15 text-[10px] font-mono tabular-nums text-emerald-200 transition-colors cursor-pointer"
              >
                <Eye className="w-3 h-3 text-[#2EAF90]" />
                <span className="hidden sm:inline">{formatCountdownSeconds(eyeRestRemainingSeconds)}</span>
              </button>
            </>
          )}

          <span className="h-4 w-px bg-white/15 mx-0.5" aria-hidden="true" />

          <button
            type="button"
            onClick={onExitFocusMode}
            data-testid="reader-exit-focus-btn"
            className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-lg bg-[#C5A059] hover:bg-[#B88F45] text-[#0D2B22] text-[11px] font-bold transition-colors cursor-pointer"
            title={isEn ? 'Exit Focus Mode [Z or Esc]' : 'Keluar Mode Fokus [Z atau Esc]'}
          >
            <Minimize2 className="w-3.5 h-3.5" />
            <span>{isEn ? 'Exit Focus' : 'Keluar Fokus'}</span>
            <span className="hidden sm:inline text-[9px] font-mono opacity-80">[Z]</span>
          </button>
        </div>
      )}

      {/* 2. Kartu Pengingat Istirahat Mata 20-20-20 */}
      {showEyeRestReminder && (
        <div
          className="fixed inset-0 z-50 bg-black/70 backdrop-blur-sm flex items-center justify-center p-4"
          role="dialog"
          aria-modal="true"
          aria-label={isEn ? 'Eye Rest Reminder 20-20-20' : 'Pengingat Istirahat Mata 20-20-20'}
          data-testid="reader-eye-rest-card"
        >
          <div className={`w-full max-w-md rounded-2xl border shadow-2xl overflow-hidden ${modalSurfaceClass}`}>
            {/* Header Strip */}
            <div className="px-5 py-4 bg-[#0D2B22] text-[#FAF7F2] border-b border-[#C5A059]/30 flex items-center justify-between gap-3">
              <div className="flex items-center gap-2.5">
                <div className="w-9 h-9 rounded-xl bg-[#163F31] border border-[#C5A059]/40 flex items-center justify-center text-[#F5D77F] shrink-0">
                  <Eye className="w-4 h-4" />
                </div>
                <div>
                  <h3 className="text-sm font-bold leading-tight">
                    {isBreakActive
                      ? isEn
                        ? 'Resting Your Eyes...'
                        : 'Sedang Istirahat Mata...'
                      : isEn
                      ? 'Time for an Eye Break (20-20-20)'
                      : 'Waktunya Istirahat Mata (20-20-20)'}
                  </h3>
                  <p className="text-[11px] text-emerald-200/80">
                    {isEn
                      ? `Reminder every ${eyeRestIntervalMinutes} minutes of reading`
                      : `Pengingat setiap ${eyeRestIntervalMinutes} menit membaca aktif`}
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={isBreakActive ? onFinishBreakEarly : onDismissReminder}
                aria-label={isEn ? 'Close reminder' : 'Tutup pengingat'}
                className="p-1.5 rounded-lg text-emerald-200 hover:bg-white/10 transition-colors cursor-pointer"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            <div className="p-5 space-y-4">
              {isBreakActive ? (
                <div className="text-center space-y-4 py-2">
                  <div className="inline-flex flex-col items-center justify-center w-28 h-28 rounded-full border-4 border-[#2EAF90]/40 bg-[#0D2B22]/15">
                    <span
                      data-testid="reader-eye-rest-countdown"
                      className="text-3xl font-mono tabular-nums font-bold text-[#2EAF90]"
                    >
                      {formatCountdownSeconds(breakRemainingSeconds)}
                    </span>
                    <span className="text-[10px] uppercase tracking-wider opacity-70 mt-0.5">
                      {isEn ? 'seconds' : 'detik'}
                    </span>
                  </div>

                  <div className="w-full h-2 rounded-full bg-black/20 overflow-hidden">
                    <div
                      className="h-full bg-[#2EAF90] transition-all duration-500"
                      style={{ width: `${breakProgressPercent}%` }}
                    />
                  </div>

                  <p className="text-xs leading-relaxed opacity-85 max-w-xs mx-auto">
                    {isEn
                      ? 'Look away toward an object about 6 meters (20 feet) away and blink gently until the timer finishes.'
                      : 'Alihkan pandangan ke objek berjarak sekitar 6 meter dan berkediplah dengan rileks hingga hitungan selesai.'}
                  </p>

                  <button
                    type="button"
                    onClick={onFinishBreakEarly}
                    className="inline-flex items-center justify-center gap-1.5 px-4 py-2 rounded-xl bg-[#163F31] hover:bg-[#1F5442] text-white text-xs font-semibold transition-colors cursor-pointer"
                  >
                    <span>{isEn ? 'Resume Reading Early' : 'Selesai Lebih Awal'}</span>
                  </button>
                </div>
              ) : (
                <>
                  <div className={`rounded-xl border p-3.5 text-xs leading-relaxed flex items-start gap-2.5 ${subtleCardClass}`}>
                    <Sparkles className="w-4 h-4 text-[#C5A059] shrink-0 mt-0.5" />
                    <p>
                      {isEn
                        ? 'Protect your eye comfort during long study sessions: look at something ~6 meters (20 feet) away for 20 seconds to relax focus muscles.'
                        : 'Jaga kenyamanan mata saat menelaah naskah panjang: alihkan pandangan ke objek berjarak ~6 meter selama 20 detik agar otot fokus mata kembali rileks.'}
                    </p>
                  </div>

                  {/* Pengaturan Interval & Status Pengingat (Memudahkan akses penuh di Mobile/Android maupun Desktop/Web) */}
                  <div className={`rounded-xl border p-3 space-y-2.5 ${subtleCardClass}`}>
                    <div className="flex items-center justify-between gap-2">
                      <span className="text-[11px] font-semibold">
                        {isEn ? 'Auto Reminder Status' : 'Pengingat Otomatis'}
                      </span>
                      <button
                        type="button"
                        role="switch"
                        aria-checked={eyeRestEnabled}
                        onClick={onToggleEyeRestEnabled}
                        data-testid="reader-eye-rest-dialog-toggle"
                        className={`px-2.5 py-1 rounded-md text-[10px] font-bold transition-colors cursor-pointer ${
                          eyeRestEnabled
                            ? 'bg-[#2EAF90] text-[#0D2B22]'
                            : 'bg-black/15 opacity-80 hover:opacity-100'
                        }`}
                      >
                        {eyeRestEnabled ? (isEn ? 'ON' : 'AKTIF') : (isEn ? 'OFF' : 'MATI')}
                      </button>
                    </div>

                    <div className="grid grid-cols-3 gap-1.5">
                      {EYE_REST_INTERVAL_OPTIONS_MINUTES.map((minutes) => {
                        const selected = eyeRestIntervalMinutes === minutes;
                        return (
                          <button
                            key={minutes}
                            type="button"
                            onClick={() => onChangeEyeRestInterval(minutes as EyeRestIntervalMinutes)}
                            className={`py-1.5 px-2 rounded-lg text-[11px] font-semibold border transition-colors cursor-pointer ${
                              selected
                                ? 'bg-[#163F31] border-[#C5A059] text-[#F5D77F]'
                                : 'border-current/15 hover:bg-current/5'
                            }`}
                          >
                            {minutes} {isEn ? 'min' : 'mnt'}
                          </button>
                        );
                      })}
                    </div>
                  </div>

                  <div className="flex flex-col sm:flex-row gap-2">
                    <button
                      type="button"
                      onClick={onStartBreak}
                      data-testid="reader-eye-rest-start-btn"
                      className="flex-1 inline-flex items-center justify-center gap-1.5 px-4 py-2.5 rounded-xl bg-[#163F31] hover:bg-[#1F5442] text-white text-xs font-bold transition-colors cursor-pointer"
                    >
                      <Play className="w-3.5 h-3.5" />
                      <span>{isEn ? 'Start 20s Break' : 'Mulai Istirahat 20 Detik'}</span>
                    </button>
                    <button
                      type="button"
                      onClick={onSnoozeBreak}
                      data-testid="reader-eye-rest-snooze-btn"
                      className="inline-flex items-center justify-center gap-1.5 px-3.5 py-2.5 rounded-xl border border-current/20 hover:bg-current/10 text-xs font-semibold transition-colors cursor-pointer"
                    >
                      <Clock className="w-3.5 h-3.5 text-[#C5A059]" />
                      <span>{isEn ? 'Snooze 5m' : 'Tunda 5 Menit'}</span>
                    </button>
                  </div>

                  <div className="flex items-center justify-between pt-2 border-t border-current/10 text-[11px]">
                    <button
                      type="button"
                      onClick={onDisableEyeRest}
                      className="inline-flex items-center gap-1 opacity-70 hover:opacity-100 transition-opacity cursor-pointer"
                    >
                      <EyeOff className="w-3.5 h-3.5" />
                      <span>{isEn ? 'Disable reminders' : 'Nonaktifkan pengingat'}</span>
                    </button>
                    <button
                      type="button"
                      onClick={onDismissReminder}
                      className="font-semibold text-[#2EAF90] hover:underline cursor-pointer"
                    >
                      {isEn ? 'Continue reading' : 'Lanjut baca'}
                    </button>
                  </div>
                </>
              )}
            </div>
          </div>
        </div>
      )}

      {/* 3. Modal Daftar Pintasan Keyboard (?) */}
      {showShortcutsModal && (
        <div
          className="fixed inset-0 z-50 bg-black/65 backdrop-blur-sm flex items-center justify-center p-4"
          role="dialog"
          aria-modal="true"
          aria-label={isEn ? 'Keyboard Shortcuts' : 'Pintasan Keyboard Pembaca'}
          data-testid="reader-shortcuts-modal"
          onClick={onCloseShortcutsModal}
        >
          <div
            className={`w-full max-w-lg rounded-2xl border shadow-2xl overflow-hidden ${modalSurfaceClass}`}
            onClick={(e) => e.stopPropagation()}
          >
            <div className="px-5 py-3.5 bg-[#0D2B22] text-[#FAF7F2] border-b border-[#C5A059]/30 flex items-center justify-between">
              <div className="flex items-center gap-2">
                <Keyboard className="w-4 h-4 text-[#F5D77F]" />
                <h3 className="text-sm font-bold">
                  {isEn ? 'Reader Keyboard Shortcuts' : 'Pintasan Keyboard Pembaca'}
                </h3>
              </div>
              <button
                type="button"
                onClick={onCloseShortcutsModal}
                aria-label={isEn ? 'Close shortcuts' : 'Tutup pintasan'}
                className="p-1.5 rounded-lg text-emerald-200 hover:bg-white/10 transition-colors cursor-pointer"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            <div className="p-4 max-h-[70vh] overflow-y-auto grid grid-cols-1 sm:grid-cols-2 gap-2">
              {shortcuts.map((item) => (
                <div
                  key={item.keys}
                  className={`flex items-center justify-between gap-2 px-3 py-2 rounded-xl border text-xs ${subtleCardClass}`}
                >
                  <span className="leading-snug">{isEn ? item.labelEn : item.labelId}</span>
                  <kbd
                    className={`px-2 py-0.5 rounded-md border font-mono text-[10px] font-bold shrink-0 ${kbdClass}`}
                  >
                    {item.keys}
                  </kbd>
                </div>
              ))}
            </div>
          </div>
        </div>
      )}
    </>
  );
}
