import React from 'react';
import { BookOpen, Layers, ShieldCheck } from 'lucide-react';

interface AuthCardLayoutProps {
  children: React.ReactNode;
  rightBadgeText?: string;
  rightTitle?: string;
  rightDescription?: string;
}

export function AuthCardLayout({
  children,
  rightBadgeText = 'Pusat Naskah & E-Book Terkurasi',
  rightTitle = 'Selamat Datang di Maktabah Elektronik',
  rightDescription = 'Akses koleksi pustaka digital, telaah literatur keilmuan, dan simpan bacaan pilihan Anda dalam lingkungan yang tenang dan beradab.'
}: AuthCardLayoutProps) {
  return (
    <div className="min-h-screen bg-[#F5F0E6] flex flex-col items-center justify-center p-3 sm:p-6 md:p-8 selection:bg-[#D9B76A]/30 selection:text-[#174B35]">
      {/* Container Card Besar 2 Panel Mengikuti Komposisi Gambar Referensi */}
      <main className="w-full max-w-4xl bg-white rounded-3xl shadow-xl overflow-hidden border border-[#D9B76A]/20 flex flex-col md:flex-row min-h-[580px]">
        
        {/* Panel Kiri: Formulir Autentikasi */}
        <section aria-label="Formulir Autentikasi" className="w-full md:w-7/12 p-6 sm:p-8 md:p-10 flex flex-col justify-between bg-white">
          <div>
            {/* Header: Logo Arab saja sesuai pedoman merek */}
            <div className="flex items-center space-x-3 mb-6">
              <div className="w-10 h-10 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-md border border-[#D9B76A]/30 shrink-0">
                <BookOpen className="w-5 h-5 text-[#D9B76A]" />
              </div>
              <div>
                <h1 className="font-arabic text-2xl font-bold text-[#174B35] tracking-wide" dir="rtl">
                  مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
                </h1>
                <p className="text-[10px] text-[#594A3B] tracking-wider uppercase font-semibold">
                  Perpustakaan Digital
                </p>
              </div>
            </div>

            {/* Area Formulir Dinamis */}
            {children}
          </div>

          {/* Footer Formulir */}
          <div className="pt-4 mt-6 border-t border-[#F5F0E6] flex items-center justify-between text-[11px] text-[#594A3B]">
            <span>Privat &amp; Terproteksi</span>
            <span>Maktabah Elektronik &copy; 2026</span>
          </div>
        </section>

        {/* Panel Kanan: Latar Hijau Tua dengan Motif Geometris & Aksen Emas */}
        <section aria-label="Dekorasi Maktabah" className="w-full md:w-5/12 bg-[#174B35] p-8 md:p-10 flex flex-col justify-between text-white relative overflow-hidden">
          {/* Ornamen Geometris Abstrak */}
          <div className="absolute -top-14 -right-14 w-44 h-44 rounded-full border border-[#D9B76A]/20 pointer-events-none" />
          <div className="absolute top-1/2 -left-10 w-32 h-32 rounded-full border border-[#D9B76A]/15 pointer-events-none" />
          <div className="absolute -bottom-8 right-8 w-36 h-36 rounded-full border border-[#D9B76A]/20 pointer-events-none" />

          {/* Konten Atas Panel Kanan */}
          <div className="relative z-10">
            <div className="w-11 h-11 rounded-2xl bg-white/10 backdrop-blur-sm border border-[#D9B76A]/30 flex items-center justify-center mb-5">
              <Layers className="w-5 h-5 text-[#D9B76A]" />
            </div>

            <span className="inline-block px-2.5 py-1 rounded-full text-[10px] font-semibold bg-[#D9B76A]/20 text-[#D9B76A] border border-[#D9B76A]/30 mb-3">
              {rightBadgeText}
            </span>

            <h2 className="text-xl font-bold text-white tracking-tight leading-snug mb-2">
              {rightTitle}
            </h2>
            <p className="text-xs text-[#F5F0E6]/80 leading-relaxed">
              {rightDescription}
            </p>
          </div>

          {/* Kartu Ringkasan Keamanan */}
          <div className="relative z-10 my-4 p-3.5 rounded-2xl bg-black/25 backdrop-blur-md border border-[#D9B76A]/20 space-y-2">
            <div className="flex items-center space-x-1.5 text-[#D9B76A]">
              <ShieldCheck className="w-4 h-4 shrink-0" />
              <span className="text-[11px] font-bold">Katalog Terlindung</span>
            </div>
            <p className="text-[11px] text-[#F5F0E6]/90 leading-relaxed">
              Koleksi e-book hanya dapat ditelusuri setelah masuk dengan akun pemustaka atau pustakawan terdaftar.
            </p>
          </div>

          {/* Logo Arab Kaligrafi di Kanan Bawah */}
          <div className="relative z-10 text-right border-t border-white/10 pt-3">
            <p className="font-arabic text-xl font-bold text-[#D9B76A] tracking-wider" dir="rtl">
              مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
            </p>
            <p className="text-[10px] text-white/50">
              Hak Cipta &copy; 2026
            </p>
          </div>
        </section>

      </main>
    </div>
  );
}
