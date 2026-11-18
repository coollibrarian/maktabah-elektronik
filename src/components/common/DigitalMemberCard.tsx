import React, { useEffect, useState } from 'react';
import { BookOpen, Check, ShieldCheck } from 'lucide-react';
import { formatMemberNumber, generateMemberQrCode } from '../../services/memberCardService';
import { Profile } from '../../types/database';
import { useLanguage } from '../../contexts/LanguageContext';
import { MaktabahLogo } from './MaktabahLogo';
import {
  ensurePreloadedAvatarUrl,
  getSyncCachedAvatarUrl,
  isImagePreloaded
} from '../../lib/mediaPreloadCache';

interface DigitalMemberCardProps {
  profile: Profile | null;
  cardId?: string;
  className?: string;
}

export function DigitalMemberCard({ profile, cardId = 'digital-member-card', className = '' }: DigitalMemberCardProps) {
  const { language } = useLanguage();
  const isEn = language === 'en';
  const [qrDataUrl, setQrDataUrl] = useState<string>('');
  const [avatarUrl, setAvatarUrl] = useState<string | null>(() => {
    const cached = getSyncCachedAvatarUrl(profile?.avatar_path);
    return cached && isImagePreloaded(cached) ? cached : null;
  });

  const memberNumber = formatMemberNumber({
    role: profile?.role,
    createdAt: profile?.created_at,
    id: profile?.id
  });

  const displayName = profile?.display_name || (isEn ? 'Library Member' : 'Anggota Maktabah');
  const email = profile?.email || 'anggota@maktabah.id';
  const isLibrarian = profile?.role === 'librarian';

  // Generate QR Code data
  useEffect(() => {
    let isMounted = true;
    generateMemberQrCode({
      memberNumber,
      name: displayName,
      email,
      role: isLibrarian ? (isEn ? 'Librarian' : 'Pustakawan') : (isEn ? 'Member' : 'Pemustaka')
    }).then((url) => {
      if (isMounted) setQrDataUrl(url);
    });

    return () => {
      isMounted = false;
    };
  }, [memberNumber, displayName, email, isLibrarian, isEn]);

  // Load avatar via RAM preloaded blob cache if available
  useEffect(() => {
    let isMounted = true;
    if (!profile?.avatar_path) {
      setAvatarUrl(null);
      return;
    }

    const cached = getSyncCachedAvatarUrl(profile.avatar_path);
    if (cached && isImagePreloaded(cached)) {
      setAvatarUrl(cached);
      return;
    }

    ensurePreloadedAvatarUrl(profile.avatar_path)
      .then((url) => {
        if (isMounted) {
          setAvatarUrl(url);
        }
      })
      .catch(() => {
        if (isMounted) setAvatarUrl(null);
      });

    return () => {
      isMounted = false;
    };
  }, [profile?.avatar_path]);

  return (
    <div
      id={cardId}
      className={`relative w-full max-w-[580px] aspect-[1.58/1] rounded-[24px] md:rounded-[28px] overflow-hidden shadow-2xl border border-[#2EAF90]/40 bg-[#FAF7F0] select-none flex flex-col justify-between text-[#0D3222] ${className}`}
      style={{
        boxShadow: '0 20px 40px -15px rgba(13, 50, 34, 0.25), 0 0 0 1px rgba(46, 175, 144, 0.3)'
      }}
    >
      {/* ============================================================== */}
      {/* 1. HEADER BANNER: Deep Forest Green + Vibrant Mint + Logo 3D   */}
      {/* ============================================================== */}
      <div className="relative bg-[#0D3222] px-4 md:px-6 py-2 md:py-3 text-white z-10 shrink-0 overflow-hidden">
        {/* Islamic Geometric Overlay Pattern (Subtle) */}
        <div 
          className="absolute inset-0 opacity-10 pointer-events-none"
          style={{
            backgroundImage: `radial-gradient(circle at 10px 10px, #2EAF90 1.5px, transparent 1.5px),
                              radial-gradient(circle at 25px 25px, #2EAF90 1.5px, transparent 1.5px)`,
            backgroundSize: '30px 30px'
          }}
        />

        <div className="relative flex items-center justify-between">
          {/* Sisi Kiri: Logo 3D Resmi Maktabah Elektronik (Tanpa Bungkus Kotak, Lebih Besar) */}
          <div className="flex items-center min-w-0">
            <MaktabahLogo
              size="sm"
              imageClassName="h-11 md:h-14 w-auto"
              interactive={false}
            />
          </div>

          {/* Sisi Kanan: Kartu Anggota Perpustakaan Digital */}
          <div className="flex items-center space-x-2 md:space-x-2.5 shrink-0 pl-2">
            <div className="h-5 md:h-6 w-[1.5px] bg-[#2EAF90]/50 shrink-0" />
            <div className="text-right">
              <div 
                className="text-[10.5px] md:text-xs font-black tracking-wider text-white uppercase leading-none"
                style={{ lineHeight: '1.2' }}
              >
                {isEn ? 'MEMBERSHIP CARD' : 'KARTU ANGGOTA'}
              </div>
              <div 
                className="text-[8px] md:text-[9.5px] font-bold tracking-widest text-[#2EAF90] uppercase mt-0.5 leading-none"
                style={{ lineHeight: '1.2' }}
              >
                {isEn ? 'DIGITAL LIBRARY' : 'PERPUSTAKAAN DIGITAL'}
              </div>
            </div>
          </div>
        </div>

        {/* Pita Vibrant Mint Penghubung Header */}
        <div className="absolute -bottom-[2px] left-0 right-0 h-[3px] bg-gradient-to-r from-[#166554] via-[#2EAF90] to-[#166554]" />
      </div>

      {/* ============================================================== */}
      {/* 2. BODY KARTU: Foto + Identitas Lengkap + QR Code               */}
      {/* ============================================================== */}
      <div className="relative flex-1 px-4 md:px-6 py-2 md:py-2.5 flex items-center justify-between gap-3 md:gap-4 overflow-hidden bg-gradient-to-br from-[#FAF7F0] via-[#FAF7F0] to-[#EFF7F4]">
        {/* Watermark Faint Open Book di Tengah Kartu */}
        <div className="absolute inset-0 flex items-center justify-center opacity-[0.045] pointer-events-none">
          <BookOpen className="w-64 h-64 text-[#166554]" />
        </div>

        {/* Bagian A: Foto / Avatar Anggota */}
        <div className="relative shrink-0 z-10">
          <div className="w-[82px] h-[98px] md:w-[104px] md:h-[124px] rounded-2xl md:rounded-[22px] overflow-hidden border-2 border-[#2EAF90] shadow-md bg-gradient-to-b from-[#166554] to-[#0D3222] flex items-center justify-center relative group">
            {avatarUrl ? (
              <img
                src={avatarUrl}
                alt={displayName}
                crossOrigin={avatarUrl.startsWith('blob:') ? undefined : 'anonymous'}
                loading="eager"
                decoding={isImagePreloaded(avatarUrl) ? 'sync' : 'async'}
                className="w-full h-full object-cover"
              />
            ) : (
              <div className="w-full h-full flex flex-col items-center justify-center p-2 text-center text-[#2EAF90] bg-gradient-to-b from-[#166554] to-[#0D3222]">
                {/* 3D-styled Avatar Illustration Avatar Fallback */}
                <div className="w-12 h-12 md:w-16 md:h-16 rounded-full bg-[#2EAF90]/20 border border-[#2EAF90] flex items-center justify-center text-[#FAF7F0] font-bold text-lg md:text-2xl shadow-inner mb-1">
                  {displayName.charAt(0).toUpperCase()}
                </div>
                <span className="text-[8px] md:text-[9px] font-semibold text-[#2EAF90] uppercase tracking-wider">
                  {isLibrarian ? (isEn ? 'Librarian' : 'Pustakawan') : (isEn ? 'Member' : 'Pemustaka')}
                </span>
              </div>
            )}

            {/* Badge Pin Kecil di Sudut Foto */}
            <div className="absolute bottom-1 right-1 w-5 h-5 rounded-md bg-[#0D3222] border border-[#2EAF90] flex items-center justify-center text-[#2EAF90] shadow-sm">
              <ShieldCheck className="w-3 h-3" />
            </div>
          </div>
        </div>

        {/* Bagian B: Identitas Anggota (Nama, No. Anggota, Email) */}
        <div className="flex-1 min-w-0 z-10 space-y-1 md:space-y-1.5 py-0.5">
          {/* Field 1: Nama Anggota */}
          <div>
            <div className="text-[9px] md:text-[10px] font-bold text-[#166554] leading-none mb-0.5 uppercase tracking-wide">
              {isEn ? 'Member Name' : 'Nama Anggota'}
            </div>
            <div 
              className="text-sm md:text-base font-extrabold text-[#0D3222] leading-snug pb-0.5"
              style={{
                color: '#0D3222',
                letterSpacing: 'normal',
                wordBreak: 'break-word'
              }}
            >
              {displayName}
            </div>
            {/* Garis Pembatas Vibrant Mint Halus dengan Jarak Aman */}
            <div className="h-[1.5px] bg-gradient-to-r from-[#2EAF90] via-[#2EAF90]/40 to-transparent mt-1.5 mb-1.5" />
          </div>

          {/* Field 2: No. Anggota (ME-YYYYMMDD-NNN atau ME-LIB-NNN) */}
          <div>
            <div className="text-[9px] md:text-[10px] font-bold text-[#166554] leading-none mb-0.5 uppercase tracking-wide">
              {isEn ? 'Member ID' : 'No. Anggota'}
            </div>
            <div 
              className="text-xs md:text-sm font-extrabold font-mono text-[#166554]"
              style={{
                color: '#166554',
                letterSpacing: '0.04em',
                lineHeight: '1.2'
              }}
            >
              {memberNumber}
            </div>
          </div>

          {/* Field 3: Email */}
          <div>
            <div className="text-[9px] md:text-[10px] font-bold text-[#166554] leading-none mb-0.5 uppercase tracking-wide">
              Email
            </div>
            <div 
              className="text-[10px] md:text-[11.5px] font-medium text-[#2E5244] font-sans"
              style={{
                color: '#2E5244',
                letterSpacing: 'normal',
                lineHeight: '1.25',
                wordBreak: 'break-all'
              }}
            >
              {email}
            </div>
          </div>
        </div>

        {/* Bagian C: QR Code & Status Aktif */}
        <div className="relative shrink-0 z-10 flex flex-col items-center pl-2 md:pl-3 border-l border-[#2EAF90]/40">
          {/* QR Code Container */}
          <div className="w-[72px] h-[72px] md:w-[90px] md:h-[90px] p-1 md:p-1.5 bg-white rounded-xl md:rounded-2xl border border-[#2EAF90]/50 shadow-sm flex items-center justify-center">
            {qrDataUrl ? (
              <img
                src={qrDataUrl}
                alt="QR Verifikasi Anggota"
                className="w-full h-full object-contain"
              />
            ) : (
              <div className="w-full h-full bg-gray-100 animate-pulse rounded-lg" />
            )}
          </div>

          {/* Status Badge: Aktif */}
          <div className="mt-1.5 md:mt-2 px-2.5 py-0.5 md:py-1 rounded-full bg-[#0D3222] text-white text-[9px] md:text-[10.5px] font-bold flex items-center space-x-1 shadow-sm border border-[#2EAF90]/30">
            <Check className="w-2.5 h-2.5 md:w-3 md:h-3 text-[#2EAF90] stroke-[3]" />
            <span>{isEn ? 'Active' : 'Aktif'}</span>
          </div>
        </div>
      </div>

      {/* ============================================================== */}
      {/* 3. FOOTER BANNER: Pita Gelombang + Motto + Siluet Buku       */}
      {/* ============================================================== */}
      <div className="relative bg-[#0D3222] px-4 md:px-6 py-2 md:py-2.5 text-white z-10 shrink-0 overflow-hidden">
        {/* Pita Vibrant Mint Penghubung Footer */}
        <div className="absolute top-0 left-0 right-0 h-[2.5px] bg-gradient-to-r from-[#166554] via-[#2EAF90] to-[#166554]" />

        <div className="relative flex items-center justify-between">
          {/* Sisi Kiri: Ikon Buku & Motto */}
          <div className="flex items-center space-x-2">
            <BookOpen className="w-3.5 h-3.5 md:w-4 md:h-4 text-[#2EAF90]" />
            <span 
              className="text-[10px] md:text-xs font-serif italic text-[#2EAF90]"
              style={{ letterSpacing: 'normal', lineHeight: '1.2' }}
            >
              {isEn ? 'Reading Today, Building Tomorrow' : 'Membaca Hari Ini, Membangun Masa Depan'}
            </span>
          </div>

          {/* Sisi Kanan: Siluet Buku-Buku di Rak */}
          <div className="hidden sm:flex items-end space-x-1 opacity-40">
            <div className="w-1 h-3.5 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1.5 h-4 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1 h-3 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1 h-4.5 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1 h-3.5 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1.5 h-4 bg-[#2EAF90] rounded-t-xs" />
            <div className="w-1 h-3 bg-[#2EAF90] rounded-t-xs" />
          </div>
        </div>
      </div>
    </div>
  );
}

