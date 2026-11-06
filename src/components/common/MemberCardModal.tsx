import React, { useState, useRef } from 'react';
import { 
  X, 
  Download, 
  Copy, 
  Check, 
  CreditCard, 
  ShieldCheck, 
  Loader2,
  Sparkles
} from 'lucide-react';
import { Profile } from '../../types/database';
import { DigitalMemberCard } from './DigitalMemberCard';
import { formatMemberNumber, downloadCardImage } from '../../services/memberCardService';

interface MemberCardModalProps {
  isOpen: boolean;
  onClose: () => void;
  profile: Profile | null;
}

export function MemberCardModal({ isOpen, onClose, profile }: MemberCardModalProps) {
  const [isDownloading, setIsDownloading] = useState(false);
  const [copied, setCopied] = useState(false);
  const cardRef = useRef<HTMLDivElement>(null);

  if (!isOpen || !profile) return null;

  const memberNumber = formatMemberNumber({
    role: profile.role,
    createdAt: profile.created_at,
    id: profile.id
  });

  const isLibrarian = profile.role === 'librarian';

  const handleCopyNumber = () => {
    navigator.clipboard.writeText(memberNumber);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  const handleDownload = async () => {
    const readyState = typeof window !== 'undefined' ? window.document.readyState : 'unknown';
    const elementById = document.getElementById('digital-member-card-render');
    const cardEl = elementById || cardRef.current;

    console.log('[MemberCardModal] Verifikasi elemen target unduh PNG:', {
      documentReadyState: readyState,
      isDomReady: readyState === 'complete' || readyState === 'interactive',
      cardElementById: elementById,
      cardElementByRef: cardRef.current,
      resolvedTargetElement: cardEl,
      foundInDOM: Boolean(elementById),
      foundInRef: Boolean(cardRef.current)
    });

    if (!cardEl) {
      console.error('[MemberCardModal] ERROR KRITIS: Elemen target #digital-member-card-render tidak ditemukan di DOM saat unduh!');
      return;
    }

    setIsDownloading(true);
    try {
      const filename = `kartu-${isLibrarian ? 'pustakawan' : 'pemustaka'}-${memberNumber.toLowerCase()}.png`;
      await downloadCardImage(cardEl, filename);
    } finally {
      setIsDownloading(false);
    }
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-3 sm:p-4 bg-black/60 backdrop-blur-sm animate-in fade-in duration-200">
      {/* Container Modal */}
      <div className="relative w-full max-w-2xl bg-white rounded-3xl shadow-2xl border border-[#D9B76A]/30 overflow-hidden flex flex-col max-h-[92vh]">
        {/* Header Modal */}
        <div className="px-5 py-4 bg-gradient-to-r from-[#174B35] to-[#0E3825] text-white flex items-center justify-between border-b border-[#D9B76A]/40 shrink-0">
          <div className="flex items-center space-x-2.5">
            <div className="w-8 h-8 rounded-xl bg-[#D9B76A]/20 border border-[#D9B76A] flex items-center justify-center text-[#D9B76A]">
              <CreditCard className="w-4 h-4" />
            </div>
            <div>
              <h3 className="font-bold text-sm sm:text-base text-white flex items-center space-x-1.5">
                <span>Kartu Anggota Digital Resmi</span>
                <Sparkles className="w-3.5 h-3.5 text-[#D9B76A]" />
              </h3>
              <p className="text-[11px] text-[#E5C378]">
                {isLibrarian ? 'Identitas Resmi Pustakawan Maktabah' : 'Identitas Resmi Pemustaka Terdaftar'}
              </p>
            </div>
          </div>

          <button
            onClick={onClose}
            className="p-1.5 rounded-xl text-white/70 hover:text-white hover:bg-white/10 transition-colors"
            title="Tutup Modal"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Body Modal: Area Pratinjau Kartu Interaktif */}
        <div className="p-4 sm:p-6 overflow-y-auto space-y-5 bg-[#FAF7F2]">
          {/* Bar Info Nomor & Salin Cepat */}
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2.5 p-3.5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-xs">
            <div className="flex items-center space-x-2.5">
              <span className="text-xs font-semibold text-[#594A3B]">No. Anggota:</span>
              <span className="font-mono font-bold text-sm text-[#174B35] bg-[#174B35]/10 px-2.5 py-0.5 rounded-lg border border-[#174B35]/20">
                {memberNumber}
              </span>
            </div>

            <button
              onClick={handleCopyNumber}
              className="py-1.5 px-3 rounded-xl bg-gray-100 hover:bg-[#174B35]/10 text-[#174B35] text-xs font-semibold flex items-center justify-center space-x-1.5 transition-all self-start sm:self-auto border border-gray-200"
            >
              {copied ? <Check className="w-3.5 h-3.5 text-emerald-600" /> : <Copy className="w-3.5 h-3.5" />}
              <span>{copied ? 'Tersalin!' : 'Salin Nomor'}</span>
            </button>
          </div>

          {/* Kartu Fisik Preview Container */}
          <div ref={cardRef} className="flex justify-center py-2 px-1">
            <DigitalMemberCard
              profile={profile}
              cardId="digital-member-card-render"
              className="transform hover:scale-[1.01] transition-transform duration-300"
            />
          </div>

          {/* Petunjuk Cetak & Legalitas */}
          <div className="p-3.5 rounded-2xl bg-white border border-gray-200/80 text-[11px] text-[#594A3B] space-y-1.5">
            <div className="flex items-center space-x-1.5 font-bold text-[#174B35]">
              <ShieldCheck className="w-4 h-4 text-[#D9B76A]" />
              <span>Ketentuan &amp; Hak Akses Perpustakaan:</span>
            </div>
            <ul className="list-disc list-inside space-y-0.5 pl-1 text-[11px] leading-relaxed text-gray-600">
              <li>Kartu ini adalah identitas resmi anggota digital <strong>Maktabah Elektronik</strong>.</li>
              <li>QR Code memuat data otentikasi status aktif dan dapat dipindai untuk verifikasi.</li>
              <li>Gunakan tombol <strong>Unduh Gambar (PNG)</strong> untuk menyimpan Kartu Anggota Digital di perangkat Anda.</li>
            </ul>
          </div>
        </div>

        {/* Footer Aksi Modal: Unduh PNG & Tutup */}
        <div className="px-5 py-3.5 bg-white border-t border-gray-200 flex items-center justify-between gap-3 shrink-0">
          <button
            type="button"
            onClick={onClose}
            className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-gray-600 hover:bg-gray-50 transition-colors"
          >
            Tutup
          </button>

          <button
            type="button"
            disabled={isDownloading}
            onClick={handleDownload}
            className="py-2.5 px-5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-bold flex items-center space-x-2 transition-all shadow-md disabled:opacity-50"
          >
            {isDownloading ? (
              <>
                <Loader2 className="w-4 h-4 animate-spin text-[#D9B76A]" />
                <span>Menyiapkan PNG...</span>
              </>
            ) : (
              <>
                <Download className="w-4 h-4 text-[#D9B76A]" />
                <span>Unduh Gambar (PNG)</span>
              </>
            )}
          </button>
        </div>
      </div>
    </div>
  );
}

