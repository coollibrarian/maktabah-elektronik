import React, { useState } from 'react';
import { BookOpen, ShieldCheck, AlertTriangle, CheckCircle, ChevronDown, ChevronUp } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

interface DashboardGuideProps {
  defaultOpen?: boolean;
}

export function DashboardGuide({ defaultOpen = false }: DashboardGuideProps = {}) {
  const { isIndonesian } = useLanguage();
  const [isOpen, setIsOpen] = useState(defaultOpen);

  return (
    <div className="relative overflow-hidden bg-gradient-to-br from-[#0F3A28] via-[#0D3222] to-[#082116] rounded-2xl p-3 sm:p-4 lg:p-5 text-white border border-[#2EAF90]/35 shadow-[0_14px_28px_-12px_rgba(13,50,34,0.45),0_4px_0_0_#071E14,inset_0_1px_0_0_rgba(255,255,255,0.14)] transition-all duration-300 hover:border-[#2EAF90]/55 hover:shadow-[0_18px_34px_-12px_rgba(13,50,34,0.55),0_5px_0_0_#071E14,inset_0_1px_0_0_rgba(255,255,255,0.2)] space-y-2.5 sm:space-y-3 group">
      {/* Subtle 3D Ambient Top Rim Light */}
      <div
        aria-hidden="true"
        className="pointer-events-none absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-[#2EAF90]/60 to-transparent"
      />

      {/* Header Guide */}
      <div
        className="relative flex items-center justify-between cursor-pointer select-none"
        onClick={() => setIsOpen(!isOpen)}
      >
        <div className="flex items-center space-x-3">
          <div className="w-9 h-9 rounded-xl bg-gradient-to-b from-[#1A7460]/80 to-[#11483B]/90 border border-[#2EAF90]/45 shadow-[0_3px_0_0_rgba(7,30,20,0.65),inset_0_1px_0_0_rgba(255,255,255,0.2)] flex items-center justify-center text-[#2EAF90] shrink-0 transition-transform duration-200 group-hover:-translate-y-0.5 motion-reduce:transform-none">
            <ShieldCheck className="w-5 h-5 drop-shadow-xs" />
          </div>
          <div>
            <div className="flex items-center space-x-2 flex-wrap gap-y-1">
              <h3 className="text-sm sm:text-base font-bold font-serif tracking-tight text-white">
                {isIndonesian ? 'Panduan Keamanan & Operasional Pustakawan' : 'Librarian Operational & Security Guide'}
              </h3>
              <span className="px-2 py-0.5 rounded-md bg-gradient-to-b from-[#36C1A0] to-[#269B7E] text-[#0B2D1F] font-mono text-[9px] font-extrabold uppercase shadow-[0_2px_0_0_#135446,inset_0_1px_0_0_rgba(255,255,255,0.45)]">
                SOP Maktabah
              </span>
            </div>
            <p className="text-[11px] text-amber-200/85 leading-tight mt-0.5">
              {isIndonesian ? 'Standar pengelolaan katalog, verifikasi DDC, dan tindakan administratif secara aman.' : 'Standard for safe catalog management, DDC verification, and admin actions.'}
            </p>
          </div>
        </div>

        <button
          type="button"
          aria-expanded={isOpen}
          className="p-1.5 rounded-xl bg-white/10 hover:bg-white/20 text-[#2EAF90] transition-all duration-150 cursor-pointer border border-white/15 shrink-0 shadow-[0_2px_0_0_rgba(7,30,20,0.6),inset_0_1px_0_0_rgba(255,255,255,0.16)] active:translate-y-0.5 active:shadow-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
          aria-label={
            isOpen
              ? isIndonesian
                ? 'Sembunyikan Panduan'
                : 'Hide Guide'
              : isIndonesian
              ? 'Tampilkan Panduan'
              : 'Show Guide'
          }
        >
          {isOpen ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
        </button>
      </div>

      {/* Konten Panduan (Collapsible) */}
      {isOpen && (
        <div className="pt-3 border-t border-white/15 space-y-3 text-xs text-white/85 animate-slide-smooth">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
            {/* Kolom 1: Pengelolaan Katalog Buku */}
            <div className="p-3 rounded-xl bg-black/25 border border-[#2EAF90]/25 shadow-[inset_0_2px_6px_rgba(0,0,0,0.32),0_1px_0_rgba(255,255,255,0.06)] hover:border-[#2EAF90]/45 transition-colors space-y-2">
              <div className="flex items-center space-x-2 text-[#2EAF90] font-bold">
                <BookOpen className="w-4 h-4 shrink-0" />
                <span>
                  {isIndonesian ? '1. Pengelolaan & Publikasi Buku' : '1. Book Management & Publishing'}
                </span>
              </div>
              {isIndonesian ? (
                <ul className="space-y-1.5 text-[11px] text-white/80 list-disc list-inside leading-relaxed">
                  <li><strong className="text-white">Status Draft:</strong> Gunakan saat menambah naskah baru yang berkas PDF atau cover-nya belum lengkap. Buku draft tidak dapat dibaca oleh member.</li>
                  <li><strong className="text-white">Status Published:</strong> Pastikan metadata wajib, kategori, dan file PDF privat terunggah dengan sukses sebelum mempublikasikan buku ke katalog pemustaka.</li>
                  <li><strong className="text-white">Soft Delete / Arsip:</strong> Alih-alih menghapus langsung, arsipkan buku terlebih dahulu untuk memulihkannya sewaktu-waktu.</li>
                  <li><strong className="text-white">Hapus Permanen:</strong> Tindakan destruktif yang menghapus metadata, file storage, dan membersihkan relasi pemustaka. Gunakan dengan penuh kehati-hatian.</li>
                </ul>
              ) : (
                <ul className="space-y-1.5 text-[11px] text-white/80 list-disc list-inside leading-relaxed">
                  <li><strong className="text-white">Draft Status:</strong> Use when adding new manuscripts whose PDF or cover files are not yet complete. Draft books are hidden from members.</li>
                  <li><strong className="text-white">Published Status:</strong> Ensure required metadata, category, and private PDF files are uploaded successfully before publishing to the member catalog.</li>
                  <li><strong className="text-white">Soft Delete / Archive:</strong> Archive books instead of deleting directly so they can be restored anytime.</li>
                  <li><strong className="text-white">Permanent Delete:</strong> A destructive action that removes metadata, storage files, and member relations. Use with extreme care.</li>
                </ul>
              )}
            </div>

            {/* Kolom 2: Verifikasi Klasifikasi DDC */}
            <div className="p-3 rounded-xl bg-black/25 border border-[#2EAF90]/25 shadow-[inset_0_2px_6px_rgba(0,0,0,0.32),0_1px_0_rgba(255,255,255,0.06)] hover:border-[#2EAF90]/45 transition-colors space-y-2">
              <div className="flex items-center space-x-2 text-emerald-400 font-bold">
                <CheckCircle className="w-4 h-4 shrink-0" />
                <span>
                  {isIndonesian ? '2. Klasifikasi & Audit DDC 23' : '2. DDC 23 Classification & Audit'}
                </span>
              </div>
              {isIndonesian ? (
                <ul className="space-y-1.5 text-[11px] text-white/80 list-disc list-inside leading-relaxed">
                  <li><strong className="text-white">Standar Otoritatif:</strong> Selalu verifikasi notasi DDC (000 - 900) dengan mencocokkannya pada modul DDC Management atau sumber standar internasional.</li>
                  <li><strong className="text-white">Status Terverifikasi:</strong> Tandai buku sebagai <span className="text-emerald-300 font-semibold">Verified</span> hanya jika notasi dan subjek telah dipastikan valid.</li>
                  <li><strong className="text-white">Audit Log Append-Only:</strong> Tabel riwayat perubahan DDC dilindungi oleh sistem audit berstandar ketat untuk menjaga integritas sejarah katalog perpustakaan.</li>
                </ul>
              ) : (
                <ul className="space-y-1.5 text-[11px] text-white/80 list-disc list-inside leading-relaxed">
                  <li><strong className="text-white">Authoritative Standard:</strong> Always verify DDC notations (000 - 900) against the DDC Management module or international reference standards.</li>
                  <li><strong className="text-white">Verified Status:</strong> Mark a book as <span className="text-emerald-300 font-semibold">Verified</span> only after confirming the notation and subject heading are valid.</li>
                  <li><strong className="text-white">Append-Only Audit Log:</strong> DDC change history records are append-only in client workflows to preserve catalog classification integrity.</li>
                </ul>
              )}
            </div>
          </div>

          <div className="p-3 rounded-xl bg-amber-950/45 border border-amber-500/35 shadow-[inset_0_1px_4px_rgba(0,0,0,0.28),0_2px_0_rgba(0,0,0,0.2)] flex items-start space-x-2.5 text-amber-200">
            <AlertTriangle className="w-4 h-4 text-amber-400 shrink-0 mt-0.5" />
            <div className="text-[11px] leading-relaxed">
              <strong className="font-bold block text-amber-300">
                {isIndonesian ? 'Peringatan Keamanan Operasional:' : 'Operational Security Notice:'}
              </strong>
              {isIndonesian ? (
                <>
                  Jangan pernah membagikan kredensial akun pustakawan atau mencoba mengakses database melalui kunci <code className="font-mono bg-black/40 px-1 py-0.5 rounded text-amber-300">service_role</code> di sisi klien browser. Seluruh tindakan administratif harus melalui antarmuka resmi Pustakawan yang diamankan oleh Supabase RLS.
                </>
              ) : (
                <>
                  Never share librarian credentials or attempt to use a <code className="font-mono bg-black/40 px-1 py-0.5 rounded text-amber-300">service_role</code> key in browser client code. All administrative actions must go through the official Librarian interface secured by Supabase RLS.
                </>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
