import React, { useState } from 'react';
import { Download, Smartphone, Share, PlusSquare, X, CheckCircle2 } from 'lucide-react';
import { usePWAInstall } from '../../hooks/usePWAInstall';
import { useLanguage } from '../../contexts/LanguageContext';

interface PWAInstallButtonProps {
  variant?: 'sidebar-light' | 'sidebar-dark' | 'card' | 'compact';
  className?: string;
}

export const PWAInstallButton: React.FC<PWAInstallButtonProps> = ({
  variant = 'sidebar-light',
  className = '',
}) => {
  const { isInstallable, isInstalled, isIOS, install } = usePWAInstall();
  const { isIndonesian } = useLanguage();
  const [showGuideModal, setShowGuideModal] = useState(false);

  // Sembunyikan otomatis apabila aplikasi sudah dijalankan sebagai PWA terinstal (standalone)
  if (isInstalled) {
    if (variant === 'card') {
      return (
        <div className={`flex items-center space-x-2 px-3 py-2 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs font-semibold ${className}`}>
          <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
          <span>
            {isIndonesian
              ? 'Aplikasi Maktabah Elektronik telah terinstal di perangkat ini'
              : 'Maktabah Elektronik is installed on this device'}
          </span>
        </div>
      );
    }
    return null;
  }

  const handleTrigger = async () => {
    if (isInstallable) {
      await install();
    } else {
      setShowGuideModal(true);
    }
  };

  const buttonBaseClass =
    variant === 'sidebar-dark'
      ? 'w-full py-2 px-3 rounded-xl bg-white/5 hover:bg-white/10 text-[11px] font-medium text-[#FAF7F0] border border-white/10 flex items-center justify-center space-x-1.5 transition-colors duration-150 cursor-pointer'
      : variant === 'card'
      ? 'py-2 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-2 transition-colors duration-150 cursor-pointer border border-[#2EAF90]/25'
      : variant === 'compact'
      ? 'py-1 px-2.5 rounded-lg bg-[#166554]/8 hover:bg-[#166554] text-[#166554] hover:text-white text-[11px] font-medium border border-[#166554]/20 flex items-center space-x-1.5 transition-colors duration-150 cursor-pointer'
      : 'w-full py-2 px-3 rounded-xl bg-[#FAF7F0] hover:bg-[#166554] text-[#166554] hover:text-white text-[11px] font-semibold border border-[#2EAF90]/25 flex items-center justify-center space-x-1.5 transition-colors duration-150 cursor-pointer';

  return (
    <>
      <button
        type="button"
        onClick={handleTrigger}
        className={`${buttonBaseClass} ${className}`}
        title={
          isIndonesian
            ? 'Instal aplikasi Maktabah Elektronik ke layar utama / desktop'
            : 'Install Maktabah Elektronik app to home screen / desktop'
        }
      >
        <Download className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
        <span>
          {isIOS
            ? isIndonesian
              ? 'Instal di iOS / iPhone'
              : 'Install on iOS'
            : isIndonesian
            ? 'Instal Aplikasi (PWA)'
            : 'Install App (PWA)'}
        </span>
      </button>

      {showGuideModal && (
        <div
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4"
          onClick={() => setShowGuideModal(false)}
        >
          <div
            className="w-full max-w-md rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/30 p-5 sm:p-6 shadow-lg text-[#0D3222] space-y-4"
            onClick={(e) => e.stopPropagation()}
          >
            <div className="flex items-start justify-between gap-3">
              <div className="flex items-center space-x-3">
                <div className="w-9 h-9 rounded-xl bg-[#166554] text-[#2EAF90] flex items-center justify-center shrink-0">
                  <Smartphone className="w-4 h-4" />
                </div>
                <div>
                  <h3 className="text-sm sm:text-base font-bold text-[#0D3222]">
                    {isIndonesian
                      ? 'Instal Maktabah Elektronik (PWA)'
                      : 'Install Maktabah Elektronik (PWA)'}
                  </h3>
                  <p className="text-xs text-[#2E5244]">
                    {isIndonesian
                      ? 'Akses cepat dari layar utama ponsel atau desktop Anda'
                      : 'Quick access from your mobile home screen or desktop'}
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setShowGuideModal(false)}
                className="p-1.5 rounded-lg bg-white hover:bg-gray-100 text-[#2E5244] border border-gray-200 transition-colors cursor-pointer"
                aria-label={isIndonesian ? 'Tutup' : 'Close'}
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            {isIOS ? (
              <div className="p-4 rounded-xl bg-white border border-[#2EAF90]/20 space-y-2.5 text-xs text-[#2E5244]">
                <p className="font-semibold text-[#0D3222]">
                  {isIndonesian ? 'Panduan Instalasi di Safari (iPhone / iPad):' : 'Installation Guide for Safari (iPhone / iPad):'}
                </p>
                <div className="flex items-center space-x-2.5">
                  <Share className="w-4 h-4 text-[#166554] shrink-0" />
                  <span>
                    {isIndonesian ? (
                      <>1. Ketuk tombol <strong>Bagikan (Share)</strong> di bilah navigasi Safari.</>
                    ) : (
                      <>1. Tap the <strong>Share</strong> button in the Safari toolbar.</>
                    )}
                  </span>
                </div>
                <div className="flex items-center space-x-2.5">
                  <PlusSquare className="w-4 h-4 text-[#166554] shrink-0" />
                  <span>
                    {isIndonesian ? (
                      <>2. Gulir ke bawah lalu pilih <strong>Tambahkan ke Layar Utama (Add to Home Screen)</strong>.</>
                    ) : (
                      <>2. Scroll down and tap <strong>Add to Home Screen</strong>.</>
                    )}
                  </span>
                </div>
              </div>
            ) : (
              <div className="p-4 rounded-xl bg-white border border-[#2EAF90]/20 space-y-2 text-xs text-[#2E5244]">
                <p className="font-semibold text-[#0D3222]">
                  {isIndonesian
                    ? 'Panduan Instalasi di Browser Desktop / Android:'
                    : 'Installation Guide for Desktop / Android Browser:'}
                </p>
                <p className="leading-relaxed">
                  {isIndonesian
                    ? '1. Buka halaman aplikasi di tab browser penuh (bukan di dalam jendela pratinjau iframe).'
                    : '1. Open the application in a full browser tab (outside the preview iframe).'}
                </p>
                <p className="leading-relaxed">
                  {isIndonesian
                    ? '2. Klik ikon "Instal Maktabah Elektronik" di bilah alamat (address bar) Chrome/Edge, atau pilih menu browser (⋮) → "Instal aplikasi" / "Tambahkan ke Layar Utama".'
                    : '2. Click the "Install Maktabah Elektronik" icon in the Chrome/Edge address bar, or open the browser menu (⋮) → "Install app" / "Add to Home screen".'}
                </p>
              </div>
            )}

            <button
              type="button"
              onClick={() => setShowGuideModal(false)}
              className="w-full py-2.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold transition-colors duration-150 cursor-pointer"
            >
              {isIndonesian ? 'Mengerti' : 'Got It'}
            </button>
          </div>
        </div>
      )}
    </>
  );
};
