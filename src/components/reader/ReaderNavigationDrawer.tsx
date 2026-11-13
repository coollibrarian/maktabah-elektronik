import React, { useState, useEffect, useRef } from 'react';
import {
  X,
  ListTree,
  Search,
  Bookmark,
  Loader2,
  Trash2,
  ChevronRight,
  AlertCircle,
  BookOpen,
  Check,
  Edit3
} from 'lucide-react';
import { BookBookmark } from '../../types/database';
import {
  PdfOutlineNode,
  InBookSearchMatch,
  findActiveOutlineItemId
} from '../../lib/reader-helpers';
import { MAX_BOOKMARK_LABEL_LENGTH } from '../../services/bookmarkService';
import { useLanguage } from '../../contexts/LanguageContext';

export type ReaderNavTab = 'toc' | 'search' | 'bookmarks';
type ReaderTheme = 'sepia' | 'light' | 'dark';

interface ReaderNavigationDrawerProps {
  isOpen: boolean;
  activeTab: ReaderNavTab;
  onTabChange: (tab: ReaderNavTab) => void;
  onClose: () => void;
  theme: ReaderTheme;
  currentPage: number;
  spreadPages: number[];
  totalPages: number;
  onJumpToPage: (page: number) => void;
  // Daftar Isi
  outlineItems: PdfOutlineNode[];
  loadingOutline: boolean;
  // Pencarian Teks
  searchQuery: string;
  onSearchQueryChange: (query: string) => void;
  searchMatches: InBookSearchMatch[];
  isIndexingText: boolean;
  indexedPageCount: number;
  hasScannedNoText: boolean;
  // Bookmark Multi-Halaman
  bookmarks: BookBookmark[];
  loadingBookmarks: boolean;
  bookmarksSyncedWithCloud: boolean;
  bookmarkError: string | null;
  onSaveBookmark: (pageNumber: number, label: string) => Promise<void>;
  onDeleteBookmark: (pageNumber: number) => Promise<void>;
}

export function ReaderNavigationDrawer({
  isOpen,
  activeTab,
  onTabChange,
  onClose,
  theme,
  currentPage,
  spreadPages,
  totalPages,
  onJumpToPage,
  outlineItems,
  loadingOutline,
  searchQuery,
  onSearchQueryChange,
  searchMatches,
  isIndexingText,
  indexedPageCount,
  hasScannedNoText,
  bookmarks,
  loadingBookmarks,
  bookmarksSyncedWithCloud,
  bookmarkError,
  onSaveBookmark,
  onDeleteBookmark
}: ReaderNavigationDrawerProps) {
  const { isIndonesian } = useLanguage();
  const searchInputRef = useRef<HTMLInputElement>(null);
  const availableSpreadPages = spreadPages.length > 0 ? spreadPages : [currentPage];

  const [selectedBookmarkPage, setSelectedBookmarkPage] = useState<number>(
    availableSpreadPages[0] || currentPage
  );
  const [bookmarkLabelInput, setBookmarkLabelInput] = useState<string>('');
  const [savingBookmark, setSavingBookmark] = useState<boolean>(false);

  // Sinkronkan halaman default bookmark saat pindah spread/halaman
  useEffect(() => {
    const fallback = availableSpreadPages[0] || currentPage;
    setSelectedBookmarkPage((prev) =>
      availableSpreadPages.includes(prev) ? prev : fallback
    );
  }, [currentPage, spreadPages.join(',')]);

  // Isi label input jika halaman yang dipilih sudah punya bookmark
  useEffect(() => {
    const existing = bookmarks.find((b) => b.page_number === selectedBookmarkPage);
    setBookmarkLabelInput(existing?.label || '');
  }, [selectedBookmarkPage, bookmarks]);

  // Fokus otomatis ke kolom pencarian saat tab Cari Kata dibuka
  useEffect(() => {
    if (isOpen && activeTab === 'search') {
      const timer = setTimeout(() => {
        searchInputRef.current?.focus();
      }, 100);
      return () => clearTimeout(timer);
    }
  }, [isOpen, activeTab]);

  if (!isOpen) return null;

  const activeOutlineId = findActiveOutlineItemId(outlineItems, currentPage);

  const surfaceStyles = {
    sepia: {
      panel: 'bg-[#211C17] border-[#3F352B] text-[#EADFCB]',
      headerBorder: 'border-[#3A3127]',
      tabBar: 'bg-[#17130F] border-[#3A3127]',
      tabActive: 'bg-[#166554] text-[#F5E6C4] shadow-xs',
      tabIdle: 'text-[#B5A892] hover:text-[#EADFCB]',
      card: 'bg-[#2B241D] border-[#3E342A]',
      rowHover: 'hover:bg-[#322A22]',
      rowActive: 'bg-[#166554]/25 text-[#6EE7B7]',
      input: 'bg-[#17130F] border-[#4A3E32] text-[#FAF4E4] placeholder:text-[#8E806C]',
      muted: 'text-[#A89A84]',
      mark: 'bg-[#F5D77F]/30 text-[#FFF2B2]',
    },
    light: {
      panel: 'bg-[#FFFFFF] border-stone-200 text-stone-900',
      headerBorder: 'border-stone-200',
      tabBar: 'bg-stone-100 border-stone-200',
      tabActive: 'bg-[#166554] text-white shadow-xs',
      tabIdle: 'text-stone-600 hover:text-stone-900',
      card: 'bg-[#FAF7F0] border-stone-200',
      rowHover: 'hover:bg-stone-100',
      rowActive: 'bg-[#166554]/10 text-[#166554]',
      input: 'bg-white border-stone-300 text-stone-900 placeholder:text-stone-400',
      muted: 'text-stone-500',
      mark: 'bg-amber-200/80 text-stone-950',
    },
    dark: {
      panel: 'bg-[#16181D] border-neutral-800 text-neutral-100',
      headerBorder: 'border-neutral-800',
      tabBar: 'bg-[#0E1014] border-neutral-800',
      tabActive: 'bg-[#2EAF90] text-[#08221A] font-bold shadow-xs',
      tabIdle: 'text-neutral-400 hover:text-neutral-100',
      card: 'bg-[#1E2128] border-neutral-800',
      rowHover: 'hover:bg-neutral-800/80',
      rowActive: 'bg-[#2EAF90]/15 text-[#2EAF90]',
      input: 'bg-[#0E1014] border-neutral-700 text-neutral-100 placeholder:text-neutral-500',
      muted: 'text-neutral-400',
      mark: 'bg-[#F5D77F]/25 text-[#FFE89E]',
    },
  }[theme];

  const handleBookmarkSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (savingBookmark) return;
    setSavingBookmark(true);
    try {
      await onSaveBookmark(selectedBookmarkPage, bookmarkLabelInput);
    } finally {
      setSavingBookmark(false);
    }
  };

  const handleSelectPageAndMaybeCloseMobile = (page: number) => {
    onJumpToPage(page);
    if (typeof window !== 'undefined' && window.innerWidth < 768) {
      onClose();
    }
  };

  const existingBookmarkOnSelected = bookmarks.find(
    (b) => b.page_number === selectedBookmarkPage
  );
  const indexPercent = totalPages > 0 ? Math.min(100, Math.round((indexedPageCount / totalPages) * 100)) : 0;

  return (
    <div
      className="fixed inset-0 z-40 flex items-end md:items-stretch md:justify-start"
      role="dialog"
      aria-modal="true"
      aria-label={isIndonesian ? 'Navigasi Naskah' : 'Manuscript Navigation'}
    >
      {/* Backdrop */}
      <div
        onClick={onClose}
        className="fixed inset-0 bg-black/50 backdrop-blur-[2px] transition-opacity"
      />

      {/* Kontainer Panel: Bottom Sheet (Mobile < 768px) / Side Drawer Kiri (Desktop/Tablet) */}
      <aside
        className={`relative z-10 w-full md:w-[360px] lg:w-[390px] h-[72vh] md:h-full rounded-t-3xl md:rounded-none md:border-r border-t md:border-t-0 shadow-2xl flex flex-col overflow-hidden ${surfaceStyles.panel}`}
      >
        {/* Drag Handle Mobile */}
        <div className="md:hidden pt-2.5 pb-1 flex justify-center shrink-0">
          <div className="w-10 h-1.5 rounded-full bg-current opacity-20" />
        </div>

        {/* Header Drawer */}
        <div className={`px-4 py-3 border-b ${surfaceStyles.headerBorder} flex items-center justify-between gap-2 shrink-0`}>
          <h3 className="text-sm font-bold tracking-tight truncate">
            {isIndonesian ? 'Navigasi Naskah' : 'Manuscript Navigation'}
          </h3>
          <button
            type="button"
            onClick={onClose}
            aria-label={isIndonesian ? 'Tutup panel navigasi' : 'Close navigation panel'}
            className={`min-h-[40px] min-w-[40px] flex items-center justify-center rounded-xl transition-colors cursor-pointer ${surfaceStyles.rowHover}`}
          >
            <X className="w-4 h-4" />
          </button>
        </div>

        {/* Tab Switcher (3 Tab Utama) */}
        <div className="px-4 py-2.5 shrink-0">
          <div className={`grid grid-cols-3 gap-1 p-1 rounded-xl border ${surfaceStyles.tabBar}`}>
            <button
              type="button"
              onClick={() => onTabChange('toc')}
              className={`min-h-[40px] px-2 rounded-lg text-xs font-semibold flex items-center justify-center gap-1.5 transition-all whitespace-nowrap cursor-pointer ${
                activeTab === 'toc' ? surfaceStyles.tabActive : surfaceStyles.tabIdle
              }`}
            >
              <ListTree className="w-3.5 h-3.5 shrink-0" />
              <span>{isIndonesian ? 'Daftar Isi' : 'Contents'}</span>
            </button>

            <button
              type="button"
              onClick={() => onTabChange('search')}
              className={`min-h-[40px] px-2 rounded-lg text-xs font-semibold flex items-center justify-center gap-1.5 transition-all whitespace-nowrap cursor-pointer ${
                activeTab === 'search' ? surfaceStyles.tabActive : surfaceStyles.tabIdle
              }`}
            >
              <Search className="w-3.5 h-3.5 shrink-0" />
              <span>{isIndonesian ? 'Cari Kata' : 'Search'}</span>
            </button>

            <button
              type="button"
              onClick={() => onTabChange('bookmarks')}
              className={`min-h-[40px] px-2 rounded-lg text-xs font-semibold flex items-center justify-center gap-1.5 transition-all whitespace-nowrap cursor-pointer ${
                activeTab === 'bookmarks' ? surfaceStyles.tabActive : surfaceStyles.tabIdle
              }`}
            >
              <Bookmark className="w-3.5 h-3.5 shrink-0" />
              <span>{isIndonesian ? 'Bookmark' : 'Bookmarks'}</span>
              {bookmarks.length > 0 && (
                <span className="font-mono tabular-nums text-[10px] opacity-80">
                  ({bookmarks.length})
                </span>
              )}
            </button>
          </div>
        </div>

        {/* Isi Tab */}
        <div className="flex-1 min-h-0 overflow-y-auto px-4 pb-5">
          {/* ---------------- TAB 1: DAFTAR ISI ---------------- */}
          {activeTab === 'toc' && (
            <div className="space-y-1">
              {loadingOutline ? (
                <div className="py-12 flex flex-col items-center justify-center gap-2.5 text-center">
                  <Loader2 className="w-6 h-6 animate-spin text-[#2EAF90]" />
                  <p className={`text-xs ${surfaceStyles.muted}`}>
                    {isIndonesian ? 'Membaca struktur bab naskah...' : 'Reading manuscript chapter structure...'}
                  </p>
                </div>
              ) : outlineItems.length === 0 ? (
                <div className={`mt-2 p-5 rounded-2xl border text-center space-y-3 ${surfaceStyles.card}`}>
                  <BookOpen className="w-8 h-8 mx-auto text-[#2EAF90] opacity-85" />
                  <div className="space-y-1">
                    <p className="text-xs font-bold">
                      {isIndonesian ? 'Daftar Isi Otomatis Tidak Tersedia' : 'Automatic Table of Contents Unavailable'}
                    </p>
                    <p className={`text-[11px] leading-relaxed ${surfaceStyles.muted}`}>
                      {isIndonesian
                        ? 'Naskah PDF ini tidak menyematkan metadata bab. Anda dapat mencari kata kunci langsung di dalam teks naskah.'
                        : 'This PDF manuscript does not embed chapter metadata. You can search keywords directly within the text.'}
                    </p>
                  </div>
                  <button
                    type="button"
                    onClick={() => onTabChange('search')}
                    className="min-h-[40px] px-4 py-2 rounded-xl bg-[#166554] text-white text-xs font-semibold inline-flex items-center gap-1.5 hover:bg-[#0D3222] transition-colors cursor-pointer"
                  >
                    <Search className="w-3.5 h-3.5" />
                    <span>{isIndonesian ? 'Buka Pencarian Kata' : 'Open Text Search'}</span>
                  </button>
                </div>
              ) : (
                <ul className="divide-y divide-current/10">
                  {outlineItems.map((item) => {
                    const isActive = item.id === activeOutlineId;
                    const indentPx = Math.min(4, item.level) * 14;
                    return (
                      <li key={item.id}>
                        <button
                          type="button"
                          disabled={item.pageNumber === null}
                          onClick={() => {
                            if (item.pageNumber !== null) {
                              handleSelectPageAndMaybeCloseMobile(item.pageNumber);
                            }
                          }}
                          style={{ paddingLeft: `${12 + indentPx}px` }}
                          className={`w-full min-h-[44px] pr-3 py-2.5 rounded-xl flex items-center justify-between gap-3 text-left transition-colors cursor-pointer disabled:opacity-50 ${
                            isActive ? surfaceStyles.rowActive : surfaceStyles.rowHover
                          }`}
                        >
                          <div className="flex items-center gap-2 min-w-0 flex-1">
                            <ChevronRight
                              className={`w-3.5 h-3.5 shrink-0 transition-transform ${
                                isActive ? 'text-[#2EAF90]' : 'opacity-45'
                              }`}
                            />
                            <span
                              className={`text-xs leading-snug line-clamp-2 ${
                                item.level === 0 ? 'font-semibold' : 'font-normal'
                              }`}
                            >
                              {item.title}
                            </span>
                          </div>
                          {item.pageNumber !== null && (
                            <span className={`text-[11px] font-mono tabular-nums shrink-0 ${surfaceStyles.muted}`}>
                              {isIndonesian ? 'Hal.' : 'p.'} {item.pageNumber}
                            </span>
                          )}
                        </button>
                      </li>
                    );
                  })}
                </ul>
              )}
            </div>
          )}

          {/* ---------------- TAB 2: PENCARIAN KATA ---------------- */}
          {activeTab === 'search' && (
            <div className="space-y-3">
              <div className="relative">
                <Search className={`w-4 h-4 absolute left-3 top-1/2 -translate-y-1/2 ${surfaceStyles.muted}`} />
                <input
                  ref={searchInputRef}
                  type="text"
                  value={searchQuery}
                  onChange={(e) => onSearchQueryChange(e.target.value)}
                  placeholder={isIndonesian ? 'Ketik kata kunci (Latin / Arab)...' : 'Type keyword (Latin / Arabic)...'}
                  className={`w-full min-h-[44px] pl-9 pr-9 py-2 rounded-xl border text-xs focus:outline-none focus:border-[#2EAF90] ${surfaceStyles.input}`}
                />
                {searchQuery && (
                  <button
                    type="button"
                    onClick={() => onSearchQueryChange('')}
                    aria-label={isIndonesian ? 'Hapus kata kunci' : 'Clear keyword'}
                    className={`absolute right-1.5 top-1/2 -translate-y-1/2 min-h-[34px] min-w-[34px] flex items-center justify-center rounded-lg ${surfaceStyles.rowHover} cursor-pointer`}
                  >
                    <X className="w-3.5 h-3.5" />
                  </button>
                )}
              </div>

              {/* Progres Pemindaian Teks Naskah */}
              {isIndexingText && (
                <div className={`p-3 rounded-xl border space-y-1.5 ${surfaceStyles.card}`}>
                  <div className="flex items-center justify-between text-[11px]">
                    <span className="flex items-center gap-1.5 font-medium">
                      <Loader2 className="w-3.5 h-3.5 animate-spin text-[#2EAF90]" />
                      <span>{isIndonesian ? 'Memindai teks halaman...' : 'Scanning page text...'}</span>
                    </span>
                    <span className="font-mono tabular-nums opacity-80">
                      {indexedPageCount} / {totalPages}
                    </span>
                  </div>
                  <div className="w-full h-1.5 rounded-full bg-black/20 overflow-hidden">
                    <div
                      className="h-full bg-[#2EAF90] transition-all duration-200"
                      style={{ width: `${indexPercent}%` }}
                    />
                  </div>
                </div>
              )}

              {/* Status Kosong / Hasil Pencarian */}
              {searchQuery.trim().length < 2 ? (
                <div className={`p-4 rounded-2xl border text-xs leading-relaxed ${surfaceStyles.card} ${surfaceStyles.muted}`}>
                  {isIndonesian
                    ? `Masukkan minimal 2 karakter untuk mencari istilah, bab, atau kalimat di seluruh ${totalPages || '-'} halaman naskah. Mendukung pencocokan teks Arab tanpa harus mengetik harakat.`
                    : `Enter at least 2 characters to search terms, chapters, or phrases across ${totalPages || '-'} manuscript pages. Supports Arabic text matching without diacritics.`}
                </div>
              ) : hasScannedNoText && !isIndexingText ? (
                <div className={`p-4 rounded-2xl border text-center space-y-2 ${surfaceStyles.card}`}>
                  <AlertCircle className="w-6 h-6 mx-auto text-amber-400" />
                  <p className="text-xs font-bold">
                    {isIndonesian ? 'Naskah Berupa Gambar / Scan' : 'Scanned Image Manuscript'}
                  </p>
                  <p className={`text-[11px] leading-relaxed ${surfaceStyles.muted}`}>
                    {isIndonesian
                      ? 'PDF ini tidak memiliki lapisan teks yang dapat dicari. Gunakan Daftar Isi atau navigasi halaman manual.'
                      : 'This PDF has no searchable text layer. Please use the Table of Contents or manual page navigation.'}
                  </p>
                </div>
              ) : searchMatches.length === 0 && !isIndexingText ? (
                <div className={`p-5 rounded-2xl border text-center space-y-1.5 ${surfaceStyles.card}`}>
                  <p className="text-xs font-bold">
                    {isIndonesian ? 'Kata Kunci Tidak Ditemukan' : 'Keyword Not Found'}
                  </p>
                  <p className={`text-[11px] ${surfaceStyles.muted}`}>
                    {isIndonesian
                      ? <>Tidak ditemukan kecocokan untuk &ldquo;{searchQuery.trim()}&rdquo; dalam naskah ini.</>
                      : <>No matches found for &ldquo;{searchQuery.trim()}&rdquo; in this manuscript.</>}
                  </p>
                </div>
              ) : (
                <div className="space-y-2">
                  <div className={`flex items-center justify-between text-[11px] px-1 ${surfaceStyles.muted}`}>
                    <span>{isIndonesian ? 'Ditemukan pada naskah' : 'Found in manuscript'}</span>
                    <span className="font-mono tabular-nums font-semibold">
                      {searchMatches.length} {isIndonesian ? 'kecocokan' : 'matches'}
                    </span>
                  </div>
                  <ul className="space-y-1.5">
                    {searchMatches.map((m) => (
                      <li key={m.id}>
                        <button
                          type="button"
                          onClick={() => handleSelectPageAndMaybeCloseMobile(m.pageNumber)}
                          className={`w-full min-h-[44px] p-3 rounded-xl border text-left transition-colors cursor-pointer space-y-1 ${surfaceStyles.card} ${surfaceStyles.rowHover}`}
                        >
                          <div className="flex items-center justify-between text-[11px]">
                            <span className="font-mono tabular-nums font-bold text-[#2EAF90]">
                              {isIndonesian ? 'Halaman' : 'Page'} {m.pageNumber}
                            </span>
                            <ChevronRight className="w-3.5 h-3.5 opacity-50" />
                          </div>
                          <p className="text-xs leading-relaxed break-words">
                            <span>{m.before}</span>
                            <mark className={`px-0.5 rounded font-semibold ${surfaceStyles.mark}`}>
                              {m.match}
                            </mark>
                            <span>{m.after}</span>
                          </p>
                        </button>
                      </li>
                    ))}
                  </ul>
                </div>
              )}
            </div>
          )}

          {/* ---------------- TAB 3: BOOKMARK MULTI-HALAMAN ---------------- */}
          {activeTab === 'bookmarks' && (
            <div className="space-y-4">
              {/* Form Tambah / Perbarui Bookmark Halaman Aktif */}
              <form
                onSubmit={handleBookmarkSubmit}
                className={`p-3.5 rounded-2xl border space-y-3 ${surfaceStyles.card}`}
              >
                <div className="flex items-center justify-between gap-2">
                  <span className="text-xs font-bold">
                    {existingBookmarkOnSelected
                      ? isIndonesian
                        ? 'Perbarui Penanda'
                        : 'Update Bookmark'
                      : isIndonesian
                      ? 'Tandai Halaman'
                      : 'Bookmark Page'}
                  </span>
                  {availableSpreadPages.length > 1 ? (
                    <div className={`flex items-center gap-1 p-0.5 rounded-lg border ${surfaceStyles.tabBar}`}>
                      {availableSpreadPages.map((p) => (
                        <button
                          key={p}
                          type="button"
                          onClick={() => setSelectedBookmarkPage(p)}
                          className={`px-2.5 py-1 rounded-md text-[11px] font-mono tabular-nums font-semibold transition-colors cursor-pointer ${
                            selectedBookmarkPage === p ? surfaceStyles.tabActive : surfaceStyles.tabIdle
                          }`}
                        >
                          {isIndonesian ? 'Hal.' : 'p.'} {p}
                        </button>
                      ))}
                    </div>
                  ) : (
                    <span className="text-[11px] font-mono tabular-nums font-bold text-[#2EAF90]">
                      {isIndonesian ? 'Hal.' : 'p.'} {selectedBookmarkPage}
                    </span>
                  )}
                </div>

                <div className="space-y-1.5">
                  <input
                    type="text"
                    maxLength={MAX_BOOKMARK_LABEL_LENGTH}
                    value={bookmarkLabelInput}
                    onChange={(e) => setBookmarkLabelInput(e.target.value)}
                    placeholder={
                      isIndonesian
                        ? 'Catatan singkat (opsional, maks. 160 huruf)...'
                        : 'Short note (optional, max 160 chars)...'
                    }
                    className={`w-full min-h-[44px] px-3 py-2 rounded-xl border text-xs focus:outline-none focus:border-[#2EAF90] ${surfaceStyles.input}`}
                  />
                  <div className={`flex items-center justify-between text-[10px] ${surfaceStyles.muted}`}>
                    <span>
                      {bookmarksSyncedWithCloud
                        ? isIndonesian
                          ? 'Tersinkron ke akun Anda'
                          : 'Synced to your account'
                        : isIndonesian
                        ? 'Tersimpan di perangkat sesi ini'
                        : 'Saved on this session device'}
                    </span>
                    <span className="font-mono tabular-nums">
                      {bookmarkLabelInput.length}/{MAX_BOOKMARK_LABEL_LENGTH}
                    </span>
                  </div>
                </div>

                <div className="flex items-center gap-2">
                  <button
                    type="submit"
                    disabled={savingBookmark}
                    className="flex-1 min-h-[44px] px-4 py-2 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center justify-center gap-1.5 transition-colors disabled:opacity-50 cursor-pointer"
                  >
                    {savingBookmark ? (
                      <Loader2 className="w-3.5 h-3.5 animate-spin" />
                    ) : existingBookmarkOnSelected ? (
                      <Check className="w-3.5 h-3.5" />
                    ) : (
                      <Bookmark className="w-3.5 h-3.5" />
                    )}
                    <span>
                      {existingBookmarkOnSelected
                        ? isIndonesian
                          ? `Simpan Hal. ${selectedBookmarkPage}`
                          : `Save p. ${selectedBookmarkPage}`
                        : isIndonesian
                        ? `Tandai Hal. ${selectedBookmarkPage}`
                        : `Bookmark p. ${selectedBookmarkPage}`}
                    </span>
                  </button>

                  {existingBookmarkOnSelected && (
                    <button
                      type="button"
                      disabled={savingBookmark}
                      onClick={async () => {
                        setSavingBookmark(true);
                        try {
                          await onDeleteBookmark(selectedBookmarkPage);
                        } finally {
                          setSavingBookmark(false);
                        }
                      }}
                      title={isIndonesian ? 'Hapus penanda halaman ini' : 'Delete this page bookmark'}
                      aria-label={
                        isIndonesian
                          ? `Hapus penanda halaman ${selectedBookmarkPage}`
                          : `Delete bookmark page ${selectedBookmarkPage}`
                      }
                      className="min-h-[44px] min-w-[44px] px-3 rounded-xl border border-red-500/35 bg-red-500/10 text-red-400 hover:bg-red-500/20 flex items-center justify-center transition-colors cursor-pointer"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  )}
                </div>
              </form>

              {bookmarkError && (
                <div className="p-2.5 rounded-xl border border-amber-500/35 bg-amber-500/10 text-amber-300 text-[11px] flex items-start gap-2">
                  <AlertCircle className="w-3.5 h-3.5 shrink-0 mt-0.5" />
                  <span>{bookmarkError}</span>
                </div>
              )}

              {/* Daftar Bookmark Tersimpan */}
              {loadingBookmarks ? (
                <div className="py-8 flex items-center justify-center gap-2 text-xs">
                  <Loader2 className="w-4 h-4 animate-spin text-[#2EAF90]" />
                  <span className={surfaceStyles.muted}>
                    {isIndonesian ? 'Memuat penanda tersimpan...' : 'Loading saved bookmarks...'}
                  </span>
                </div>
              ) : bookmarks.length === 0 ? (
                <div className={`p-5 rounded-2xl border text-center space-y-1.5 ${surfaceStyles.card}`}>
                  <Bookmark className="w-7 h-7 mx-auto text-[#2EAF90] opacity-75" />
                  <p className="text-xs font-bold">
                    {isIndonesian ? 'Belum Ada Halaman Ditandai' : 'No Bookmarked Pages Yet'}
                  </p>
                  <p className={`text-[11px] leading-relaxed ${surfaceStyles.muted}`}>
                    {isIndonesian
                      ? 'Tandai beberapa halaman penting sekaligus agar mudah dibuka kembali kapan saja.'
                      : 'Bookmark important pages to easily revisit them anytime.'}
                  </p>
                </div>
              ) : (
                <ul className="space-y-1.5">
                  {bookmarks.map((bm) => {
                    const isActive = availableSpreadPages.includes(bm.page_number);
                    return (
                      <li
                        key={`${bm.book_id}-${bm.page_number}`}
                        className={`rounded-xl border transition-colors flex items-stretch overflow-hidden ${
                          isActive ? surfaceStyles.rowActive : surfaceStyles.card
                        }`}
                      >
                        <button
                          type="button"
                          onClick={() => handleSelectPageAndMaybeCloseMobile(bm.page_number)}
                          className={`flex-1 min-h-[48px] px-3 py-2.5 text-left flex items-center justify-between gap-2 transition-colors cursor-pointer ${surfaceStyles.rowHover}`}
                        >
                          <div className="min-w-0 flex-1 space-y-0.5">
                            <div className="flex items-center gap-2">
                              <span className="text-xs font-mono tabular-nums font-bold text-[#2EAF90]">
                                {isIndonesian ? 'Halaman' : 'Page'} {bm.page_number}
                              </span>
                              {isActive && (
                                <span className={`text-[10px] font-medium ${surfaceStyles.muted}`}>
                                  · {isIndonesian ? 'Sedang dibuka' : 'Currently open'}
                                </span>
                              )}
                            </div>
                            <p className={`text-xs truncate ${bm.label ? '' : surfaceStyles.muted}`}>
                              {bm.label || (isIndonesian ? 'Tanpa catatan' : 'No note')}
                            </p>
                          </div>
                          <Edit3 className="w-3.5 h-3.5 opacity-45 shrink-0" />
                        </button>
                        <button
                          type="button"
                          onClick={() => onDeleteBookmark(bm.page_number)}
                          aria-label={
                            isIndonesian
                              ? `Hapus bookmark halaman ${bm.page_number}`
                              : `Delete bookmark page ${bm.page_number}`
                          }
                          title={isIndonesian ? 'Hapus bookmark' : 'Delete bookmark'}
                          className={`min-w-[44px] flex items-center justify-center border-l border-current/10 hover:bg-red-500/15 hover:text-red-400 transition-colors cursor-pointer ${surfaceStyles.muted}`}
                        >
                          <Trash2 className="w-3.5 h-3.5" />
                        </button>
                      </li>
                    );
                  })}
                </ul>
              )}
            </div>
          )}
        </div>
      </aside>
    </div>
  );
}
