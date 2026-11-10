import React, { useState, useEffect, useRef } from 'react';
import { ShieldCheck, BookOpen, Sparkles, ArrowRight } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

interface BookOpeningTransitionProps {
  role?: 'member' | 'librarian' | null;
  onComplete: () => void;
  durationMs?: number; // Default 10.000 ms (10 detik, sesuai rentang 8-14 detik)
}

export function BookOpeningTransition({
  role = 'member',
  onComplete,
  durationMs = 10000
}: BookOpeningTransitionProps) {
  const { isIndonesian } = useLanguage();
  const [progress, setProgress] = useState(0);
  const [isFadingOut, setIsFadingOut] = useState(false);
  const startTimeRef = useRef<number | null>(null);
  const animFrameRef = useRef<number | null>(null);

  useEffect(() => {
    const animate = (timestamp: number) => {
      if (!startTimeRef.current) startTimeRef.current = timestamp;
      const elapsed = timestamp - startTimeRef.current;
      const currentProgress = Math.min(100, (elapsed / durationMs) * 100);
      setProgress(currentProgress);

      if (currentProgress < 100) {
        animFrameRef.current = requestAnimationFrame(animate);
      } else {
        setIsFadingOut(true);
        setTimeout(() => {
          onComplete();
        }, 500);
      }
    };

    animFrameRef.current = requestAnimationFrame(animate);

    return () => {
      if (animFrameRef.current) {
        cancelAnimationFrame(animFrameRef.current);
      }
    };
  }, [durationMs, onComplete]);

  const handleSkip = () => {
    setIsFadingOut(true);
    setTimeout(() => {
      onComplete();
    }, 200);
  };

  // Hitung sudut rotasi 3D buku dan lembaran halaman berdasarkan progress (0 - 100)
  // Cover mulai membuka dari progress 20% sampai 60%
  const coverAngle = progress < 20 
    ? 0 
    : progress > 60 
      ? -180 
      : -((progress - 20) / 40) * 180;

  // Lembar 1 membuka dari 35% sampai 70%
  const page1Angle = progress < 35 
    ? 0 
    : progress > 70 
      ? -170 
      : -((progress - 35) / 35) * 170;

  // Lembar 2 membuka dari 50% sampai 82%
  const page2Angle = progress < 50 
    ? 0 
    : progress > 82 
      ? -158 
      : -((progress - 50) / 32) * 158;

  // Lembar 3 membuka dari 65% sampai 92%
  const page3Angle = progress < 65 
    ? 0 
    : progress > 92 
      ? -144 
      : -((progress - 65) / 27) * 144;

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
      className={`fixed inset-0 z-50 bg-gradient-to-br from-[#092216] via-[#103D2A] to-[#071910] text-white flex flex-col items-center justify-between p-6 sm:p-10 select-none transition-opacity duration-500 overflow-hidden ${
        isFadingOut ? 'opacity-0 pointer-events-none' : 'opacity-100'
      }`}
    >
      {/* Background Islamic Aura & Golden Motes */}
      <div className="absolute inset-0 pointer-events-none">
        {/* Glow Radial Sentral */}
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[550px] h-[550px] rounded-full bg-[#D9B76A]/10 blur-3xl animate-pulse-glow" />

        {/* Bintang Geometris Rub el Hizb Berputar Lambat */}
        <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[600px] h-[600px] opacity-15">
          <svg viewBox="0 0 200 200" className="w-full h-full animate-spin-arabesque" fill="none" stroke="#D9B76A" strokeWidth="0.6">
            <rect x="45" y="45" width="110" height="110" rx="4" />
            <rect x="45" y="45" width="110" height="110" rx="4" transform="rotate(45 100 100)" />
            <circle cx="100" cy="100" r="40" stroke="#D9B76A" strokeWidth="0.5" strokeDasharray="3 3" />
            <circle cx="100" cy="100" r="75" stroke="#D9B76A" strokeWidth="0.4" />
            <circle cx="100" cy="100" r="92" stroke="#D9B76A" strokeWidth="0.3" strokeDasharray="2 4" />
          </svg>
        </div>

        {/* Partikel Emas Melayang */}
        <div className="absolute top-1/4 left-1/6 w-2 h-2 rounded-full bg-[#D9B76A] animate-pulse-glow" style={{ animationDelay: '0.4s' }} />
        <div className="absolute top-1/3 right-1/5 w-1.5 h-1.5 rounded-full bg-[#D9B76A]/80 animate-pulse-glow" style={{ animationDelay: '1.2s' }} />
        <div className="absolute bottom-1/3 left-1/4 w-2 h-2 rounded-full bg-[#D9B76A]/70 animate-pulse-glow" style={{ animationDelay: '2.1s' }} />
        <div className="absolute bottom-1/4 right-1/6 w-1 h-1 rounded-full bg-[#D9B76A] animate-pulse-glow" style={{ animationDelay: '3.0s' }} />
      </div>

      {/* Header Loading: Logo Arab & Tombol Lewati */}
      <div className="relative z-10 w-full max-w-2xl flex items-center justify-between">
        <div className="flex items-center space-x-3">
          <div className="w-10 h-10 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-lg border border-[#D9B76A]/40">
            <BookOpen className="w-5 h-5 text-[#D9B76A]" />
          </div>
          <div>
            <h1 className="font-arabic text-xl font-bold text-[#D9B76A] tracking-wider" dir="rtl">
              مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
            </h1>
            <p className="text-[10px] text-white/60 tracking-wider uppercase font-semibold">
              Perpustakaan Digital
            </p>
          </div>
        </div>

        <button
          type="button"
          onClick={handleSkip}
          className="text-xs font-semibold text-white/70 hover:text-white px-3 py-1.5 rounded-xl border border-white/20 hover:border-[#D9B76A]/50 bg-black/20 hover:bg-black/40 backdrop-blur-md transition-all flex items-center space-x-1 cursor-pointer"
        >
          <span>{isIndonesian ? 'Lewati & Masuk' : 'Skip & Enter'}</span>
          <ArrowRight className="w-3.5 h-3.5 text-[#D9B76A]" />
        </button>
      </div>

      {/* Bagian Tengah: Animasi Buku 3D Sedang Dibuka */}
      <div className="relative z-20 my-auto flex flex-col items-center justify-center perspective-1400 py-6">
        
        {/* Pancaran Cahaya Emas dari Dalam Buku saat Dibuka */}
        <div 
          className="absolute -top-12 w-80 h-40 bg-gradient-to-t from-[#D9B76A]/30 to-transparent blur-2xl rounded-full transition-opacity duration-700 pointer-events-none"
          style={{ opacity: progress > 30 ? Math.min(1, (progress - 30) / 40) : 0 }}
        />

        {/* Bayangan Kontak di Bawah Buku */}
        <div 
          className="absolute -bottom-8 w-72 sm:w-88 h-10 bg-black/60 blur-xl rounded-full transition-transform duration-500 pointer-events-none"
          style={{
            transform: `scale(${progress > 30 ? 1.25 : 0.95})`
          }}
        />

        {/* Kontainer Utama Buku 3D */}
        <div 
          className="relative w-64 sm:w-76 h-48 sm:h-54 transform-style-3d transition-transform duration-500 ease-out"
          style={{
            transform: 'rotateX(22deg) rotateZ(-2deg)'
          }}
        >
          {/* Cover Belakang Buku (Back Cover Base) */}
          <div 
            className="absolute inset-0 bg-[#0A2619] rounded-r-lg border-r-4 border-y-2 border-[#D9B76A]/30 shadow-2xl transform-style-3d"
            style={{ transform: 'translateZ(-10px)' }}
          />

          {/* Tulang Punggung Buku Tengah (Book Spine) */}
          <div 
            className="absolute left-0 top-0 bottom-0 w-6 bg-gradient-to-r from-[#091F14] via-[#174B35] to-[#0A2619] border-l-2 border-y-2 border-[#D9B76A]/40 rounded-l-md shadow-md z-30"
          >
            <div className="w-full h-full flex flex-col justify-around py-3 items-center opacity-40">
              <div className="w-1 h-3 bg-[#D9B76A]" />
              <div className="w-1 h-3 bg-[#D9B76A]" />
              <div className="w-1 h-3 bg-[#D9B76A]" />
            </div>
          </div>

          {/* Halaman Kanan Dasar (Right Page Bed) */}
          <div 
            className="absolute left-6 inset-y-0 right-0 bg-[#FAF7F0] rounded-r-lg border-y border-r border-[#174B35]/30 p-4 flex flex-col justify-between shadow-inner transform-style-3d"
            style={{
              background: 'linear-gradient(to right, #E8DEC9 0%, #FAF7F0 15%, #FAF7F0 95%, #EDE3D1 100%)'
            }}
          >
            {/* Ornamen Garis Halaman */}
            <div className="absolute inset-2 border border-[#D9B76A]/35 rounded-sm pointer-events-none" />

            <div className="flex items-center justify-between text-[#174B35]/70 text-[8px] font-semibold uppercase tracking-wider">
              <span>{isLibrarian ? 'Maktabah Admin Codex' : 'Maktabah Reader Codex'}</span>
              <span className="font-arabic">ص ٢</span>
            </div>

            {/* Konten Halaman Terbuka Kanan */}
            <div className="my-auto text-center px-1">
              <div className="inline-block p-1 rounded-full bg-[#174B35]/10 border border-[#D9B76A]/40 mb-1">
                <span className="text-[10px] font-arabic text-[#174B35]">۞</span>
              </div>
              <h3 className="font-arabic text-base sm:text-lg font-bold text-[#174B35]" dir="rtl">
                مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
              </h3>
              <p className="text-[9px] text-[#594A3B] font-medium tracking-wide mt-1">
                {isLibrarian ? 'نِظَامُ إِدَارَةِ الْمَكْتَبَةِ' : 'خِزَانَةُ الْعِلْمِ وَالْمَعْرِفَةِ'}
              </p>
            </div>

            <div className="text-[8px] text-[#594A3B]/60 text-center font-mono">
              {isLibrarian ? 'Portal Pustakawan Terverifikasi' : 'Pustaka Terkurasi & Terproteksi'}
            </div>
          </div>

          {/* Lembar Halaman 3 (Page 3 Turning) */}
          <div 
            className="absolute left-6 inset-y-0 right-0 rounded-r-lg p-4 transform-style-3d origin-left-3d transition-transform duration-300 pointer-events-none"
            style={{
              transform: `rotateY(${page3Angle}deg)`,
              background: 'linear-gradient(to left, #EDE4D3 0%, #FAF8F2 90%, #E3D7C1 100%)',
              boxShadow: page3Angle < -10 ? '-4px 2px 10px rgba(0,0,0,0.15)' : 'none'
            }}
          >
            <div className="absolute inset-2 border border-[#D9B76A]/20 rounded-sm" />
          </div>

          {/* Lembar Halaman 2 (Page 2 Turning) */}
          <div 
            className="absolute left-6 inset-y-0 right-0 rounded-r-lg p-4 transform-style-3d origin-left-3d transition-transform duration-300 pointer-events-none"
            style={{
              transform: `rotateY(${page2Angle}deg)`,
              background: 'linear-gradient(to left, #EDE4D3 0%, #FAF8F2 90%, #E3D7C1 100%)',
              boxShadow: page2Angle < -10 ? '-6px 3px 14px rgba(0,0,0,0.2)' : 'none'
            }}
          >
            <div className="absolute inset-2 border border-[#D9B76A]/25 rounded-sm" />
          </div>

          {/* Lembar Halaman 1 (Page 1 Turning) */}
          <div 
            className="absolute left-6 inset-y-0 right-0 rounded-r-lg p-4 transform-style-3d origin-left-3d transition-transform duration-300 pointer-events-none"
            style={{
              transform: `rotateY(${page1Angle}deg)`,
              background: 'linear-gradient(to left, #EAE0CD 0%, #FAF8F2 85%, #DFD2BC 100%)',
              boxShadow: page1Angle < -10 ? '-8px 4px 18px rgba(0,0,0,0.25)' : 'none'
            }}
          >
            <div className="absolute inset-2 border border-[#D9B76A]/30 rounded-sm" />
            <div className="my-auto text-center px-1">
              <p className="font-arabic text-sm font-bold text-[#174B35]" dir="rtl">
                اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ
              </p>
            </div>
          </div>

          {/* Cover Depan Buku 3D yang Membuka (Front Leather Hardcover Opening) */}
          <div 
            className="absolute left-6 inset-y-0 right-0 bg-[#0E3825] rounded-r-lg border-y-2 border-r-4 border-[#D9B76A]/40 p-4 flex flex-col justify-between shadow-2xl transform-style-3d origin-left-3d transition-transform duration-300"
            style={{
              transform: `rotateY(${coverAngle}deg)`,
              background: 'linear-gradient(135deg, #174B35 0%, #0E3825 60%, #071F14 100%)'
            }}
          >
            {/* Bagian Luar Cover (Terlihat saat Buku Tertutup) */}
            <div className={`w-full h-full flex flex-col justify-between items-center text-center p-2 ${coverAngle < -90 ? 'opacity-0' : 'opacity-100'} transition-opacity duration-200`}>
              <div className="w-full flex justify-between items-center text-[#D9B76A]/60 text-[9px]">
                <span className="font-arabic">۞</span>
                <span className="font-arabic">۞</span>
              </div>

              <div className="my-auto space-y-2">
                <div className="w-12 h-12 rounded-2xl bg-black/30 border border-[#D9B76A]/50 mx-auto flex items-center justify-center shadow-md">
                  <BookOpen className="w-6 h-6 text-[#D9B76A]" />
                </div>
                <h2 className="font-arabic text-lg font-bold text-[#D9B76A] tracking-wider" dir="rtl">
                  مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
                </h2>
                <div className="w-16 h-0.5 bg-[#D9B76A]/60 mx-auto rounded-full" />
                <p className="text-[8px] text-[#F5F0E6]/75 uppercase tracking-widest font-semibold">
                  Maktabah Elektronik
                </p>
              </div>

              <div className="w-full flex justify-between items-center text-[#D9B76A]/60 text-[9px]">
                <span className="font-arabic">۞</span>
                <span className="font-arabic">۞</span>
              </div>
            </div>

            {/* Bagian Dalam Cover (Terlihat setelah Membuka > 90 derajat) */}
            <div 
              className={`absolute inset-0 bg-[#FAF7F0] rounded-l-lg border-y-2 border-l-4 border-[#D9B76A]/40 p-4 flex flex-col justify-between ${coverAngle < -90 ? 'opacity-100' : 'opacity-0'} transition-opacity duration-200`}
              style={{ transform: 'rotateY(180deg)' }}
            >
              <div className="absolute inset-2 border border-[#D9B76A]/30 rounded-sm pointer-events-none" />
              <div className="flex items-center justify-between text-[#174B35]/70 text-[8px] font-semibold uppercase tracking-wider">
                <span className="font-arabic">ص ١</span>
                <span>Al-Fatihah • Mukaddimah</span>
              </div>
              <div className="my-auto text-center px-1">
                <p className="font-arabic text-sm sm:text-base font-bold text-[#174B35] leading-relaxed" dir="rtl">
                  اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ
                </p>
                <p className="text-[8px] text-[#594A3B] italic mt-1 leading-tight">
                  &ldquo;Bacalah dengan nama Tuhanmu yang menciptakan.&rdquo;
                </p>
              </div>
              <div className="text-[8px] text-[#594A3B]/60 text-center font-mono">
                {isLibrarian ? 'Hak Akses Administrator Aktif' : 'Hak Baca Pemustaka Aktif'}
              </div>
            </div>
          </div>
        </div>
      </div>

      {/* Bagian Bawah: Progress Bar & Status Loading Real-Time */}
      <div className="relative z-10 w-full max-w-md space-y-3 text-center">
        {/* Role Badge Indicator */}
        <div className="inline-flex items-center space-x-2 px-3 py-1 rounded-full bg-[#174B35]/60 border border-[#D9B76A]/30 text-xs text-[#D9B76A] backdrop-blur-md shadow-xs">
          {isLibrarian ? (
            <>
              <ShieldCheck className="w-3.5 h-3.5 text-[#D9B76A]" />
              <span className="font-semibold">{isIndonesian ? 'Akun Pustakawan (Librarian)' : 'Librarian Station'}</span>
            </>
          ) : (
            <>
              <Sparkles className="w-3.5 h-3.5 text-[#D9B76A]" />
              <span className="font-semibold">{isIndonesian ? 'Akun Pemustaka (Member)' : 'Member Study Space'}</span>
            </>
          )}
        </div>

        {/* Teks Deskripsi Tahapan Loading */}
        <p className="text-xs sm:text-sm font-medium text-white/90 min-h-[20px] transition-all duration-300">
          {getStageMessage()}
        </p>

        {/* Progress Bar Track */}
        <div className="w-full bg-white/10 rounded-full h-2 p-0.5 border border-[#D9B76A]/25 overflow-hidden backdrop-blur-sm">
          <div 
            className="h-full bg-gradient-to-r from-[#D9B76A] via-[#F4E3B2] to-[#D9B76A] rounded-full transition-all duration-100 ease-out shadow-sm relative overflow-hidden"
            style={{ width: `${progress}%` }}
          >
            {/* Shimmer menyapu di atas progress bar */}
            <div className="absolute inset-0 w-full h-full bg-gradient-to-r from-transparent via-white/40 to-transparent animate-shimmer" />
          </div>
        </div>

        {/* Persentase Numerik & Estimasi Waktu */}
        <div className="flex items-center justify-between text-[11px] text-white/60 font-mono px-1">
          <span>{Math.round(progress)}%</span>
          <span>{Math.max(0, Math.ceil((durationMs * (1 - progress / 100)) / 1000))}s</span>
        </div>
      </div>
    </div>
  );
}
