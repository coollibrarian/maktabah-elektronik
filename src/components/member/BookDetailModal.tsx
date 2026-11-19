import React, { useState, useEffect, useRef } from 'react';
import { 
  X, 
  BookOpen, 
  Bookmark, 
  Heart, 
  Binary, 
  Loader2,
  Check,
  BookmarkCheck,
  Quote,
  Rotate3D,
  RotateCcw,
  Compass,
  ChevronRight,
  Download,
  HardDrive,
  Trash2,
  Lock
} from 'lucide-react';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { formatBookLanguageLabel, RelatedBookMatch } from '../../lib/catalog-helpers';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { CitationModal } from '../common/CitationModal';
import { useLanguage } from '../../contexts/LanguageContext';
import { Css3DBook } from '../3d/Css3DBook';
import { getSyncCachedCoverUrl, resolveBookCoverSignedUrl } from '../common/BookCoverImage';
import { batchResolveBookCoverUrls } from '../../lib/mediaPreloadCache';
import {
  VAULT_UPDATED_EVENT,
  VaultBookEntry,
  VaultDownloadProgress,
  formatBytesLabel,
  localFileVault
} from '../../lib/platform/localFileVault';

interface BookDetailModalProps {
  book: Book;
  userId?: string;
  isSavedInLibrary: boolean;
  isFavourite: boolean;
  onClose: () => void;
  onToggleLibrary: (bookId: string) => Promise<void> | void;
  onToggleFavourite: (bookId: string) => Promise<void> | void;
  onReadBook: (book: Book, startPage?: number) => void;
  onSelectBook?: (book: Book) => void;
}

export function BookDetailModal({
  book,
  userId,
  isSavedInLibrary,
  isFavourite,
  onClose,
  onToggleLibrary,
  onToggleFavourite,
  onReadBook,
  onSelectBook
}: BookDetailModalProps) {
  const { t, isIndonesian } = useLanguage();
  const [hydratedBook, setHydratedBook] = useState<Book>(book);
  const [loadingDescription, setLoadingDescription] = useState<boolean>(
    () => book.description === undefined
  );
  const [coverUrl, setCoverUrl] = useState<string | null>(() => getSyncCachedCoverUrl(book.cover_path));
  const [loadingCover, setLoadingCover] = useState(false);
  const [loadingLibrary, setLoadingLibrary] = useState(false);
  const [loadingFavourite, setLoadingFavourite] = useState(false);
  const [showCitationModal, setShowCitationModal] = useState(false);
  const [readingProgress, setReadingProgress] = useState<BookReadingProgress | null>(() =>
    readingProgressService.getProgress(book.id, userId)
  );
  const [relatedMatches, setRelatedMatches] = useState<RelatedBookMatch<Book>[]>([]);
  const [relatedCovers, setRelatedCovers] = useState<Record<string, string | null>>({});
  const [loadingRelated, setLoadingRelated] = useState(false);

  // State Brankas PDF Offline Terenkripsi
  const [vaultEntry, setVaultEntry] = useState<VaultBookEntry | null>(() =>
    userId ? localFileVault.getVaultEntry(userId, book.id) : null
  );
  const [isDownloadingOffline, setIsDownloadingOffline] = useState(false);
  const [downloadProgress, setDownloadProgress] = useState<VaultDownloadProgress | null>(null);
  const [offlineFeedback, setOfflineFeedback] = useState<{ text: string; error?: boolean } | null>(null);
  const downloadAbortRef = useRef<AbortController | null>(null);

  useEffect(() => {
    const refreshVault = () => {
      setVaultEntry(userId ? localFileVault.getVaultEntry(userId, book.id) : null);
    };
    refreshVault();
    window.addEventListener(VAULT_UPDATED_EVENT, refreshVault);
    return () => {
      window.removeEventListener(VAULT_UPDATED_EVENT, refreshVault);
      downloadAbortRef.current?.abort();
    };
  }, [userId, book.id]);

  const handleSaveOffline = async () => {
    if (!userId || !hydratedBook.pdf_path || isDownloadingOffline) return;
    setOfflineFeedback(null);
    setIsDownloadingOffline(true);
    setDownloadProgress({ loaded: 0, total: null, percent: 5 });

    const controller = new AbortController();
    downloadAbortRef.current = controller;

    try {
      const res = await localFileVault.downloadAndSaveBookToVault(userId, hydratedBook, {
        savedMode: 'manual_offline',
        signal: controller.signal,
        onProgress: (p) => setDownloadProgress(p)
      });

      if (res.saved && res.entry) {
        setVaultEntry(res.entry);
        setOfflineFeedback({
          text: isIndonesian
            ? `Tersimpan terenkripsi (${formatBytesLabel(res.entry.encryptedSizeBytes)}). Siap dibaca offline!`
            : `Saved encrypted (${formatBytesLabel(res.entry.encryptedSizeBytes)}). Ready offline!`
        });
      } else if (res.reason !== 'aborted') {
        setOfflineFeedback({
          text:
            res.error ||
            (isIndonesian ? 'Gagal menyimpan naskah offline.' : 'Failed to save book offline.'),
          error: true
        });
      }
    } finally {
      downloadAbortRef.current = null;
      setIsDownloadingOffline(false);
      setDownloadProgress(null);
    }
  };

  const handleCancelOfflineDownload = () => {
    downloadAbortRef.current?.abort();
  };

  const handleRemoveOfflineCopy = async () => {
    if (!userId) return;
    await localFileVault.removeBookFromVault(userId, book.id);
    setVaultEntry(null);
    setOfflineFeedback({
      text: isIndonesian ? 'Salinan lokal dihapus dari perangkat.' : 'Local offline copy removed.'
    });
  };

  // State interaksi 3D untuk cover modal
  const modalScrollRef = useRef<HTMLDivElement>(null);
  const containerRef = useRef<HTMLDivElement>(null);
  const [isHovered, setIsHovered] = useState(false);
  const [isRotateActive, setIsRotateActive] = useState(false);
  const [customYAngle, setCustomYAngle] = useState(0);
  const [isDragging, setIsDragging] = useState(false);
  const [dragStartX, setDragStartX] = useState(0);

  useEffect(() => {
    setHydratedBook(book);
    setReadingProgress(readingProgressService.getProgress(book.id, userId));

    if (book.description !== undefined) {
      setLoadingDescription(false);
      return;
    }

    let isMounted = true;
    setLoadingDescription(true);
    catalogService
      .getBookById(book.id)
      .then((res) => {
        if (!isMounted || !res.book) return;
        setHydratedBook(res.book);
      })
      .finally(() => {
        if (isMounted) setLoadingDescription(false);
      });

    return () => {
      isMounted = false;
    };
  }, [book, userId]);

  useEffect(() => {
    let isMounted = true;
    async function loadCover() {
      if (book.cover_path) {
        const cached = getSyncCachedCoverUrl(book.cover_path);
        if (cached) {
          setCoverUrl(cached);
          return;
        }
        setLoadingCover(true);
        const signed = await resolveBookCoverSignedUrl(book.cover_path);
        if (isMounted) {
          setCoverUrl(signed);
          setLoadingCover(false);
        }
      } else {
        setCoverUrl(null);
      }
    }
    loadCover();
    return () => {
      isMounted = false;
    };
  }, [book.cover_path]);

  useEffect(() => {
    let isMounted = true;
    async function loadRelatedBooks() {
      setLoadingRelated(true);
      try {
        const matches = await catalogService.getRelatedBooks(book, 4);
        if (!isMounted) return;
        setRelatedMatches(matches);

        const coverPaths = matches
          .map((m) => m.book.cover_path)
          .filter((p): p is string => Boolean(p));
        const resolvedByPath =
          coverPaths.length > 0
            ? await batchResolveBookCoverUrls(coverPaths, { waitForPixels: false })
            : {};
        const initialMap: Record<string, string | null> = {};
        matches.forEach((m) => {
          if (!m.book.cover_path) return;
          initialMap[m.book.id] =
            getSyncCachedCoverUrl(m.book.cover_path) || resolvedByPath[m.book.cover_path] || null;
        });
        if (isMounted) {
          setRelatedCovers(initialMap);
        }
      } catch {
        if (isMounted) setRelatedMatches([]);
      } finally {
        if (isMounted) setLoadingRelated(false);
      }
    }
    loadRelatedBooks();
    return () => {
      isMounted = false;
    };
  }, [book.id, book.ddc_number, book.category_id]);

  const handleToggleLib = async () => {
    if (loadingLibrary) return;
    setLoadingLibrary(true);
    try {
      await onToggleLibrary(book.id);
    } finally {
      setLoadingLibrary(false);
    }
  };

  const handleToggleFav = async () => {
    if (loadingFavourite) return;
    setLoadingFavourite(true);
    try {
      await onToggleFavourite(book.id);
    } finally {
      setLoadingFavourite(false);
    }
  };

  const [touchStartY3D, setTouchStartY3D] = useState(0);

  const handleMouseEnter3D = () => {
    setIsHovered(true);
  };

  const handleMouseLeave3D = () => {
    setIsHovered(false);
    setIsDragging(false);
  };

  // Tangani gestur sentuh (Touch) pada mobile tanpa mengganggu scroll native browser
  const handleTouchStart3D = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0) {
      const touch = e.touches[0];
      setDragStartX(touch.clientX);
      setTouchStartY3D(touch.clientY);
      if (isRotateActive) {
        setIsDragging(true);
      }
    }
  };

  const handleTouchMove3D = (e: React.TouchEvent<HTMLDivElement>) => {
    if (e.touches.length > 0) {
      const touch = e.touches[0];
      const deltaX = touch.clientX - dragStartX;
      const deltaY = touch.clientY - touchStartY3D;

      if (isRotateActive && isDragging && Math.abs(deltaX) > Math.abs(deltaY)) {
        setCustomYAngle(prev => (prev + deltaX * 0.8) % 360);
        setDragStartX(touch.clientX);
      }
    }
  };

  const handleTouchEnd3D = () => {
    setIsDragging(false);
    setTimeout(() => {
      setIsHovered(false);
    }, 200);
  };

  const handleToggleRotate3D = (e: React.MouseEvent) => {
    e.stopPropagation();
    if (!isRotateActive) {
      setIsRotateActive(true);
      setCustomYAngle(prev => (prev === 0 ? 45 : (prev + 45) % 360));
    } else {
      const nextAngle = (customYAngle + 45) % 360;
      if (nextAngle === 0) {
        setIsRotateActive(false);
        setCustomYAngle(0);
      } else {
        setCustomYAngle(nextAngle);
      }
    }
  };

  const handleReset3D = (e: React.MouseEvent) => {
    e.stopPropagation();
    setIsRotateActive(false);
    setCustomYAngle(0);
  };

  const handleMouseDown3D = (e: React.MouseEvent) => {
    if (!isRotateActive) return;
    setIsDragging(true);
    setDragStartX(e.clientX);
  };

  const handleMouseMoveDrag3D = (e: React.MouseEvent) => {
    if (!isDragging || !isRotateActive) return;
    const deltaX = e.clientX - dragStartX;
    setCustomYAngle(prev => (prev + deltaX * 0.8) % 360);
    setDragStartX(e.clientX);
  };

  const handleMouseUp3D = () => {
    setIsDragging(false);
  };

  return (
    <div className="fixed inset-0 bg-black/60 z-50 flex items-center justify-center p-2.5 sm:p-5 overscroll-contain">
      <div
        ref={modalScrollRef}
        className="bg-white rounded-2xl sm:rounded-3xl max-w-2xl w-full max-h-[calc(100dvh-1.25rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain shadow-xl border border-[#2EAF90]/25 flex flex-col justify-between"
      >
        <div className="p-5 sm:p-7 space-y-6">
          {/* Header Modal */}
          <div className="flex items-start justify-between gap-3 pb-4 border-b border-[#2EAF90]/15">
            <div className="min-w-0">
              <span className="inline-block text-[10px] font-semibold uppercase tracking-widest text-[#166554] mb-1.5">
                {book.category?.name || t('catalogGeneral')}
              </span>
              <h2 className="text-xl md:text-2xl font-bold font-serif text-[#0D3222] leading-snug break-words">
                {book.title}
              </h2>
              {book.subtitle && book.subtitle.trim() && (
                <p
                  data-testid="detail-book-subtitle"
                  className="text-xs sm:text-sm font-serif italic text-[#2E5244] mt-1 leading-snug break-words"
                >
                  {book.subtitle}
                </p>
              )}
              <div className="flex flex-wrap items-center gap-x-2.5 gap-y-1 text-xs text-[#2E5244] mt-2 font-medium">
                <span>
                  {t('authorPrefix')} <span className="font-semibold text-[#0D3222]">{book.author}</span>
                </span>
                {book.translator && book.translator.trim() && (
                  <span className="text-[#2E5244]">
                    · {t('translatorLabel')}: <span className="font-semibold text-[#0D3222]">{book.translator}</span>
                  </span>
                )}
              </div>
            </div>
            <button
              type="button"
              onClick={onClose}
              className="p-2 rounded-xl text-gray-400 hover:text-[#0D3222] hover:bg-[#FAF7F0] transition-colors cursor-pointer touch-manipulation shrink-0"
              aria-label={isIndonesian ? 'Tutup' : 'Close'}
            >
              <X className="w-5 h-5" />
            </button>
          </div>

          {/* Konten 2 Kolom: Cover 3D & Detail Bibliografi */}
          <div className="flex flex-col sm:flex-row gap-6">
            {/* Sampul Buku 3D Realistis & Interaktif */}
            <div 
              ref={containerRef}
              onMouseEnter={handleMouseEnter3D}
              onMouseLeave={handleMouseLeave3D}
              onTouchStart={handleTouchStart3D}
              onTouchMove={handleTouchMove3D}
              onTouchEnd={handleTouchEnd3D}
              className="w-full sm:w-52 aspect-[3/4] min-h-[240px] sm:min-h-[270px] rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 p-3 flex flex-col justify-between overflow-hidden perspective-1000 shrink-0 relative select-none touch-pan-y touch-manipulation"
            >
              {/* Header Canvas 3D: Tombol Putar 3D & Reset */}
              <div className="flex items-center justify-between gap-1 z-30">
                <span className="text-[10px] font-semibold text-[#166554] uppercase tracking-wider">
                  3D Preview
                </span>
                <div className="flex items-center space-x-1">
                  {isRotateActive && (
                    <button
                      type="button"
                      onClick={handleReset3D}
                      className="p-1 rounded-md text-[#2E5244] hover:text-[#166554] hover:bg-white transition-colors text-[10px] font-semibold flex items-center cursor-pointer"
                      title={t('reset3D')}
                    >
                      <RotateCcw className="w-3 h-3 text-[#2EAF90]" />
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={handleToggleRotate3D}
                    className={`px-2 py-0.5 rounded-md text-[10px] font-semibold flex items-center space-x-1 transition-colors border cursor-pointer ${
                      isRotateActive
                        ? 'bg-[#166554] text-[#2EAF90] border-[#166554]'
                        : 'bg-white text-[#2E5244] hover:text-[#166554] border-[#2EAF90]/25'
                    }`}
                    title={isRotateActive ? `${t('mode3DActive')} (${Math.round(customYAngle)}°)` : t('rotate3D')}
                  >
                    <Rotate3D className={`w-3 h-3 ${isRotateActive ? 'text-[#2EAF90]' : 'text-[#166554]'}`} />
                    <span className="tabular-nums">{isRotateActive ? `${Math.round(customYAngle)}°` : t('rotate3D')}</span>
                  </button>
                </div>
              </div>

              {/* Area 3D Viewer */}
              <div 
                className="relative flex-1 flex items-center justify-center w-full h-full cursor-grab active:cursor-grabbing my-2"
                onMouseDown={handleMouseDown3D}
                onMouseMove={handleMouseMoveDrag3D}
                onMouseUp={handleMouseUp3D}
              >
                {loadingCover ? (
                  <Loader2 className="w-8 h-8 animate-spin text-[#166554]" />
                ) : (
                  <Css3DBook
                    book={book}
                    coverUrl={coverUrl}
                    isHovered={isHovered}
                    isDragging={isDragging}
                    customYAngle={customYAngle}
                    scaleClassName="scale-[0.58] sm:scale-[0.62]"
                  />
                )}
              </div>

              {/* Sub-caption Bawah Canvas 3D */}
              <div className="text-center pt-1.5 border-t border-[#2EAF90]/15 z-30">
                <span className="text-[10px] font-medium text-[#2E5244]">
                  {isRotateActive
                    ? `${t('mode3DActive')} (${Math.round(customYAngle)}°)`
                    : isIndonesian
                    ? 'Hover & Putar 3D'
                    : 'Hover & Rotate 3D'}
                </span>
              </div>
            </div>

            {/* Spesifikasi Buku */}
            <div className="flex-1 space-y-3.5 text-xs min-w-0">
              <dl className="grid grid-cols-2 gap-x-4 gap-y-2.5 p-3.5 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20">
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('publisherLabel')}</dt>
                  <dd className="font-semibold text-[#0D3222] break-words mt-0.5">{book.publisher || '-'}</dd>
                </div>
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('publicationYearLabel')}</dt>
                  <dd className="font-semibold font-mono tabular-nums text-[#0D3222] mt-0.5">{book.publication_year || '-'}</dd>
                </div>
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('isbnLabel')}</dt>
                  <dd className="font-semibold font-mono tabular-nums text-[#0D3222] break-all mt-0.5">{book.isbn || '-'}</dd>
                </div>
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('pagesLabel')}</dt>
                  <dd className="font-semibold tabular-nums text-[#0D3222] mt-0.5">{book.page_count ? `${book.page_count} ${t('pageProgress')}` : '-'}</dd>
                </div>
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('languageLabel')}</dt>
                  <dd data-testid="detail-book-language" className="font-semibold text-[#0D3222] mt-0.5">
                    {formatBookLanguageLabel(book.language, isIndonesian)}
                  </dd>
                </div>
                <div>
                  <dt className="text-[10px] text-[#2E5244]">{t('translatorLabel')}</dt>
                  <dd data-testid="detail-book-translator" className="font-semibold text-[#0D3222] break-words mt-0.5">
                    {book.translator?.trim() || '-'}
                  </dd>
                </div>
                <div className="col-span-2 pt-2 border-t border-[#2EAF90]/15">
                  <dt className="text-[10px] text-[#2E5244]">
                    {isIndonesian ? 'Judul Asli (Apabila Terjemahan)' : 'Original Title (If Translated)'}
                  </dt>
                  <dd data-testid="detail-book-original-title" className="font-semibold text-[#0D3222] break-words mt-0.5">
                    {book.original_title?.trim() || '-'}
                  </dd>
                </div>
              </dl>

              {/* Info DDC */}
              {book.ddc_number && (
                <div className="p-3 rounded-xl bg-white border border-[#2EAF90]/20 flex items-center justify-between gap-2">
                  <div className="flex items-center space-x-2 min-w-0">
                    <Binary className="w-4 h-4 text-[#166554] shrink-0" />
                    <div className="min-w-0">
                      <span className="text-[10px] text-[#2E5244] block">{t('ddcClassificationLabel')}</span>
                      <span className="font-mono tabular-nums font-bold text-[#166554]">{book.ddc_number}</span>
                      {book.ddc_subject_label && (
                        <span className="text-[#2E5244] text-[11px] ml-2 font-normal">({book.ddc_subject_label})</span>
                      )}
                    </div>
                  </div>
                  {book.ddc_status === 'verified' && (
                    <span className="text-[10px] font-semibold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded-md border border-emerald-200 shrink-0">
                      {t('ddcStatusVerified')}
                    </span>
                  )}
                </div>
              )}

              {/* Indikator Memori Terakhir Dibaca (Resume Reading Memory) */}
              {readingProgress && readingProgress.page > 1 && (
                <div 
                  data-testid="detail-reading-progress"
                  className="p-3 rounded-xl bg-[#FAF7F0] border border-[#166554]/25 space-y-1.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="font-semibold text-[#166554] flex items-center gap-1.5">
                      <BookmarkCheck className="w-4 h-4 text-[#166554]" />
                      <span>{t('lastReadMemory')}</span>
                    </span>
                    <span className="font-mono tabular-nums font-bold text-[#166554]">
                      {t('pageProgress')} {readingProgress.page} {t('ofPage')} {readingProgress.totalPages || book.page_count || '-'} ({readingProgress.progressPercent}%)
                    </span>
                  </div>
                  <div className="w-full bg-gray-200 h-1.5 rounded-full overflow-hidden">
                    <div 
                      className="bg-[#166554] h-1.5 rounded-full transition-all duration-200"
                      style={{ width: `${readingProgress.progressPercent}%` }} 
                    />
                  </div>
                </div>
              )}

              {/* Status & Tombol Simpan Offline Terenkripsi */}
              {userId && hydratedBook.pdf_path && (
                <div
                  data-testid="detail-offline-vault-box"
                  className="p-3 rounded-xl bg-white border border-[#2EAF90]/25 space-y-2"
                >
                  <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2 min-w-0">
                      {vaultEntry ? (
                        <Lock className="w-3.5 h-3.5 text-emerald-700 shrink-0" />
                      ) : (
                        <HardDrive className="w-3.5 h-3.5 text-[#166554] shrink-0" />
                      )}
                      <div className="min-w-0">
                        <p className="text-[11px] font-bold text-[#0D3222] truncate">
                          {vaultEntry
                            ? isIndonesian
                              ? `Tersimpan Offline (${formatBytesLabel(vaultEntry.encryptedSizeBytes)})`
                              : `Saved Offline (${formatBytesLabel(vaultEntry.encryptedSizeBytes)})`
                            : isIndonesian
                            ? 'Akses Offline Terenkripsi'
                            : 'Encrypted Offline Access'}
                        </p>
                        <p className="text-[10px] text-[#2E5244] truncate">
                          {vaultEntry
                            ? isIndonesian
                              ? 'Terenkripsi AES-256-GCM · 0 KB Egress saat dibuka'
                              : 'AES-256-GCM encrypted · 0 KB Egress on re-open'
                            : isIndonesian
                            ? 'Unduh 1x agar bisa dibaca tanpa internet'
                            : 'Download once to read anytime without internet'}
                        </p>
                      </div>
                    </div>

                    {isDownloadingOffline ? (
                      <button
                        type="button"
                        onClick={handleCancelOfflineDownload}
                        className="px-2.5 py-1.5 rounded-lg bg-rose-50 text-rose-700 border border-rose-200 hover:bg-rose-100 text-[10px] font-semibold shrink-0 cursor-pointer"
                      >
                        {isIndonesian ? 'Batal' : 'Cancel'}
                      </button>
                    ) : vaultEntry ? (
                      <button
                        type="button"
                        onClick={handleRemoveOfflineCopy}
                        data-testid="detail-remove-offline-btn"
                        className="px-2.5 py-1.5 rounded-lg bg-white text-[#2E5244] border border-gray-200 hover:border-rose-300 hover:text-rose-600 text-[10px] font-semibold flex items-center gap-1 shrink-0 cursor-pointer"
                        title={isIndonesian ? 'Hapus salinan offline' : 'Remove offline copy'}
                      >
                        <Trash2 className="w-3 h-3" />
                        <span>{isIndonesian ? 'Hapus Lokal' : 'Remove'}</span>
                      </button>
                    ) : (
                      <button
                        type="button"
                        onClick={handleSaveOffline}
                        data-testid="detail-save-offline-btn"
                        className="px-3 py-1.5 rounded-lg bg-[#FAF7F0] hover:bg-[#166554] text-[#166554] hover:text-white border border-[#166554]/40 text-[10px] font-semibold flex items-center gap-1.5 transition-colors shrink-0 cursor-pointer"
                      >
                        <Download className="w-3 h-3" />
                        <span>{isIndonesian ? 'Simpan Offline' : 'Save Offline'}</span>
                      </button>
                    )}
                  </div>

                  {isDownloadingOffline && downloadProgress && (
                    <div className="space-y-1">
                      <div className="flex items-center justify-between text-[10px] text-[#166554] font-medium">
                        <span className="flex items-center gap-1">
                          <Loader2 className="w-3 h-3 animate-spin" />
                          {isIndonesian ? 'Mengunduh & mengenkripsi...' : 'Downloading & encrypting...'}
                        </span>
                        <span className="font-mono tabular-nums font-bold">
                          {downloadProgress.percent}%
                        </span>
                      </div>
                      <div className="w-full h-1.5 rounded-full bg-gray-100 overflow-hidden">
                        <div
                          className="h-full bg-[#166554] rounded-full transition-all duration-150"
                          style={{ width: `${Math.max(5, downloadProgress.percent)}%` }}
                        />
                      </div>
                    </div>
                  )}

                  {offlineFeedback && (
                    <p
                      className={`text-[10px] font-medium ${
                        offlineFeedback.error ? 'text-rose-600' : 'text-emerald-700'
                      }`}
                    >
                      {offlineFeedback.text}
                    </p>
                  )}
                </div>
              )}

              {/* Deskripsi / Sinopsis */}
              <div>
                <h4 className="font-bold text-[#0D3222] mb-1">{t('synopsisLabel')}</h4>
                {loadingDescription && hydratedBook.description === undefined ? (
                  <p className="text-[#2E5244] text-xs italic flex items-center gap-1.5">
                    <Loader2 className="w-3.5 h-3.5 animate-spin text-[#166554]" />
                    <span>{isIndonesian ? 'Memuat sinopsis...' : 'Loading synopsis...'}</span>
                  </p>
                ) : (
                  <p className="text-[#2E5244] leading-relaxed text-xs max-h-36 overflow-y-auto whitespace-pre-wrap">
                    {hydratedBook.description || '-'}
                  </p>
                )}
              </div>
            </div>
          </div>

          {/* Rekomendasi "Naskah Serumpun" (Related Manuscripts) berdasarkan DDC & Kategori */}
          {(loadingRelated || relatedMatches.length > 0) && (
            <div
              data-testid="related-manuscripts-section"
              className="pt-4 border-t border-[#2EAF90]/15 space-y-3"
            >
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center gap-2 min-w-0">
                  <Compass className="w-4 h-4 text-[#166554] shrink-0" />
                  <div className="min-w-0">
                    <h4 className="text-xs sm:text-sm font-bold font-serif text-[#0D3222] tracking-tight truncate">
                      {isIndonesian ? 'Naskah Serumpun (Rekomendasi Terkait)' : 'Related Manuscripts'}
                    </h4>
                    <p className="text-[10px] text-[#2E5244] truncate">
                      {isIndonesian
                        ? 'Koleksi terbit yang memiliki rumpun klasifikasi DDC atau kategori keilmuan sejenis'
                        : 'Published manuscripts sharing related DDC classification or subject category'}
                    </p>
                  </div>
                </div>
                {relatedMatches.length > 0 && (
                  <span className="text-[11px] font-mono tabular-nums font-semibold text-[#2E5244] shrink-0">
                    {relatedMatches.length} {isIndonesian ? 'Buku' : 'Books'}
                  </span>
                )}
              </div>

              {loadingRelated && relatedMatches.length === 0 ? (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                  {Array.from({ length: 2 }).map((_, idx) => (
                    <div
                      key={idx}
                      className="p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/20 flex items-center gap-3 animate-pulse"
                    >
                      <div className="w-11 h-14 rounded-md bg-gray-200 shrink-0" />
                      <div className="flex-1 space-y-1.5">
                        <div className="h-3 w-3/4 bg-gray-200 rounded" />
                        <div className="h-2.5 w-1/2 bg-gray-100 rounded" />
                      </div>
                    </div>
                  ))}
                </div>
              ) : (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                  {relatedMatches.map((match) => {
                    const relBook = match.book;
                    const relCover = relatedCovers[relBook.id] || getSyncCachedCoverUrl(relBook.cover_path);
                    const relProg = readingProgressService.getProgress(relBook.id, userId);

                    return (
                      <div
                        key={relBook.id}
                        onClick={() => {
                          if (onSelectBook) {
                            onSelectBook(relBook);
                            modalScrollRef.current?.scrollTo({ top: 0, behavior: 'smooth' });
                          } else {
                            onReadBook(relBook, relProg && relProg.page > 1 ? relProg.page : 1);
                          }
                        }}
                        role="button"
                        tabIndex={0}
                        onKeyDown={(e) => {
                          if (e.key === 'Enter' || e.key === ' ') {
                            e.preventDefault();
                            if (onSelectBook) {
                              onSelectBook(relBook);
                              modalScrollRef.current?.scrollTo({ top: 0, behavior: 'smooth' });
                            } else {
                              onReadBook(relBook, relProg && relProg.page > 1 ? relProg.page : 1);
                            }
                          }
                        }}
                        className="group p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/20 hover:border-[#166554]/50 transition-colors duration-150 flex items-center gap-3 cursor-pointer"
                      >
                        <div className="w-11 h-14 shrink-0 overflow-hidden rounded-lg bg-[#0D3222] border border-[#2EAF90]/20">
                          {relCover ? (
                            <img
                              src={relCover}
                              alt={relBook.title}
                              loading="eager"
                              decoding="async"
                              className="w-full h-full object-cover"
                            />
                          ) : (
                            <div className="w-full h-full p-1 flex flex-col justify-between text-white text-center bg-[#0D3222]">
                              <span className="text-[6px] font-mono text-[#2EAF90] truncate">
                                {relBook.ddc_number || 'KITAB'}
                              </span>
                              <span className="text-[7px] font-serif font-bold text-[#FAF7F0] line-clamp-2 leading-tight">
                                {relBook.title}
                              </span>
                            </div>
                          )}
                        </div>

                        {/* Metadata & Match Reason */}
                        <div className="min-w-0 flex-1 space-y-1">
                          <div className="flex items-center justify-between gap-1.5">
                            <span className="text-[9.5px] font-mono font-semibold text-[#166554] truncate">
                              {isIndonesian ? match.matchReasonId : match.matchReasonEn}
                            </span>
                            {relProg && relProg.page > 1 && (
                              <span className="text-[9.5px] font-mono tabular-nums font-semibold text-[#2E5244] shrink-0">
                                {relProg.progressPercent}%
                              </span>
                            )}
                          </div>

                          <h5 className="text-xs font-bold font-serif text-[#0D3222] group-hover:text-[#166554] transition-colors line-clamp-1 leading-snug">
                            {relBook.title}
                          </h5>

                          <div className="flex items-center justify-between gap-1 text-[10px] text-[#2E5244]">
                            <span className="truncate">{relBook.author}</span>
                            <span className="inline-flex items-center gap-0.5 text-[10px] font-semibold text-[#166554] shrink-0">
                              <span>{isIndonesian ? 'Detail' : 'Inspect'}</span>
                              <ChevronRight className="w-3 h-3 text-[#2EAF90]" />
                            </span>
                          </div>
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          )}
        </div>

        {/* Footer Tombol Aksi - Touch Friendly untuk Mobile & Tablet */}
        <div className="p-4 sm:p-5 border-t border-[#2EAF90]/15 bg-[#FAF7F0] rounded-b-2xl sm:rounded-b-3xl flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
          <div className="flex items-center space-x-2 w-full sm:w-auto">
            <button
              type="button"
              onClick={handleToggleLib}
              disabled={loadingLibrary}
              className={`flex-1 sm:flex-initial py-2.5 px-3.5 rounded-xl text-xs font-semibold flex items-center justify-center space-x-2 transition-colors border cursor-pointer ${
                isSavedInLibrary
                  ? 'bg-[#166554] text-white border-[#166554] hover:bg-[#0D3222]'
                  : 'bg-white text-[#2E5244] border-[#2EAF90]/25 hover:border-[#166554] hover:text-[#166554]'
              } ${loadingLibrary ? 'opacity-70 cursor-wait' : ''}`}
            >
              {loadingLibrary ? (
                <Loader2 className={`w-4 h-4 animate-spin ${isSavedInLibrary ? 'text-[#2EAF90]' : 'text-[#166554]'}`} />
              ) : isSavedInLibrary ? (
                <Check className="w-4 h-4 text-[#2EAF90]" />
              ) : (
                <Bookmark className="w-4 h-4 text-[#166554]" />
              )}
              <span>{isSavedInLibrary ? t('savedInLibrary') : t('saveToLibrary')}</span>
            </button>

            <button
              type="button"
              onClick={handleToggleFav}
              disabled={loadingFavourite}
              className={`flex-1 sm:flex-initial py-2.5 px-3.5 rounded-xl text-xs font-semibold flex items-center justify-center space-x-2 transition-colors border cursor-pointer ${
                isFavourite
                  ? 'bg-rose-600 text-white border-rose-600 hover:bg-rose-700'
                  : 'bg-white text-[#2E5244] border-[#2EAF90]/25 hover:border-rose-400 hover:text-rose-600'
              } ${loadingFavourite ? 'opacity-70 cursor-wait' : ''}`}
            >
              {loadingFavourite ? (
                <Loader2 className={`w-4 h-4 animate-spin ${isFavourite ? 'text-white' : 'text-rose-600'}`} />
              ) : (
                <Heart className={`w-4 h-4 ${isFavourite ? 'fill-white text-white' : 'text-rose-500'}`} />
              )}
              <span>{isFavourite ? t('myFavouriteBook') : t('addToFavourites')}</span>
            </button>

            <button
              type="button"
              onClick={() => setShowCitationModal(true)}
              data-testid="detail-citation-btn"
              className="flex-1 sm:flex-initial py-2.5 px-3.5 rounded-xl text-xs font-semibold flex items-center justify-center space-x-1.5 transition-colors border bg-white text-[#2E5244] border-[#2EAF90]/25 hover:border-[#166554] hover:text-[#166554] cursor-pointer"
              title={t('academicCitation')}
            >
              <Quote className="w-4 h-4 text-[#166554]" />
              <span>{t('citeBook')}</span>
            </button>
          </div>

          {/* Tombol Baca: Prioritaskan Lanjutkan Membaca jika ada memori tersimpan */}
          {readingProgress && readingProgress.page > 1 ? (
            <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2 w-full sm:w-auto">
              <button
                type="button"
                onClick={() => onReadBook(hydratedBook, readingProgress.page)}
                disabled={!hydratedBook.pdf_path}
                data-testid="detail-resume-btn"
                className={`py-2.5 px-5 rounded-xl text-xs font-semibold flex items-center justify-center space-x-2 transition-colors ${
                  hydratedBook.pdf_path
                    ? 'bg-[#166554] hover:bg-[#0D3222] text-white cursor-pointer'
                    : 'bg-gray-200 text-gray-400 border border-gray-300 cursor-not-allowed'
                }`}
              >
                <BookmarkCheck className={`w-4 h-4 ${hydratedBook.pdf_path ? 'text-[#2EAF90]' : 'text-gray-400'}`} />
                <span className="tabular-nums">{t('resumeReading')} {readingProgress.page}</span>
              </button>
              {hydratedBook.pdf_path && (
                <button
                  type="button"
                  onClick={() => onReadBook(hydratedBook, 1)}
                  data-testid="detail-read-start-btn"
                  className="text-[11px] text-[#2E5244] hover:text-[#166554] hover:underline font-medium text-center px-2 py-1 cursor-pointer"
                >
                  {t('startFromBeginning')}
                </button>
              )}
            </div>
          ) : (
            <button
              type="button"
              onClick={() => onReadBook(hydratedBook, 1)}
              disabled={!hydratedBook.pdf_path}
              data-testid="detail-read-start-btn"
              className={`w-full sm:w-auto py-2.5 px-6 rounded-xl text-xs font-semibold flex items-center justify-center space-x-2 transition-colors ${
                hydratedBook.pdf_path
                  ? 'bg-[#166554] hover:bg-[#0D3222] text-white cursor-pointer'
                  : 'bg-gray-200 text-gray-400 border border-gray-300 cursor-not-allowed'
              }`}
            >
              <BookOpen className={`w-4 h-4 ${hydratedBook.pdf_path ? 'text-[#2EAF90]' : 'text-gray-400'}`} />
              <span>{hydratedBook.pdf_path ? t('readNowBtn') : t('noPdf')}</span>
            </button>
          )}
        </div>
      </div>

      {/* Modal Sitasi & Kutipan Ilmiah */}
      {showCitationModal && (
        <CitationModal
          book={hydratedBook}
          page={readingProgress?.page}
          onClose={() => setShowCitationModal(false)}
        />
      )}
    </div>
  );
}
