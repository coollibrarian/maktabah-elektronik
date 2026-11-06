import React, { useState, useEffect } from 'react';
import { 
  X, 
  Quote, 
  Copy, 
  Check, 
  Download, 
  BookOpen, 
  Layers, 
  Sparkles,
  BookmarkCheck
} from 'lucide-react';
import { Book } from '../../types/database';
import { citationService, CitationStyle } from '../../services/citationService';

interface CitationModalProps {
  book: Book;
  page?: number;
  onClose: () => void;
}

export function CitationModal({ book, page, onClose }: CitationModalProps) {
  const [selectedStyle, setSelectedStyle] = useState<CitationStyle>('apa');
  const [copied, setCopied] = useState(false);

  const citations = citationService.getAllCitations(book, page);
  const activeCitation = citations.find(c => c.id === selectedStyle) || citations[0];

  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onClose();
    };
    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [onClose]);

  const handleCopy = async () => {
    const ok = await citationService.copyToClipboard(activeCitation.text);
    if (ok) {
      setCopied(true);
      setTimeout(() => setCopied(false), 2400);
    }
  };

  const handleDownload = () => {
    const isBibtex = selectedStyle === 'bibtex';
    const filename = `${book.title.replace(/[^a-z0-9]/gi, '_').toLowerCase()}_sitasi.${isBibtex ? 'bib' : 'txt'}`;
    const blob = new Blob([activeCitation.text], { type: 'text/plain;charset=utf-8' });
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = filename;
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    URL.revokeObjectURL(url);
  };

  return (
    <div 
      className="fixed inset-0 bg-black/65 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-5 select-none"
      role="dialog"
      aria-modal="true"
      aria-label="Modal Sitasi Akademik"
    >
      <div className="bg-white rounded-3xl max-w-xl w-full shadow-2xl border border-[#D9B76A]/30 overflow-hidden flex flex-col animate-in fade-in zoom-in-95 duration-200">
        
        {/* Header Modal */}
        <div className="px-5 py-4 bg-gradient-to-r from-[#174B35] to-[#211E19] text-white flex items-center justify-between border-b border-[#D9B76A]/30">
          <div className="flex items-center space-x-3">
            <div className="w-9 h-9 rounded-xl bg-[#D9B76A]/20 border border-[#D9B76A]/40 flex items-center justify-center text-[#D9B76A] shrink-0 shadow-xs">
              <Quote className="w-5 h-5 fill-current" />
            </div>
            <div>
              <div className="flex items-center space-x-2">
                <span className="text-xs font-bold text-[#D9B76A] uppercase tracking-wider">Sitasi Akademik</span>
                {page && page > 0 && (
                  <span className="px-2 py-0.5 rounded-full text-[10px] font-mono bg-white/10 text-stone-200 border border-white/20">
                    Hal. {page}
                  </span>
                )}
              </div>
              <h3 className="text-sm sm:text-base font-bold text-white line-clamp-1">
                {book.title}
              </h3>
            </div>
          </div>
          <button
            onClick={onClose}
            className="p-1.5 rounded-xl text-stone-300 hover:text-white hover:bg-white/10 transition-all cursor-pointer"
            title="Tutup [Esc]"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Tab Style Switcher */}
        <div className="px-4 sm:px-6 pt-4 pb-2 bg-[#F5F0E6]/50 border-b border-[#D9B76A]/15 overflow-x-auto flex items-center space-x-1.5">
          {citations.map((c) => (
            <button
              key={c.id}
              onClick={() => {
                setSelectedStyle(c.id);
                setCopied(false);
              }}
              className={`px-3 py-1.5 rounded-xl text-xs font-bold whitespace-nowrap transition-all cursor-pointer ${
                selectedStyle === c.id
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs border border-[#174B35]'
                  : 'bg-white text-[#594A3B] border border-stone-200 hover:border-[#174B35]/40 hover:text-[#174B35]'
              }`}
            >
              {c.label}
            </button>
          ))}
        </div>

        {/* Isi Box Sitasi */}
        <div className="p-5 sm:p-6 space-y-4">
          <div className="flex items-center justify-between text-xs text-[#594A3B]">
            <span className="text-[11px] font-medium leading-tight">
              {activeCitation.description}
            </span>
            {book.ddc_number && (
              <span className="shrink-0 font-mono text-[10px] bg-[#174B35]/10 text-[#174B35] px-2 py-0.5 rounded-md font-bold ml-2">
                DDC: {book.ddc_number}
              </span>
            )}
          </div>

          {/* Kotak Teks Sitasi */}
          <div className="relative group">
            <div className="p-4 rounded-2xl bg-[#FAF8F5] border border-stone-300 shadow-inner text-xs sm:text-sm text-[#211E19] font-serif leading-relaxed whitespace-pre-wrap select-text selection:bg-[#D9B76A]/30">
              {activeCitation.text}
            </div>

            {page && page > 0 && (
              <div className="mt-2 flex items-center text-[11px] text-[#174B35] space-x-1 font-medium">
                <BookmarkCheck className="w-3.5 h-3.5 text-[#D9B76A]" />
                <span>Sitasi ini mencantumkan nomor halaman aktif (Hal. {page}) yang sedang Anda baca.</span>
              </div>
            )}
          </div>
        </div>

        {/* Footer Tombol Aksi */}
        <div className="p-4 sm:p-5 border-t border-stone-200 bg-gray-50 flex flex-wrap items-center justify-between gap-2.5">
          <button
            onClick={handleDownload}
            className="px-3.5 py-2 rounded-xl border border-stone-300 hover:bg-white text-xs font-semibold text-[#594A3B] hover:text-[#174B35] transition-all flex items-center space-x-1.5 cursor-pointer"
            title="Unduh berkas sitasi (.bib / .txt)"
          >
            <Download className="w-4 h-4 text-[#D9B76A]" />
            <span>Unduh {selectedStyle === 'bibtex' ? '.bib' : '.txt'}</span>
          </button>

          <div className="flex items-center space-x-2">
            <button
              onClick={handleCopy}
              data-testid="copy-citation-btn"
              className={`px-5 py-2 rounded-xl text-xs font-bold flex items-center space-x-2 transition-all shadow-sm cursor-pointer ${
                copied
                  ? 'bg-emerald-700 text-white shadow-emerald-700/20'
                  : 'bg-[#174B35] hover:bg-[#123d2b] active:bg-[#0d2a1e] text-[#D9B76A] border border-[#D9B76A]/30'
              }`}
            >
              {copied ? (
                <>
                  <Check className="w-4 h-4 text-white" />
                  <span>Tersalin ke Clipboard!</span>
                </>
              ) : (
                <>
                  <Copy className="w-4 h-4 text-[#D9B76A]" />
                  <span>Salin Sitasi</span>
                </>
              )}
            </button>
            <button
              onClick={onClose}
              className="px-4 py-2 rounded-xl border border-stone-200 text-xs font-semibold text-stone-600 hover:bg-stone-100 transition-all cursor-pointer"
            >
              Tutup
            </button>
          </div>
        </div>

      </div>
    </div>
  );
}
