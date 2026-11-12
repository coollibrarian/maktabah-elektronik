import React, { useState, useMemo, useRef, useEffect, useCallback } from 'react';
import {
  Archive,
  Search,
  Loader2,
  CheckCircle2,
  BookOpen,
  Plus,
  Edit,
  ExternalLink,
  CornerDownRight,
  X,
  FileCheck,
  History,
  ChevronUp,
  ChevronDown
} from 'lucide-react';
import { Book, DdcMainClass, DdcReference } from '../../types/database';
import { FastDdcReference } from '../../services/catalogService';
import { useLanguage } from '../../contexts/LanguageContext';

interface Ddc3DCardCatalogCabinetProps {
  mainClasses: DdcMainClass[];
  books: Book[];
  selectedMainClass: DdcMainClass | null;
  onSelectMainClass: (mc: DdcMainClass) => void;
  onPreloadMainClass?: (mc: DdcMainClass) => void;
  onCloseDrawer: () => void;
  fullClassReferences: DdcReference[];
  loadingFullClassReferences: boolean;
  fullClassSearchQuery: string;
  onFullClassSearchChange: (q: string) => void;
  selectedDetailNode: DdcReference | null;
  onSelectDetailNode: (ref: DdcReference) => void;
  isLibrarian: boolean;
  onOpenEditRef: (ref: DdcReference) => void;
  onOpenAddChildRef: (parent: DdcReference) => void;
  onOpenDetailModal: (ref: DdcReference) => void;
  onOpenVerifyBook?: (book: Book) => void;
  onOpenHistoryBook?: (book: Book) => void;
  extractSourcePages: (notes?: string | null) => { pdfPage?: string; wordPage?: string } | null;
}

const VIRTUAL_CONTAINER_HEIGHT = 420;
const VIRTUAL_ROW_HEIGHT = 54;
const VIRTUAL_OVERSCAN = 10;

interface DrawerCardProps {
  mc: DdcMainClass;
  isSelected: boolean;
  bookCount: number;
  isIndonesian: boolean;
  onSelectMainClass: (mc: DdcMainClass) => void;
  onPreloadMainClass?: (mc: DdcMainClass) => void;
}

/**
 * Sub-komponen Laci Kayu 3D Terisolasi (React.memo)
 * Menggunakan 100% GPU-Composited CSS Transform (group-hover + translate3d)
 * sehingga gerakan kursor munculkan kertas dalam 0ms tanpa me-rerender daftar ribuan notasi.
 */
const DrawerCard = React.memo<DrawerCardProps>(
  ({ mc, isSelected, bookCount, isIndonesian, onSelectMainClass, onPreloadMainClass }) => {
    const formattedRange = mc.class_range.replace('–', '-');
    const displayTitle = isIndonesian ? mc.title_id : mc.title_en || mc.title_id;

    return (
      <div
        onMouseEnter={() => onPreloadMainClass?.(mc)}
        onFocus={() => onPreloadMainClass?.(mc)}
        onClick={() => onSelectMainClass(mc)}
        role="button"
        tabIndex={0}
        onKeyDown={(e) => {
          if (e.key === 'Enter' || e.key === ' ') {
            e.preventDefault();
            onSelectMainClass(mc);
          }
        }}
        aria-pressed={isSelected}
        aria-label={`${formattedRange} ${displayTitle}`}
        className="relative group cursor-pointer select-none focus:outline-none min-w-0"
      >
        {/* Efek Kertas Indeks Katalog yang Muncul dari Atas Laci (100% GPU-Accelerated 0ms Delay) */}
        <div
          className={`absolute -top-2.5 sm:-top-4 lg:-top-5 left-1/2 -translate-x-1/2 w-[82%] sm:w-[78%] h-3.5 sm:h-6 lg:h-7 rounded-t sm:rounded-t-lg bg-[#FAF7F0] border-x border-t border-[#2EAF90]/70 shadow-[0_-4px_12px_rgba(0,0,0,0.45)] transform-gpu transition-[transform,opacity] duration-150 ease-out will-change-[transform,opacity] pointer-events-none z-0 overflow-hidden ${
            isSelected
              ? 'translate-y-0 opacity-100'
              : 'translate-y-2 sm:translate-y-3.5 opacity-0 group-hover:translate-y-0 group-hover:opacity-100'
          }`}
        >
          {/* Garis-garis Kertas Indeks Fisik */}
          <div className="w-full h-0.5 sm:h-1 bg-[#2EAF90]/45" />
          <div className="px-1 sm:px-2 py-0.5 sm:py-1 space-y-0.5 sm:space-y-1">
            <div className="w-full h-[1px] bg-[#D5CCB8]" />
            <div className="w-5/6 h-[1px] bg-[#D5CCB8]" />
            <div className="hidden sm:block w-full h-[1px] bg-[#D5CCB8]" />
          </div>
        </div>

        {/* Muka Laci Kayu 3D */}
        <div
          className={`relative z-10 rounded-xl sm:rounded-2xl p-1.5 sm:p-3 lg:p-3.5 transform-gpu transition-[transform,box-shadow,border-color] duration-150 ease-out flex flex-col justify-between ${
            isSelected
              ? '-translate-y-0.5 sm:-translate-y-1 border-[1.5px] sm:border-2 border-[#2EAF90] shadow-[0_8px_16px_rgba(0,0,0,0.6),0_0_0_1px_rgba(46, 175, 144,0.3)] sm:shadow-[0_14px_28px_rgba(0,0,0,0.65),0_0_0_1px_rgba(46, 175, 144,0.3)]'
              : 'translate-y-0 group-hover:-translate-y-0.5 border border-[#4A3522] group-hover:border-[#2EAF90]/75 shadow-[0_4px_10px_rgba(0,0,0,0.45)] sm:shadow-[0_6px_14px_rgba(0,0,0,0.45)] group-hover:shadow-[0_10px_22px_rgba(0,0,0,0.55)]'
          }`}
          style={{
            background: isSelected
              ? 'linear-gradient(180deg, #3B2A1B 0%, #2E2014 100%)'
              : 'linear-gradient(180deg, #332417 0%, #271B11 100%)'
          }}
        >
          {/* Baris Atas: Paku Keling Kuningan Kiri & Kanan + Badge Jumlah Naskah */}
          <div className="flex items-center justify-between mb-1 sm:mb-2.5 px-0 sm:px-0.5 gap-0.5">
            <span
              className="w-1 h-1 sm:w-1.5 sm:h-1.5 rounded-full bg-gradient-to-br from-[#E6C875] to-[#8C6928] shadow-2xs shrink-0"
              aria-hidden="true"
            />
            <span
              className={`px-1 sm:px-2 py-[1px] sm:py-0.5 rounded sm:rounded-md bg-[#1D140C] border border-[#473422] font-mono text-[6.5px] min-[380px]:text-[7.5px] sm:text-[10px] font-bold tracking-tighter sm:tracking-tight leading-tight truncate ${
                bookCount > 0 ? 'text-[#34D399]' : 'text-[#9E8C78]'
              }`}
            >
              {bookCount} {isIndonesian ? 'Naskah' : bookCount === 1 ? 'Book' : 'Books'}
            </span>
            <span
              className="w-1 h-1 sm:w-1.5 sm:h-1.5 rounded-full bg-gradient-to-br from-[#E6C875] to-[#8C6928] shadow-2xs shrink-0"
              aria-hidden="true"
            />
          </div>

          {/* Pelat Label Indeks Kertas Gading Berbingkai Kuningan */}
          <div className="rounded-lg sm:rounded-xl bg-[#F7F3E8] border sm:border-2 border-[#C8A45D] px-1 py-1 sm:px-2.5 sm:py-2.5 text-center shadow-[inset_0_1px_2px_rgba(0,0,0,0.12),0_1px_3px_rgba(0,0,0,0.35)] sm:shadow-[inset_0_1px_3px_rgba(0,0,0,0.12),0_2px_4px_rgba(0,0,0,0.35)]">
            <div className="font-mono font-extrabold text-[8.5px] min-[380px]:text-[9.5px] sm:text-sm lg:text-[15px] text-[#166554] tracking-tighter sm:tracking-tight leading-none sm:leading-tight whitespace-nowrap">
              {formattedRange}
            </div>
            <div
              className="font-serif text-[7px] min-[380px]:text-[8px] sm:text-[11px] font-medium text-[#2A231B] mt-0.5 line-clamp-1 leading-tight"
              title={displayTitle}
            >
              {displayTitle}
            </div>
          </div>

          {/* Tarikan Laci Kuningan 3D (Brass Drawer Pull Handle) */}
          <div className="mt-1 sm:mt-2.5 lg:mt-3 flex justify-center">
            <div
              className="w-6 sm:w-11 lg:w-12 h-1.5 sm:h-2.5 lg:h-3 rounded-full border border-[#F2DC9B]/45 shadow-[0_2px_4px_rgba(0,0,0,0.65),inset_0_1px_1px_rgba(255,255,255,0.4)] sm:shadow-[0_3px_6px_rgba(0,0,0,0.65),inset_0_1px_1px_rgba(255,255,255,0.4)] transition-transform duration-150 group-hover:scale-105"
              style={{
                background: 'linear-gradient(180deg, #E2C372 0%, #B48B3B 55%, #75561B 100%)'
              }}
            />
          </div>
        </div>
      </div>
    );
  }
);
DrawerCard.displayName = 'DrawerCard';

interface NotationRowProps {
  item: FastDdcReference;
  isSelectedNode: boolean;
  isIndonesian: boolean;
  onSelectDetailNode: (ref: DdcReference) => void;
  extractSourcePages: (notes?: string | null) => { pdfPage?: string; wordPage?: string } | null;
}

/**
 * Baris Notasi DDC Terisolasi (React.memo) untuk Virtual Scroll
 */
const NotationRow = React.memo<NotationRowProps>(
  ({ item, isSelectedNode, isIndonesian, onSelectDetailNode, extractSourcePages }) => {
    const level = item.notation_level || 1;
    const indentPx = Math.max(0, (level - 1) * 14);
    const pageInfo = item._pageInfo !== undefined ? item._pageInfo : extractSourcePages(item.notes);
    const primaryHeading = isIndonesian
      ? item.canonical_heading_id
      : item.canonical_heading_en || item.canonical_heading_id;
    const secondaryHeading = isIndonesian
      ? item.canonical_heading_en
      : item.canonical_heading_id;

    return (
      <div
        onClick={() => onSelectDetailNode(item)}
        style={{
          height: `${VIRTUAL_ROW_HEIGHT}px`,
          paddingLeft: `${12 + indentPx}px`
        }}
        className={`px-3 sm:px-4 flex items-center justify-between gap-2.5 cursor-pointer transition-colors border-b border-[#EFE9DC] ${
          isSelectedNode
            ? 'bg-[#166554]/10 border-l-4 border-l-[#166554]'
            : level === 1
            ? 'bg-[#FAF7F0]/90 hover:bg-[#F3EDE0]'
            : 'hover:bg-[#FAF7F0]/60'
        }`}
      >
        <div className="flex items-center gap-2.5 min-w-0">
          {level > 1 && (
            <CornerDownRight className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
          )}
          <span
            className={`font-mono font-bold text-xs px-2 py-0.5 rounded-md shrink-0 ${
              level === 1
                ? 'bg-[#166554] text-white'
                : level === 2
                ? 'bg-[#FAF7F0] text-[#166554] border border-[#2EAF90]/40'
                : 'bg-stone-100 text-[#0D3222]'
            }`}
          >
            {item.ddc_code}
          </span>
          <div className="min-w-0">
            <div
              className={`text-xs leading-snug truncate ${
                level <= 2 ? 'font-bold text-[#0D3222]' : 'font-semibold text-[#2A241D]'
              }`}
              title={primaryHeading}
            >
              {primaryHeading}
            </div>
            {secondaryHeading && secondaryHeading !== primaryHeading && (
              <div
                className="text-[11px] text-[#7A6A56] italic truncate"
                title={secondaryHeading}
              >
                {secondaryHeading}
              </div>
            )}
          </div>
        </div>

        <div className="flex items-center gap-1.5 shrink-0">
          {pageInfo?.pdfPage && (
            <span className="hidden sm:inline-flex items-center px-1.5 py-0.5 rounded bg-amber-50/90 text-amber-900 border border-amber-200/70 text-[10px] font-mono">
              {isIndonesian ? `Hal. ${pageInfo.pdfPage}` : `p. ${pageInfo.pdfPage}`}
            </span>
          )}
          <span className="text-[10px] px-1.5 py-0.5 rounded bg-stone-100 text-stone-600 font-mono">
            L{level}
          </span>
        </div>
      </div>
    );
  }
);
NotationRow.displayName = 'NotationRow';

export const Ddc3DCardCatalogCabinet: React.FC<Ddc3DCardCatalogCabinetProps> = ({
  mainClasses,
  books,
  selectedMainClass,
  onSelectMainClass,
  onPreloadMainClass,
  onCloseDrawer,
  fullClassReferences,
  loadingFullClassReferences,
  fullClassSearchQuery,
  onFullClassSearchChange,
  selectedDetailNode,
  onSelectDetailNode,
  isLibrarian,
  onOpenEditRef,
  onOpenAddChildRef,
  onOpenDetailModal,
  onOpenVerifyBook,
  onOpenHistoryBook,
  extractSourcePages
}) => {
  const { isIndonesian } = useLanguage();
  const scrollContainerRef = useRef<HTMLDivElement | null>(null);
  const [scrollTop, setScrollTop] = useState(0);

  // Reset posisi scroll ke atas secara instan (0ms) saat pindah laci atau kata kunci filter berubah
  useEffect(() => {
    setScrollTop(0);
    if (scrollContainerRef.current) {
      scrollContainerRef.current.scrollTop = 0;
    }
  }, [selectedMainClass?.class_number, fullClassSearchQuery]);

  const handleScroll = useCallback((e: React.UIEvent<HTMLDivElement>) => {
    setScrollTop(e.currentTarget.scrollTop);
  }, []);

  const handleStepNotationScroll = useCallback((direction: 'up' | 'down') => {
    const el = scrollContainerRef.current;
    if (!el) return;
    const step = Math.max(120, Math.round(el.clientHeight * 0.75));
    el.scrollBy({
      top: direction === 'up' ? -step : step,
      behavior: 'smooth',
    });
  }, []);

  // Hitung windowing Virtual Scroll (hanya ~20 item DOM aktif dari ribuan nomor klasifikasi)
  const { visibleItems, topSpacerHeight, bottomSpacerHeight } = useMemo(() => {
    const totalCount = fullClassReferences.length;
    if (totalCount === 0) {
      return { visibleItems: [] as FastDdcReference[], topSpacerHeight: 0, bottomSpacerHeight: 0 };
    }

    const startIndex = Math.max(0, Math.floor(scrollTop / VIRTUAL_ROW_HEIGHT) - VIRTUAL_OVERSCAN);
    const visibleCount = Math.ceil(VIRTUAL_CONTAINER_HEIGHT / VIRTUAL_ROW_HEIGHT) + VIRTUAL_OVERSCAN * 2;
    const endIndex = Math.min(totalCount, startIndex + visibleCount);

    return {
      visibleItems: fullClassReferences.slice(startIndex, endIndex) as FastDdcReference[],
      topSpacerHeight: startIndex * VIRTUAL_ROW_HEIGHT,
      bottomSpacerHeight: Math.max(0, (totalCount - endIndex) * VIRTUAL_ROW_HEIGHT)
    };
  }, [fullClassReferences, scrollTop]);

  // Hitung jumlah buku aktual per kelas utama DDC (000-099 s/d 900-999) berdasarkan digit pertama ddc_number
  const booksByClassDigit = useMemo(() => {
    const map: Record<string, Book[]> = {};
    for (let i = 0; i <= 9; i++) {
      map[String(i)] = [];
    }
    books.forEach((b) => {
      if (!b.ddc_number) return;
      const trimmed = b.ddc_number.trim();
      const firstChar = trimmed.charAt(0);
      if (firstChar >= '0' && firstChar <= '9') {
        map[firstChar].push(b);
      }
    });
    return map;
  }, [books]);

  const activeClassDigit = selectedMainClass ? selectedMainClass.class_number.charAt(0) : null;
  const activeClassBooks = activeClassDigit ? booksByClassDigit[activeClassDigit] || [] : [];

  return (
    <div
      className="rounded-2xl sm:rounded-3xl border border-[#3E2C1C] shadow-[0_20px_50px_rgba(15,10,5,0.35)] overflow-hidden"
      style={{
        background: 'linear-gradient(180deg, #241910 0%, #1B120B 60%, #150E08 100%)'
      }}
    >
      {/* Top Cabinet Header */}
      <div className="p-2.5 sm:p-6 lg:p-7 border-b border-[#382718]">
        <div className="flex flex-row items-center justify-between gap-2 sm:gap-4">
          <div className="flex items-center gap-2.5 sm:gap-4 min-w-0">
            {/* Green Icon Badge with Brass Archive Icon */}
            <div className="w-8 h-8 sm:w-12 sm:h-12 rounded-xl sm:rounded-2xl bg-[#166554] border border-[#2EAF90]/45 flex items-center justify-center shrink-0 shadow-[inset_0_1px_2px_rgba(255,255,255,0.2),0_4px_12px_rgba(0,0,0,0.4)]">
              <Archive className="w-4 h-4 sm:w-6 sm:h-6 text-[#2EAF90]" />
            </div>

            <div className="min-w-0 space-y-0.5 sm:space-y-1.5">
              <div className="flex flex-wrap items-center gap-1.5 sm:gap-2">
                <h3 className="font-serif font-bold text-xs sm:text-xl lg:text-2xl text-[#FAF7F0] tracking-tight leading-snug truncate">
                  {isIndonesian
                    ? 'Lemari Laci Kartu Katalog Dewey 3D (OCLC DDC 23)'
                    : '3D Dewey Card Catalog Cabinet (OCLC DDC 23)'}
                </h3>
              </div>

              <div className="hidden sm:flex flex-wrap items-center gap-2">
                <span className="inline-flex items-center px-2.5 py-0.5 rounded-md bg-[#332415] border border-[#2EAF90]/40 text-[#2EAF90] font-mono text-[10px] font-bold tracking-widest uppercase">
                  3D CARD CATALOG CABINET
                </span>
              </div>

              <p className="text-[10px] sm:text-[13px] text-[#C8B9A6] leading-tight sm:leading-relaxed max-w-2xl line-clamp-1 sm:line-clamp-none">
                {isIndonesian
                  ? 'Klik salah satu dari 10 laci kayu berlabel kuningan di bawah untuk menarik laci dan memeriksa kartu indeks katalog fisik.'
                  : 'Click any of the 10 brass-labeled wooden drawers below to pull the drawer and inspect the physical catalog index card.'}
              </p>
            </div>
          </div>

          {/* Right Status Badge: Open Drawer */}
          <div className="flex items-center gap-1.5 shrink-0">
            <div className="px-2 sm:px-4 py-1 sm:py-2 rounded-lg sm:rounded-xl bg-[#140E09] border border-[#3E2C1C] text-[#E6D7C3] font-mono text-[9px] sm:text-[13px] font-semibold shadow-inner flex items-center gap-1.5 sm:gap-2">
              <span className="w-1.5 h-1.5 sm:w-2 sm:h-2 rounded-full bg-[#2EAF90] animate-pulse shrink-0" />
              <span className="whitespace-nowrap">
                {selectedMainClass
                  ? isIndonesian
                    ? `${selectedMainClass.class_range.replace('–', '-')}`
                    : `${selectedMainClass.class_range.replace('–', '-')}`
                  : isIndonesian
                  ? '000-999'
                  : '000-999'}
              </span>
              <span className="hidden sm:inline">
                {selectedMainClass
                  ? isIndonesian
                    ? `(Kelas ${selectedMainClass.display_order})`
                    : `(Class ${selectedMainClass.display_order})`
                  : ''}
              </span>
            </div>
          </div>
        </div>

        {/* 10 Wooden 3D Drawers Grid: 5 Kolom per Baris (2 Baris x 5 Laci = 10 Laci) baik di Mobile maupun Desktop */}
        <div className="mt-3 sm:mt-8 pt-2.5 sm:pt-6 grid grid-cols-5 gap-x-1.5 gap-y-3.5 sm:gap-x-3.5 sm:gap-y-7 lg:gap-x-4 lg:gap-y-8">
          {mainClasses.map((mc) => {
            const isSelected = selectedMainClass?.class_number === mc.class_number;
            const firstDigit = mc.class_number.charAt(0);
            const bookCount = (booksByClassDigit[firstDigit] || []).length;

            return (
              <DrawerCard
                key={mc.class_number}
                mc={mc}
                isSelected={isSelected}
                bookCount={bookCount}
                isIndonesian={isIndonesian}
                onSelectMainClass={onSelectMainClass}
                onPreloadMainClass={onPreloadMainClass}
              />
            );
          })}
        </div>
      </div>

      {/* Bagian Bawah: Kartu Indeks Utama Dewey Fisik (Muncul Instan 0ms dari Laci yang Dipilih) & Koleksi Kelas */}
      {selectedMainClass && (
        <div className="p-2.5 sm:p-6 lg:p-7 bg-[#18100A]/90 space-y-3.5 sm:space-y-5">
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-3.5 sm:gap-6 items-start">
            {/* KOLOM KIRI (7 Kolom): Lembar Kartu Indeks Utama Dewey Fisik */}
            <div className="lg:col-span-7 relative pt-2">
              {/* Efek Tumpukan Kertas di Belakang Kartu Indeks */}
              <div className="absolute top-0 left-3 right-3 h-4 rounded-t-2xl bg-[#EAE2CE] border-x border-t border-[#2EAF90]/40 opacity-85 pointer-events-none" />
              <div className="absolute top-1 left-1.5 right-1.5 h-4 rounded-t-2xl bg-[#F3EDE0] border-x border-t border-[#2EAF90]/50 opacity-95 pointer-events-none" />

              {/* Kartu Indeks Utama Fisik Bergaris */}
              <div
                className="relative rounded-2xl bg-[#FAF7F0] border-2 border-[#2EAF90]/65 shadow-[0_16px_36px_rgba(0,0,0,0.5)] overflow-hidden text-[#0D3222]"
                style={{
                  backgroundImage:
                    'linear-gradient(to bottom, transparent 31px, rgba(213, 203, 182, 0.55) 32px)',
                  backgroundSize: '100% 32px'
                }}
              >
                {/* Garis Margin Merah Vertikal Khas Kartu Indeks Katalog */}
                <div
                  className="absolute top-0 bottom-0 left-5 sm:left-10 w-[1.5px] bg-[#D9776C]/45 pointer-events-none"
                  aria-hidden="true"
                />

                <div className="pl-7 sm:pl-14 pr-3 sm:pr-6 py-3 sm:py-6 space-y-2 sm:space-y-4">
                  {/* Header Kartu Indeks + Stempel Otoritas OCLC DDC-23 */}
                  <div className="flex flex-row items-start justify-between gap-2 sm:gap-3 border-b border-[#DED5C3] pb-2 sm:pb-3.5">
                    <div className="space-y-0.5 sm:space-y-1 min-w-0">
                      <div className="font-mono text-[9px] sm:text-[11px] font-bold tracking-widest uppercase text-[#7A6A56] truncate">
                        {isIndonesian
                          ? `KARTU INDEKS UTAMA DEWEY • KELAS ${selectedMainClass.display_order}`
                          : `DEWEY MASTER INDEX CARD • CLASS ${selectedMainClass.display_order}`}
                      </div>
                      <h4 className="font-serif font-bold text-sm sm:text-2xl text-[#166554] leading-snug sm:leading-tight break-words line-clamp-1 sm:line-clamp-none">
                        [{selectedMainClass.class_range.replace('–', '-')}] {isIndonesian ? selectedMainClass.title_id : selectedMainClass.title_en}
                      </h4>
                      <p className="text-[11px] sm:text-sm text-[#6E5D4B] italic font-serif truncate sm:whitespace-normal">
                        {isIndonesian ? selectedMainClass.title_en : selectedMainClass.title_id}
                      </p>
                    </div>

                    <div className="flex items-center gap-1.5 sm:gap-2 self-start shrink-0">
                      <div className="px-1.5 sm:px-3 py-0.5 sm:py-1 rounded-md border sm:border-2 border-[#166554] text-[#166554] bg-[#FAF7F0]/95 font-mono text-[8.5px] sm:text-[11px] font-extrabold tracking-wider uppercase -rotate-2 shadow-2xs flex items-center gap-1 sm:gap-1.5">
                        <CheckCircle2 className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#166554] shrink-0" />
                        <span className="hidden min-[380px]:inline">
                          {isIndonesian ? 'OTORITAS OCLC DDC-23' : 'OCLC DDC-23 AUTHORITY'}
                        </span>
                        <span className="min-[380px]:hidden">DDC-23</span>
                      </div>

                      <button
                        onClick={onCloseDrawer}
                        className="p-1 sm:p-1.5 rounded-lg bg-[#EDE6D6] text-[#2E5244] hover:bg-[#166554] hover:text-white transition-colors cursor-pointer"
                        title={isIndonesian ? 'Tutup Laci Katalog' : 'Close Catalog Drawer'}
                      >
                        <X className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
                      </button>
                    </div>
                  </div>

                  {/* Deskripsi Cakupan Kelas */}
                  {selectedMainClass.description && (
                    <p className="text-[11px] sm:text-xs text-[#4A3E31] leading-snug sm:leading-relaxed bg-[#F3EDE0]/80 p-2 sm:p-3 rounded-lg sm:rounded-xl border border-[#E2D9C5] line-clamp-2 sm:line-clamp-none">
                      {selectedMainClass.description}
                    </p>
                  )}

                  {/* Filter / Pencarian Notasi di dalam Kartu Indeks */}
                  <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-1.5 sm:gap-2.5 pt-0.5 sm:pt-1">
                    <div className="flex items-center justify-between gap-2">
                      <div className="text-[10px] sm:text-[11px] font-mono font-bold text-[#166554] uppercase tracking-wider flex items-center gap-1.5">
                        <BookOpen className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#2EAF90]" />
                        <span>
                          {isIndonesian
                            ? `Daftar Notasi Kelas ${selectedMainClass.class_range.replace('–', '-')} (${fullClassReferences.length})`
                            : `Class ${selectedMainClass.class_range.replace('–', '-')} Notations (${fullClassReferences.length})`}
                        </span>
                      </div>

                      {/* Tombol Cepat Scroll Daftar Notasi (Ringkas di Mobile) */}
                      {fullClassReferences.length > 3 && (
                        <div className="inline-flex items-center rounded-lg bg-[#EDE6D6] border border-[#D5CBB8] p-0.5 gap-0.5 shrink-0 shadow-2xs">
                          <button
                            type="button"
                            onClick={() => handleStepNotationScroll('up')}
                            title={isIndonesian ? 'Scroll Daftar Notasi ke Atas' : 'Scroll Notation List Up'}
                            aria-label={isIndonesian ? 'Scroll Daftar Notasi ke Atas' : 'Scroll Notation List Up'}
                            className="w-5 h-5 flex items-center justify-center rounded-md text-[#166554] hover:bg-[#166554] hover:text-white active:scale-90 transition-all cursor-pointer"
                          >
                            <ChevronUp className="w-3 h-3 stroke-[2.5]" />
                          </button>
                          <span className="w-[1px] h-3 bg-[#D5CBB8]" aria-hidden="true" />
                          <button
                            type="button"
                            onClick={() => handleStepNotationScroll('down')}
                            title={isIndonesian ? 'Scroll Daftar Notasi ke Bawah' : 'Scroll Notation List Down'}
                            aria-label={isIndonesian ? 'Scroll Daftar Notasi ke Bawah' : 'Scroll Notation List Down'}
                            className="w-5 h-5 flex items-center justify-center rounded-md text-[#166554] hover:bg-[#166554] hover:text-white active:scale-90 transition-all cursor-pointer"
                          >
                            <ChevronDown className="w-3 h-3 stroke-[2.5]" />
                          </button>
                        </div>
                      )}
                    </div>

                    <div className="relative w-full sm:w-64">
                      <Search className="w-3.5 h-3.5 text-[#8C7B65] absolute left-3 top-1/2 -translate-y-1/2" />
                      <input
                        type="text"
                        value={fullClassSearchQuery}
                        onChange={(e) => onFullClassSearchChange(e.target.value)}
                        placeholder={
                          isIndonesian
                            ? `Filter kode/subjek ${selectedMainClass.class_number}...`
                            : `Filter ${selectedMainClass.class_number} code/subject...`
                        }
                        className="w-full pl-8 pr-7 py-1 sm:py-1.5 rounded-xl bg-white/90 border border-[#D5CBB8] text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
                      />
                      {fullClassSearchQuery && (
                        <button
                          onClick={() => onFullClassSearchChange('')}
                          className="absolute right-2 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
                        >
                          <X className="w-3.5 h-3.5" />
                        </button>
                      )}
                    </div>
                  </div>

                  {/* Daftar Notasi Hierarki di dalam Kartu Indeks (Virtualized 0ms Render) */}
                  <div
                    ref={scrollContainerRef}
                    onScroll={handleScroll}
                    className="max-h-[200px] sm:max-h-[420px] overflow-y-auto overscroll-y-contain touch-pan-y rounded-xl border border-[#DFD6C3] bg-white/85 shadow-inner"
                  >
                    {loadingFullClassReferences && fullClassReferences.length === 0 ? (
                      <div className="py-8 sm:py-12 text-center text-[#2E5244]">
                        <Loader2 className="w-5 h-5 sm:w-6 sm:h-6 animate-spin mx-auto text-[#166554] mb-2" />
                        <span className="text-xs">
                          {isIndonesian
                            ? `Memuat indeks notasi kelas ${selectedMainClass.class_range}...`
                            : `Loading notation index for class ${selectedMainClass.class_range}...`}
                        </span>
                      </div>
                    ) : fullClassReferences.length === 0 ? (
                      <div className="py-6 sm:py-10 text-center text-[#2E5244] px-4">
                        <p className="text-xs font-semibold">
                          {isIndonesian
                            ? 'Tidak ada notasi yang cocok dengan kata kunci filter.'
                            : 'No notations match the filter keyword.'}
                        </p>
                      </div>
                    ) : (
                      <div
                        style={{
                          paddingTop: `${topSpacerHeight}px`,
                          paddingBottom: `${bottomSpacerHeight}px`
                        }}
                      >
                        {visibleItems.map((item) => (
                          <NotationRow
                            key={item.id}
                            item={item}
                            isSelectedNode={selectedDetailNode?.id === item.id}
                            isIndonesian={isIndonesian}
                            onSelectDetailNode={onSelectDetailNode}
                            extractSourcePages={extractSourcePages}
                          />
                        ))}
                      </div>
                    )}
                  </div>
                </div>
              </div>
            </div>

            {/* KOLOM KANAN (5 Kolom): Koleksi Dalam Kelas + Detail Notasi Terpilih */}
            <div className="lg:col-span-5 space-y-4">
              {/* Card 1: Koleksi Naskah Dalam Kelas Ini */}
              <div className="rounded-2xl bg-[#140E09] border border-[#3E2C1C] p-4 sm:p-5 shadow-lg space-y-3.5">
                <div className="flex items-center justify-between gap-2">
                  <div>
                    <div className="font-mono text-[10px] sm:text-[11px] font-bold tracking-widest uppercase text-[#2EAF90]">
                      {isIndonesian
                        ? `KOLEKSI DALAM KELAS ${selectedMainClass.class_range.replace('–', '-')}`
                        : `COLLECTION IN CLASS ${selectedMainClass.class_range.replace('–', '-')}`}
                    </div>
                    <h5 className="font-serif font-bold text-base sm:text-lg text-[#FAF7F0] mt-0.5">
                      {activeClassBooks.length}{' '}
                      {isIndonesian
                        ? 'Naskah Terklasifikasi'
                        : activeClassBooks.length === 1
                        ? 'Classified Manuscript'
                        : 'Classified Manuscripts'}
                    </h5>
                  </div>

                  <span className="px-3 py-1 rounded-xl bg-[#166554] border border-[#34D399]/30 text-[#34D399] font-mono text-xs font-extrabold">
                    {selectedMainClass.class_number}
                  </span>
                </div>

                {activeClassBooks.length === 0 ? (
                  <div className="p-3.5 rounded-xl bg-[#1F160E] border border-[#362617] text-xs text-[#B5A48F]">
                    {isIndonesian
                      ? `Belum ada naskah buku di katalog yang memiliki nomor klasifikasi pada rentang ${selectedMainClass.class_range.replace('–', '-')}.`
                      : `No catalog manuscripts currently carry a classification number in the ${selectedMainClass.class_range.replace('–', '-')} range.`}
                  </div>
                ) : (
                  <div className="space-y-2 max-h-56 overflow-y-auto pr-1">
                    {activeClassBooks.map((book) => (
                      <div
                        key={book.id}
                        className="p-2.5 rounded-xl bg-[#21170F] border border-[#3D2B1B] hover:border-[#2EAF90]/50 transition-all flex items-center justify-between gap-2.5"
                      >
                        <div className="min-w-0">
                          <div className="flex items-center gap-2">
                            <span className="px-1.5 py-0.5 rounded bg-[#166554] text-[#2EAF90] font-mono text-[10px] font-bold shrink-0">
                              {book.ddc_number}
                            </span>
                            <span className="font-bold text-xs text-[#FAF7F0] truncate">
                              {book.title}
                            </span>
                          </div>
                          <div className="text-[11px] text-[#B5A48F] truncate mt-0.5">
                            {book.author}
                          </div>
                        </div>

                        <div className="flex items-center gap-1 shrink-0">
                          {onOpenHistoryBook && (
                            <button
                              onClick={() => onOpenHistoryBook(book)}
                              className="p-1.5 rounded-lg text-[#C8B9A6] hover:bg-[#332415] hover:text-[#2EAF90] transition-colors cursor-pointer"
                              title={isIndonesian ? 'Riwayat Audit DDC' : 'DDC Audit History'}
                            >
                              <History className="w-3.5 h-3.5" />
                            </button>
                          )}
                          {onOpenVerifyBook && (
                            <button
                              onClick={() => onOpenVerifyBook(book)}
                              className="px-2.5 py-1 rounded-lg bg-[#166554] text-white text-[10px] font-semibold hover:bg-[#166554] transition-colors cursor-pointer flex items-center gap-1"
                            >
                              <FileCheck className="w-3 h-3" />
                              <span>{isIndonesian ? 'Audit' : 'Verify'}</span>
                            </button>
                          )}
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Card 2: Detail Notasi DDC yang Dipilih */}
              {selectedDetailNode && (
                <div className="rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/50 p-4 sm:p-5 shadow-lg space-y-3.5 text-[#0D3222]">
                  <div className="flex items-start justify-between gap-2 border-b border-[#E5DEC9] pb-3">
                    <div>
                      <span className="text-[10px] font-mono font-bold uppercase tracking-wider text-[#7A6A56]">
                        {isIndonesian ? 'RINCIAN NOTASI TERPILIH' : 'SELECTED NOTATION DETAILS'}
                      </span>
                      <div className="flex items-center gap-2 mt-1">
                        <span className="font-mono font-extrabold text-base px-2.5 py-0.5 rounded-lg bg-[#166554] text-white">
                          {selectedDetailNode.ddc_code}
                        </span>
                        <span className="text-[11px] px-2 py-0.5 rounded-full bg-emerald-100 text-emerald-800 font-semibold capitalize">
                          {selectedDetailNode.reference_status}
                        </span>
                      </div>
                    </div>

                    <span className="text-[11px] font-mono font-semibold text-[#2E5244] bg-[#EDE6D6] px-2.5 py-1 rounded-lg">
                      Level {selectedDetailNode.notation_level}
                    </span>
                  </div>

                  <div className="space-y-1.5">
                    <div className="text-[11px] text-[#7A6A56] font-semibold">
                      {isIndonesian ? 'Tajuk Kanonikal (ID / EN):' : 'Canonical Heading (EN / ID):'}
                    </div>
                    <div className="font-serif font-bold text-sm text-[#166554]">
                      {isIndonesian
                        ? selectedDetailNode.canonical_heading_id
                        : selectedDetailNode.canonical_heading_en || selectedDetailNode.canonical_heading_id}
                    </div>
                    {selectedDetailNode.canonical_heading_en && (
                      <div className="text-xs text-[#2E5244] italic">
                        {isIndonesian
                          ? selectedDetailNode.canonical_heading_en
                          : selectedDetailNode.canonical_heading_id}
                      </div>
                    )}
                  </div>

                  {selectedDetailNode.notes && (
                    <div className="p-3 rounded-xl bg-white border border-[#E5DEC9] text-xs text-[#4A3E31] leading-relaxed">
                      <span className="font-bold block text-[10px] uppercase tracking-wider text-[#7A6A56] mb-1">
                        {isIndonesian ? 'Catatan Rujukan:' : 'Reference Notes:'}
                      </span>
                      {selectedDetailNode.notes}
                    </div>
                  )}

                  {isLibrarian && (
                    <div className="pt-2 border-t border-[#E5DEC9] flex flex-wrap items-center gap-2">
                      <button
                        onClick={() => onOpenEditRef(selectedDetailNode)}
                        className="py-1.5 px-3 rounded-xl bg-white border border-[#D5CBB8] text-xs font-semibold text-[#0D3222] hover:border-[#166554] transition-all flex items-center gap-1.5 cursor-pointer"
                      >
                        <Edit className="w-3.5 h-3.5 text-[#166554]" />
                        <span>{isIndonesian ? 'Edit Notasi' : 'Edit Notation'}</span>
                      </button>

                      {selectedDetailNode.notation_level < 5 && (
                        <button
                          onClick={() => onOpenAddChildRef(selectedDetailNode)}
                          className="py-1.5 px-3 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-all flex items-center gap-1.5 cursor-pointer"
                        >
                          <Plus className="w-3.5 h-3.5 text-[#2EAF90]" />
                          <span>{isIndonesian ? 'Sub-Notasi' : 'Add Sub-Notation'}</span>
                        </button>
                      )}

                      <button
                        onClick={() => onOpenDetailModal(selectedDetailNode)}
                        className="py-1.5 px-3 rounded-xl bg-[#EDE6D6] text-[#166554] text-xs font-semibold hover:bg-[#E2D8C3] transition-all flex items-center gap-1.5 ml-auto cursor-pointer"
                      >
                        <ExternalLink className="w-3.5 h-3.5" />
                        <span>{isIndonesian ? 'Detail Penuh' : 'Full Details'}</span>
                      </button>
                    </div>
                  )}
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

