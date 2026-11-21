import React from 'react';
import {
  FileWarning,
  ImageOff,
  FolderTree,
  Binary,
  Copy,
  CheckCircle2,
  ShieldCheck,
  ArrowUpRight,
  RotateCcw,
  Sparkles
} from 'lucide-react';
import { CatalogHealthFilter, CatalogHealthSummary } from '../../lib/catalog-helpers';
import { useLanguage } from '../../contexts/LanguageContext';

export interface CatalogHealthPanelProps {
  summary: CatalogHealthSummary;
  variant: 'dashboard' | 'books';
  activeFilter?: CatalogHealthFilter;
  loading?: boolean;
  onSelectFilter: (filter: CatalogHealthFilter) => void;
}

interface HealthItemConfig {
  key: Exclude<CatalogHealthFilter, 'all'>;
  labelId: string;
  labelEn: string;
  descId: string;
  descEn: string;
  count: number;
  icon: React.ComponentType<{ className?: string }>;
  tone: 'amber' | 'rose' | 'teal' | 'purple';
}

export function getCatalogHealthFilterLabel(
  filter: CatalogHealthFilter,
  isIndonesian: boolean
): string {
  switch (filter) {
    case 'draft_missing_pdf':
      return isIndonesian ? 'Draft Tanpa PDF' : 'Draft Missing PDF';
    case 'draft_missing_cover':
      return isIndonesian ? 'Draft Tanpa Sampul' : 'Draft Missing Cover';
    case 'missing_category':
      return isIndonesian ? 'Tanpa Kategori' : 'Missing Category';
    case 'ddc_needs_review':
      return isIndonesian ? 'DDC Perlu Verifikasi' : 'DDC Needs Review';
    case 'duplicate_candidates':
      return isIndonesian ? 'Potensi Duplikat' : 'Potential Duplicates';
    default:
      return isIndonesian ? 'Semua Koleksi' : 'All Books';
  }
}

export function CatalogHealthPanel({
  summary,
  variant,
  activeFilter = 'all',
  loading = false,
  onSelectFilter
}: CatalogHealthPanelProps) {
  const { isIndonesian } = useLanguage();

  const items: HealthItemConfig[] = [
    {
      key: 'draft_missing_pdf',
      labelId: 'Draft Tanpa PDF',
      labelEn: 'Draft Missing PDF',
      descId: 'Belum siap terbit karena file naskah PDF belum diunggah',
      descEn: 'Not publishable yet because the PDF file is missing',
      count: summary.draftMissingPdfCount,
      icon: FileWarning,
      tone: 'rose'
    },
    {
      key: 'draft_missing_cover',
      labelId: 'Draft Tanpa Sampul',
      labelEn: 'Draft Missing Cover',
      descId: 'Naskah draft yang belum memiliki gambar sampul buku',
      descEn: 'Draft books without an uploaded cover image',
      count: summary.draftMissingCoverCount,
      icon: ImageOff,
      tone: 'amber'
    },
    {
      key: 'missing_category',
      labelId: 'Tanpa Kategori',
      labelEn: 'Uncategorized',
      descId: 'Buku aktif yang belum dikaitkan dengan kategori koleksi',
      descEn: 'Active books not yet assigned to a category',
      count: summary.missingCategoryCount,
      icon: FolderTree,
      tone: 'amber'
    },
    {
      key: 'ddc_needs_review',
      labelId: 'DDC Perlu Audit',
      labelEn: 'DDC Pending Audit',
      descId: 'Koleksi dengan status DDC unverified atau rejected',
      descEn: 'Active books with unverified or rejected DDC status',
      count: summary.ddcNeedsReviewCount,
      icon: Binary,
      tone: 'purple'
    },
    {
      key: 'duplicate_candidates',
      labelId: 'Potensi Duplikat',
      labelEn: 'Duplicate Candidates',
      descId: 'Buku dengan ISBN atau kombinasi judul & penulis yang sama',
      descEn: 'Books sharing the same ISBN or identical title & author',
      count: summary.duplicateCandidateCount,
      icon: Copy,
      tone: 'teal'
    }
  ];

  const isAllHealthy = summary.totalActiveBooks > 0 && summary.totalIssuesCount === 0;

  if (variant === 'books') {
    return (
      <div
        data-testid="books-catalog-health-panel"
        className="pt-2.5 border-t border-gray-100 space-y-2"
      >
        <div className="flex items-center justify-between gap-2">
          <div className="flex items-center gap-1.5 min-w-0 text-[11px] sm:text-xs font-bold text-[#166554]">
            <ShieldCheck className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
            <span className="truncate">
              {isIndonesian ? 'Kesehatan Katalog (QA)' : 'Catalog Health (QA)'}
            </span>
            {summary.totalActiveBooks > 0 && (
              <span
                className={`px-1.5 py-0.5 rounded-md font-mono tabular-nums text-[10px] border shrink-0 ${
                  isAllHealthy
                    ? 'bg-emerald-50 text-emerald-800 border-emerald-200'
                    : 'bg-[#FAF7F0] text-[#166554] border-[#2EAF90]/30'
                }`}
              >
                {summary.healthScorePercent}% {isIndonesian ? 'Sehat' : 'Healthy'}
              </span>
            )}
          </div>

          {activeFilter !== 'all' && (
            <button
              type="button"
              onClick={() => onSelectFilter('all')}
              className="inline-flex items-center gap-1 px-2 py-1 rounded-lg bg-[#FAF7F0] border border-[#166554]/25 text-[10px] font-semibold text-[#166554] hover:bg-[#166554] hover:text-white transition-colors shrink-0 cursor-pointer"
            >
              <RotateCcw className="w-3 h-3" />
              <span>{isIndonesian ? 'Reset QA' : 'Reset QA'}</span>
            </button>
          )}
        </div>

        {/* Mobile: 1 baris horizontal swipeable agar tidak menumpuk tinggi; sm+: wrap rapi */}
        <div className="flex sm:flex-wrap items-center gap-1.5 overflow-x-auto sm:overflow-visible pb-1 sm:pb-0 -mx-0.5 px-0.5 snap-x [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
          {items.map((item) => {
            const Icon = item.icon;
            const isActive = activeFilter === item.key;
            const hasIssue = item.count > 0;
            return (
              <button
                key={item.key}
                type="button"
                aria-pressed={isActive}
                onClick={() => onSelectFilter(isActive ? 'all' : item.key)}
                title={isIndonesian ? item.descId : item.descEn}
                className={`inline-flex items-center gap-1.5 px-2.5 py-1.5 sm:py-1 rounded-xl text-[11px] font-semibold border transition-all shrink-0 whitespace-nowrap snap-start cursor-pointer ${
                  isActive
                    ? 'bg-[#0D3222] text-white border-[#0D3222] shadow-xs'
                    : hasIssue
                      ? 'bg-[#FAF7F0] text-[#0D3222] border-amber-300/80 hover:border-[#166554] hover:bg-amber-50/60'
                      : 'bg-white text-[#2E5244]/80 border-gray-200 hover:border-[#2EAF90]/40 hover:bg-[#FAF7F0]'
                }`}
              >
                <Icon
                  className={`w-3.5 h-3.5 shrink-0 ${
                    isActive
                      ? 'text-[#2EAF90]'
                      : hasIssue
                        ? item.tone === 'rose'
                          ? 'text-rose-600'
                          : item.tone === 'purple'
                            ? 'text-purple-600'
                            : item.tone === 'teal'
                              ? 'text-teal-700'
                              : 'text-amber-600'
                        : 'text-gray-400'
                  }`}
                />
                <span>{isIndonesian ? item.labelId : item.labelEn}</span>
                <span
                  className={`px-1.5 py-0.5 rounded-md font-mono tabular-nums text-[10px] leading-none font-bold ${
                    isActive
                      ? 'bg-[#166554] text-[#F5D77F]'
                      : hasIssue
                        ? 'bg-amber-100 text-amber-900'
                        : 'bg-gray-100 text-gray-500'
                  }`}
                >
                  {loading ? '…' : item.count}
                </span>
              </button>
            );
          })}
        </div>
      </div>
    );
  }

  // Variant: 'dashboard'
  return (
    <section
      data-testid="dashboard-catalog-health-panel"
      aria-label={isIndonesian ? 'Panel Kesehatan Katalog' : 'Catalog Health Panel'}
      className="p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#2EAF90]/25 shadow-[0_12px_26px_-14px_rgba(13,50,34,0.18),0_4px_0_0_rgba(22,101,84,0.12),inset_0_1px_0_0_rgba(255,255,255,0.18)] space-y-3 sm:space-y-3.5 shrink-0"
    >
      {/* Header & Skor Kesehatan */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2.5 sm:gap-3 pb-3 border-b border-gray-100">
        <div className="flex items-start gap-2.5 min-w-0">
          <div className="w-8 h-8 rounded-xl bg-[#0D3222] border border-[#2EAF90]/40 flex items-center justify-center text-[#2EAF90] shrink-0 mt-0.5 sm:mt-0">
            <ShieldCheck className="w-4 h-4" />
          </div>
          <div className="min-w-0 flex-1">
            <div className="flex items-center flex-wrap gap-x-2 gap-y-1">
              <h3 className="font-bold text-[13px] sm:text-sm text-[#0D3222] font-serif leading-tight">
                {isIndonesian ? 'Panel Kesehatan Katalog (QA)' : 'Catalog Health Panel (QA)'}
              </h3>
              {isAllHealthy ? (
                <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-md bg-emerald-50 border border-emerald-200 text-emerald-800 text-[10px] font-bold shrink-0">
                  <CheckCircle2 className="w-3 h-3 text-emerald-600 shrink-0" />
                  <span>{isIndonesian ? 'Semua Siap & Lengkap' : 'All Healthy'}</span>
                </span>
              ) : summary.totalActiveBooks > 0 ? (
                <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-md bg-amber-50 border border-amber-200 text-amber-900 text-[10px] font-bold font-mono tabular-nums shrink-0">
                  {summary.totalIssuesCount}{' '}
                  {isIndonesian ? 'temuan QA' : 'QA findings'}
                </span>
              ) : null}
            </div>
            <p className="text-[11px] leading-snug text-[#2E5244] mt-1">
              {summary.totalActiveBooks === 0
                ? isIndonesian
                  ? 'Belum ada buku aktif pada katalog. Tambahkan naskah pertama untuk memantau kelengkapan metadata.'
                  : 'No active books in the catalog yet. Add your first book to track metadata completeness.'
                : isIndonesian
                  ? `${summary.healthyBooksCount} dari ${summary.totalActiveBooks} buku aktif terbit lengkap (sampul, PDF, kategori, & DDC terverifikasi).`
                  : `${summary.healthyBooksCount} of ${summary.totalActiveBooks} active books are published with cover, PDF, category & verified DDC.`}
            </p>
          </div>
        </div>

        {/* Skor Kesiapan Katalog */}
        <div className="px-3 py-2 sm:p-0 rounded-xl sm:rounded-none bg-[#FAF7F0]/80 sm:bg-transparent border border-[#2EAF90]/20 sm:border-0 shrink-0 sm:min-w-[190px]">
          <div className="flex items-center justify-between text-[10px] font-semibold text-[#2E5244] mb-1.5 sm:mb-1">
            <span>{isIndonesian ? 'Skor Kelengkapan Katalog' : 'Catalog Completeness'}</span>
            <span className="font-mono tabular-nums font-bold text-[#0D3222] text-xs sm:text-[11px]">
              {summary.healthScorePercent}%
            </span>
          </div>
          <div
            className="w-full h-2 rounded-full bg-white sm:bg-[#FAF7F0] border border-[#2EAF90]/25 overflow-hidden"
            role="progressbar"
            aria-valuenow={summary.healthScorePercent}
            aria-valuemin={0}
            aria-valuemax={100}
            aria-label={isIndonesian ? 'Skor kelengkapan katalog' : 'Catalog completeness score'}
          >
            <div
              className="h-full rounded-full bg-gradient-to-r from-[#0D3222] via-[#166554] to-[#2EAF90] transition-[width] duration-500 ease-out"
              style={{ width: `${summary.healthScorePercent}%` }}
            />
          </div>
        </div>
      </div>

      {/* 5 Kartu Filter QA 1-Klik (Seimbang di Mobile 2+2+1 penuh, Tablet 3+2 penuh, Desktop 5 sejajar) */}
      <div className="grid grid-cols-2 sm:grid-cols-6 lg:grid-cols-5 gap-2 sm:gap-2.5">
        {items.map((item, idx) => {
          const Icon = item.icon;
          const hasIssue = item.count > 0;
          const isLastCard = idx === items.length - 1;
          const spanClass = isLastCard
            ? 'col-span-2 sm:col-span-3 lg:col-span-1'
            : idx === 3
              ? 'col-span-1 sm:col-span-3 lg:col-span-1'
              : 'col-span-1 sm:col-span-2 lg:col-span-1';

          const iconBoxClass = hasIssue
            ? item.tone === 'rose'
              ? 'bg-rose-50 border-rose-200 text-rose-700'
              : item.tone === 'purple'
                ? 'bg-purple-50 border-purple-200 text-purple-700'
                : item.tone === 'teal'
                  ? 'bg-teal-50 border-teal-200 text-teal-800'
                  : 'bg-amber-50 border-amber-200 text-amber-700'
            : 'bg-emerald-50 border-emerald-200 text-emerald-700';

          return (
            <button
              key={item.key}
              type="button"
              onClick={() => onSelectFilter(item.key)}
              title={isIndonesian ? item.descId : item.descEn}
              className={`${spanClass} group text-left p-2.5 sm:p-3 rounded-xl border transition-all duration-150 cursor-pointer ${
                isLastCard
                  ? 'flex flex-row items-center justify-between gap-3 sm:flex-col sm:items-stretch sm:justify-between sm:gap-2'
                  : 'flex flex-col justify-between gap-2'
              } ${
                hasIssue
                  ? 'bg-[#FAF7F0] border-amber-300/75 hover:border-[#166554] hover:bg-white hover:-translate-y-0.5 shadow-[0_2px_0_0_rgba(22,101,84,0.08)]'
                  : 'bg-[#FAF7F0]/50 border-[#2EAF90]/15 hover:border-[#2EAF90]/45 hover:bg-white'
              }`}
            >
              {isLastCard ? (
                <>
                  {/* Tampilan baris horizontal ringkas untuk kartu ke-5 pada layar mobile (< sm) */}
                  <div className="flex sm:hidden items-center gap-2.5 min-w-0 flex-1">
                    <div
                      className={`w-7 h-7 rounded-lg flex items-center justify-center shrink-0 border ${iconBoxClass}`}
                    >
                      {hasIssue ? <Icon className="w-3.5 h-3.5" /> : <Sparkles className="w-3.5 h-3.5" />}
                    </div>
                    <div className="min-w-0">
                      <p className="text-[11px] font-semibold text-[#0D3222] leading-tight truncate">
                        {isIndonesian ? item.labelId : item.labelEn}
                      </p>
                      <p className="text-[10px] text-[#2E5244]/80 mt-0.5 truncate">
                        {hasIssue
                          ? isIndonesian
                            ? 'Ketuk untuk periksa duplikat'
                            : 'Tap to review duplicates'
                          : isIndonesian
                            ? 'Tidak ada duplikat'
                            : 'No duplicates'}
                      </p>
                    </div>
                  </div>
                  <div className="flex sm:hidden items-center gap-2 shrink-0">
                    <span
                      className={`text-lg font-bold font-serif tabular-nums leading-none ${
                        hasIssue ? 'text-[#0D3222]' : 'text-emerald-700'
                      }`}
                    >
                      {loading ? '…' : item.count}
                    </span>
                    <ArrowUpRight className="w-3.5 h-3.5 text-[#166554]/60 shrink-0" />
                  </div>

                  {/* Tampilan kartu vertikal standar untuk Tablet & Desktop (sm:+) */}
                  <div className="hidden sm:flex items-center justify-between gap-1.5">
                    <div
                      className={`w-6 h-6 rounded-lg flex items-center justify-center shrink-0 border ${iconBoxClass}`}
                    >
                      {hasIssue ? <Icon className="w-3.5 h-3.5" /> : <Sparkles className="w-3.5 h-3.5" />}
                    </div>
                    <ArrowUpRight className="w-3.5 h-3.5 text-[#166554]/50 group-hover:text-[#166554] group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all shrink-0" />
                  </div>
                  <div className="hidden sm:block min-w-0">
                    <p
                      className={`text-xl font-bold font-serif tabular-nums leading-none ${
                        hasIssue ? 'text-[#0D3222]' : 'text-emerald-700'
                      }`}
                    >
                      {loading ? '…' : item.count}
                    </p>
                    <p className="text-[11px] font-semibold text-[#0D3222] mt-1 leading-tight">
                      {isIndonesian ? item.labelId : item.labelEn}
                    </p>
                    <p className="text-[10px] text-[#2E5244]/80 mt-0.5 line-clamp-1">
                      {hasIssue
                        ? isIndonesian
                          ? 'Klik untuk periksa'
                          : 'Click to review'
                        : isIndonesian
                          ? 'Bersih'
                          : 'Clean'}
                    </p>
                  </div>
                </>
              ) : (
                <>
                  <div className="flex items-center justify-between gap-1.5">
                    <div
                      className={`w-6 h-6 rounded-lg flex items-center justify-center shrink-0 border ${iconBoxClass}`}
                    >
                      {hasIssue ? <Icon className="w-3.5 h-3.5" /> : <Sparkles className="w-3.5 h-3.5" />}
                    </div>
                    <ArrowUpRight className="w-3.5 h-3.5 text-[#166554]/50 group-hover:text-[#166554] group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all shrink-0" />
                  </div>

                  <div className="min-w-0">
                    <p
                      className={`text-lg sm:text-xl font-bold font-serif tabular-nums leading-none ${
                        hasIssue ? 'text-[#0D3222]' : 'text-emerald-700'
                      }`}
                    >
                      {loading ? '…' : item.count}
                    </p>
                    <p className="text-[11px] font-semibold text-[#0D3222] mt-1 leading-tight break-words">
                      {isIndonesian ? item.labelId : item.labelEn}
                    </p>
                    <p className="text-[10px] text-[#2E5244]/80 mt-0.5 line-clamp-1">
                      {hasIssue
                        ? isIndonesian
                          ? 'Ketuk untuk periksa'
                          : 'Tap to review'
                        : isIndonesian
                          ? 'Bersih'
                          : 'Clean'}
                    </p>
                  </div>
                </>
              )}
            </button>
          );
        })}
      </div>
    </section>
  );
}
