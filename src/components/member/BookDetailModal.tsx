import React, { useState, useEffect, useRef } from 'react';
import { 
  X, 
  BookOpen, 
  Bookmark, 
  Heart, 
  Calendar, 
  Globe, 
  FileText, 
  Binary, 
  Building2, 
  Loader2,
  Check,
  BookmarkCheck,
  Quote,
  Rotate3D,
  RotateCcw,
  Compass,
  ChevronRight
} from 'lucide-react';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { formatBookLanguageLabel, RelatedBookMatch } from '../../lib/catalog-helpers';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { CitationModal } from '../common/CitationModal';
import { useLanguage } from '../../contexts/LanguageContext';
import { Css3DBook } from '../3d/Css3DBook';
import { getSyncCachedCoverUrl, resolveBookCoverSignedUrl } from '../common/BookCoverImage';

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
  const [coverUrl, setCoverUrl] = useState<string | null>(null);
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

  // State interaksi 3D untuk cover modal
  const modalScrollRef = useRef<HTMLDivElement>(null);
  const containerRef = useRef<HTMLDivElement>(null);
  const [mouseOffset, setMouseOffset] = useState({ x: 0, y: 0 });
  const [isHovered, setIsHovered] = useState(false);
  const [isRotateActive, setIsRotateActive] = useState(false);
  const [customYAngle, setCustomYAngle] = useState(0);
  const [imageError, setImageError] = useState(false);
  const [isDragging, setIsDragging] = useState(false);
  const [dragStartX, setDragStartX] = useState(0);

  useEffect(() => {
    setReadingProgress(readingProgressService.getProgress(book.id, userId));
  }, [book.id, userId]);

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

        const initialMap: Record<string, string | null> = {};
        await Promise.all(
          matches.map(async (m) => {
            if (!m.book.cover_path) return;
            const cached = getSyncCachedCoverUrl(m.book.cover_path);
            initialMap[m.book.id] = cached || (await resolveBookCoverSignedUrl(m.book.cover_path));
          })
        );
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

  // Handler interaksi 3D
  const handleMouseMove3D = (e: React.MouseEvent<HTMLDivElement>) => {
    if (isDragging) return;
    if (!containerRef.current) return;
    const rect = containerRef.current.getBoundingClientRect();
    const x = (e.clientX - rect.left) / rect.width - 0.5;
    const y = (e.clientY - rect.top) / rect.height - 0.5;
    setMouseOffset({ x, y });
  };

  const handleMouseEnter3D = () => {
    setIsHovered(true);
  };

  const handleMouseLeave3D = () => {
    setIsHovered(false);
    setMouseOffset({ x: 0, y: 0 });
    setIsDragging(false);
  };

  // Tangani gestur sentuh (Touch) pada mobile tanpa mengganggu scroll native browser
  const handleTouchStart3D = (e: React.TouchEvent<HTMLDivElement>) => {
    setIsHovered(true);
    if (e.touches.length > 0) {
      const touch = e.touches[0];
      setDragStartX(touch.clientX);
      setTouchStartY3D(touch.clientY);
      if (containerRef.current) {
        const rect = containerRef.current.getBoundingClientRect();
        const x = (touch.clientX - rect.left) / rect.width - 0.5;
        const y = (touch.clientY - rect.top) / rect.height - 0.5;
        setMouseOffset({ x, y });
      }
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
      } else if (!isRotateActive && containerRef.current) {
        const rect = containerRef.current.getBoundingClientRect();
        const x = (touch.clientX - rect.left) / rect.width - 0.5;
        const y = (touch.clientY - rect.top) / rect.height - 0.5;
        setMouseOffset({ x, y });
      }
    }
  };

  const handleTouchEnd3D = () => {
    setIsDragging(false);
    setTimeout(() => {
      setIsHovered(false);
      setMouseOffset({ x: 0, y: 0 });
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
    setMouseOffset({ x: 0, y: 0 });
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

  const baseRotateY = -20 + customYAngle;
  const baseRotateX = 6;
  const hoverY = isHovered && !isDragging ? mouseOffset.x * 18 : 0;
  const hoverX = isHovered && !isDragging ? -mouseOffset.y * 14 : 0;

  const currentRotateY = baseRotateY + hoverY;
  const currentRotateX = baseRotateX + hoverX;
  const currentTranslateY = isHovered ? -6 : 0;

  const pubYear = book.publication_year || 2026;
  const ddcCode = book.ddc_number || '297';

  return (
    <div className="fixed inset-0 bg-black/60 backdrop-blur-sm z-50 flex items-center justify-center p-2.5 sm:p-5 overscroll-contain">
      <div
        ref={modalScrollRef}
        className="bg-white rounded-3xl max-w-2xl w-full max-h-[calc(100dvh-1.25rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain shadow-2xl border border-[#2EAF90]/20 flex flex-col justify-between"
      >
        <div className="p-6 md:p-8 space-y-6">
          {/* Header Modal */}
          <div className="flex items-start justify-between gap-3">
            <div className="min-w-0">
              <span className="inline-block px-2.5 py-0.5 rounded-full text-[10px] font-bold bg-[#166554]/10 text-[#166554] border border-[#166554]/20 mb-2">
                {book.category?.name || t('catalogGeneral')}
              </span>
              <h2 className="text-xl md:text-2xl font-bold text-[#166554] leading-snug break-words">
                {book.title}
              </h2>
              {book.subtitle && book.subtitle.trim() && (
                <p
                  data-testid="detail-book-subtitle"
                  className="text-xs sm:text-sm font-serif italic text-[#2E5244] mt-0.5 leading-snug break-words"
                >
                  {book.subtitle}
                </p>
              )}
              <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-xs text-[#2E5244] mt-1.5 font-medium">
                <span>
                  {t('authorPrefix')} <span className="font-semibold text-[#0D3222]">{book.author}</span>
                </span>
                {book.translator && book.translator.trim() && (
                  <span className="text-[#2E5244]">
                    • {t('translatorLabel')}: <span className="font-semibold text-[#0D3222]">{book.translator}</span>
                  </span>
                )}
              </div>
            </div>
            <button
              onClick={onClose}
              className="p-2 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 transition-all cursor-pointer touch-manipulation shrink-0"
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
              onMouseMove={handleMouseMove3D}
              onTouchStart={handleTouchStart3D}
              onTouchMove={handleTouchMove3D}
              onTouchEnd={handleTouchEnd3D}
              className="w-full sm:w-52 aspect-[3/4] min-h-[240px] sm:min-h-[270px] rounded-2xl bg-gradient-to-b from-[#FAF7F0] via-[#FAF7F0]/60 to-[#FAF7F0] border border-[#2EAF90]/30 p-3 flex flex-col justify-between overflow-hidden perspective-1000 shadow-sm shrink-0 relative select-none touch-pan-y touch-manipulation"
            >
              {/* Header Canvas 3D: Tombol Putar 3D & Reset */}
              <div className="flex items-center justify-between gap-1 z-30">
                <span className="text-[10px] font-bold text-[#166554] bg-[#166554]/10 px-2 py-0.5 rounded-md border border-[#166554]/20 uppercase tracking-wider">
                  3D BOOK
                </span>
                <div className="flex items-center space-x-1">
                  {isRotateActive && (
                    <button
                      type="button"
                      onClick={handleReset3D}
                      className="p-1 rounded-md text-stone-500 hover:text-[#166554] hover:bg-stone-100 transition-colors text-[10px] font-semibold flex items-center cursor-pointer"
                      title={t('reset3D')}
                    >
                      <RotateCcw className="w-3 h-3 text-[#2EAF90]" />
                    </button>
                  )}
                  <button
                    type="button"
                    onClick={handleToggleRotate3D}
                    className={`px-2 py-0.5 rounded-md text-[10px] font-bold flex items-center space-x-1 transition-all shadow-2xs border cursor-pointer ${
                      isRotateActive
                        ? 'bg-[#166554] text-[#2EAF90] border-[#2EAF90]/50 ring-1 ring-[#2EAF90]/40'
                        : 'bg-white text-[#2E5244] hover:text-[#166554] hover:bg-[#166554]/10 border-stone-200'
                    }`}
                    title={isRotateActive ? `${t('mode3DActive')} (${Math.round(customYAngle)}°)` : t('rotate3D')}
                  >
                    <Rotate3D className={`w-3 h-3 ${isRotateActive ? 'animate-spin-slow text-[#2EAF90]' : 'text-[#166554]'}`} />
                    <span>{isRotateActive ? `${Math.round(customYAngle)}°` : t('rotate3D')}</span>
                  </button>
                </div>
              </div>

              {/* Area 3D Viewer (Konsep Referensi 3D Book CSS: Perspective 500px, Rotate -26deg -> 0deg Hover, Thickness 50px) */}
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
              <div className="text-center pt-1 border-t border-[#2EAF90]/20 z-30">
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
            <div className="flex-1 space-y-3 text-xs">
              <div className="grid grid-cols-2 gap-2.5 p-3.5 rounded-2xl bg-[#FAF7F0]/50 border border-[#2EAF90]/20">
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('publisherLabel')}</span>
                  <span className="font-semibold text-[#0D3222] break-words">{book.publisher || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('publicationYearLabel')}</span>
                  <span className="font-semibold text-[#0D3222]">{book.publication_year || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('isbnLabel')}</span>
                  <span className="font-semibold font-mono text-[#0D3222] break-all">{book.isbn || '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('pagesLabel')}</span>
                  <span className="font-semibold text-[#0D3222]">{book.page_count ? `${book.page_count} ${t('pageProgress')}` : '-'}</span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('languageLabel')}</span>
                  <span data-testid="detail-book-language" className="font-semibold text-[#0D3222]">
                    {formatBookLanguageLabel(book.language, isIndonesian)}
                  </span>
                </div>
                <div>
                  <span className="text-[10px] text-gray-400 block">{t('translatorLabel')}</span>
                  <span data-testid="detail-book-translator" className="font-semibold text-[#0D3222] break-words">
                    {book.translator?.trim() || '-'}
                  </span>
                </div>
                <div className="col-span-2 pt-1.5 border-t border-[#2EAF90]/15">
                  <span className="text-[10px] text-gray-400 block">
                    {isIndonesian ? 'Judul Asli (Apabila Terjemahan)' : 'Original Title (If Translated)'}
                  </span>
                  <span data-testid="detail-book-original-title" className="font-semibold text-[#0D3222] break-words">
                    {book.original_title?.trim() || '-'}
                  </span>
                </div>
              </div>

              {/* Info DDC */}
              {book.ddc_number && (
                <div className="p-3 rounded-2xl bg-white border border-[#2EAF90]/20 flex items-center justify-between">
                  <div className="flex items-center space-x-2">
                    <Binary className="w-4 h-4 text-[#166554]" />
                    <div>
                      <span className="text-[10px] text-gray-400 block">{t('ddcClassificationLabel')}</span>
                      <span className="font-mono font-bold text-[#166554]">{book.ddc_number}</span>
                      {book.ddc_subject_label && (
                        <span className="text-gray-500 text-[11px] ml-2 font-normal">({book.ddc_subject_label})</span>
                      )}
                    </div>
                  </div>
                  {book.ddc_status === 'verified' && (
                    <span className="text-[10px] font-bold text-emerald-700 bg-emerald-50 px-2 py-0.5 rounded border border-emerald-200">
                      {t('ddcStatusVerified')}
                    </span>
                  )}
                </div>
              )}

              {/* Indikator Memori Terakhir Dibaca (Resume Reading Memory) */}
              {readingProgress && readingProgress.page > 1 && (
                <div 
                  data-testid="detail-reading-progress"
                  className="p-3 rounded-2xl bg-gradient-to-r from-[#166554]/10 via-[#2EAF90]/10 to-[#FAF7F0] border border-[#166554]/25 space-y-1.5"
                >
                  <div className="flex items-center justify-between text-xs">
                    <span className="font-bold text-[#166554] flex items-center gap-1.5">
                      <BookmarkCheck className="w-4 h-4 text-[#2EAF90]" />
                      <span>{t('lastReadMemory')}</span>
                    </span>
                    <span className="font-mono font-bold text-[#166554]">
                      {t('pageProgress')} {readingProgress.page} {t('ofPage')} {readingProgress.totalPages || book.page_count || '-'} ({readingProgress.progressPercent}%)
                    </span>
                  </div>
                  <div className="w-full bg-stone-200/80 h-1.5 rounded-full overflow-hidden">
                    <div 
                      className="bg-gradient-to-r from-[#166554] to-[#2EAF90] h-1.5 rounded-full transition-all duration-300"
                      style={{ width: `${readingProgress.progressPercent}%` }} 
                    />
                  </div>
                </div>
              )}

              {/* Deskripsi / Sinopsis */}
              <div>
                <h4 className="font-bold text-[#166554] mb-1">{t('synopsisLabel')}</h4>
                <p className="text-[#2E5244] leading-relaxed text-[11px] max-h-36 overflow-y-auto whitespace-pre-wrap">
                  {book.description || '-'}
                </p>
              </div>
            </div>
          </div>

          {/* Rekomendasi "Naskah Serumpun" (Related Manuscripts) berdasarkan DDC & Kategori */}
          {(loadingRelated || relatedMatches.length > 0) && (
            <div
              data-testid="related-manuscripts-section"
              className="pt-4 border-t border-[#2EAF90]/20 space-y-3"
            >
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center gap-2 min-w-0">
                  <div className="p-1.5 rounded-xl bg-[#166554]/10 text-[#166554] border border-[#166554]/20 shrink-0">
                    <Compass className="w-4 h-4 text-[#2EAF90]" />
                  </div>
                  <div className="min-w-0">
                    <h4 className="text-xs sm:text-sm font-bold font-serif text-[#166554] tracking-tight truncate">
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
                  <span className="text-[10px] font-mono font-bold text-[#166554] bg-[#FAF7F0] border border-[#2EAF90]/30 px-2 py-0.5 rounded-full shrink-0">
                    {relatedMatches.length} {isIndonesian ? 'Buku' : 'Books'}
                  </span>
                )}
              </div>

              {loadingRelated && relatedMatches.length === 0 ? (
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                  {Array.from({ length: 2 }).map((_, idx) => (
                    <div
                      key={idx}
                      className="p-2.5 rounded-2xl bg-[#FAF7F0]/70 border border-[#2EAF90]/20 flex items-center gap-3 animate-pulse"
                    >
                      <div className="w-11 h-14 rounded-md bg-stone-200 shrink-0" />
                      <div className="flex-1 space-y-1.5">
                        <div className="h-3 w-3/4 bg-stone-200 rounded" />
                        <div className="h-2.5 w-1/2 bg-stone-100 rounded" />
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
                        className="group p-2.5 rounded-2xl bg-[#FAF7F0]/85 hover:bg-[#FAF7F0] border border-[#2EAF90]/30 hover:border-[#166554]/60 shadow-2xs hover:shadow-sm transition-all flex items-center gap-3 cursor-pointer"
                      >
                        {/* Mini 3D Book Cover */}
                        <div className="relative w-11 h-[60px] shrink-0 select-none group-hover:-translate-y-0.5 transition-transform">
                          <div
                            className="absolute top-[2px] -right-[3px] bottom-[2px] w-[3.5px] rounded-r-[2px] pointer-events-none"
                            style={{
                              background:
                                'repeating-linear-gradient(90deg, #FAF7F0 0px, #E6DFD1 1px, #FFFFFF 2px, #D6CFC0 3px)',
                              boxShadow: '2px 2px 4px rgba(13, 50, 34, 0.22)'
                            }}
                          />
                          <div className="relative w-full h-full overflow-hidden rounded-[2px_4px_4px_2px] bg-[#0D3222] border border-[#0D3222]/30 shadow-xs">
                            {relCover ? (
                              <img
                                src={relCover}
                                alt={relBook.title}
                                loading="lazy"
                                className="w-full h-full object-cover"
                              />
                            ) : (
                              <div
                                className="w-full h-full p-1 flex flex-col justify-between text-white text-center"
                                style={{
                                  background: 'linear-gradient(135deg, #2B2118 0%, #166554 55%, #0D3222 100%)'
                                }}
                              >
                                <span className="text-[5px] font-mono text-amber-300 truncate">
                                  {relBook.ddc_number || 'KITAB'}
                                </span>
                                <span className="text-[6px] font-serif font-bold text-[#FAF7F0] line-clamp-2 leading-tight">
                                  {relBook.title}
                                </span>
                                <span className="text-[4px] font-mono text-[#2EAF90]">MAKTABAH</span>
                              </div>
                            )}
                          </div>
                        </div>

                        {/* Metadata & Match Badge */}
                        <div className="min-w-0 flex-1 space-y-1">
                          <div className="flex items-center justify-between gap-1.5">
                            <span className="inline-block px-1.5 py-0.5 rounded-md bg-[#166554]/10 text-[#166554] border border-[#166554]/20 text-[9px] font-mono font-bold truncate">
                              {isIndonesian ? match.matchReasonId : match.matchReasonEn}
                            </span>
                            {relProg && relProg.page > 1 && (
                              <span className="text-[9px] font-mono font-bold text-amber-800 bg-amber-100/80 px-1.5 py-0.5 rounded shrink-0">
                                {relProg.progressPercent}%
                              </span>
                            )}
                          </div>

                          <h5 className="text-xs font-bold font-serif text-[#0D3222] group-hover:text-[#166554] transition-colors line-clamp-1 leading-snug">
                            {relBook.title}
                          </h5>

                          <div className="flex items-center justify-between gap-1 text-[10px] text-[#2E5244]">
                            <span className="truncate italic">{relBook.author}</span>
                            <span className="inline-flex items-center gap-0.5 text-[10px] font-bold text-[#166554] shrink-0">
                              <span>{isIndonesian ? 'Detail' : 'Inspect'}</span>
                              <ChevronRight className="w-3 h-3 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform" />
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
        <div className="p-4 sm:p-5 border-t border-gray-100 bg-gray-50/70 rounded-b-3xl flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-3">
          <div className="flex items-center space-x-2 w-full sm:w-auto">
            <button
              onClick={handleToggleLib}
              disabled={loadingLibrary}
              className={`flex-1 sm:flex-initial py-2.5 px-4 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-xs border ${
                isSavedInLibrary
                  ? 'bg-[#166554] text-[#2EAF90] border-[#166554] hover:bg-[#0D3222]'
                  : 'bg-white text-[#2E5244] border-gray-200 hover:border-[#166554] hover:text-[#166554] active:bg-gray-100'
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
              onClick={handleToggleFav}
              disabled={loadingFavourite}
              className={`flex-1 sm:flex-initial py-2.5 px-4 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 transition-all shadow-xs border ${
                isFavourite
                  ? 'bg-rose-600 text-white border-rose-600 hover:bg-rose-700'
                  : 'bg-white text-[#2E5244] border-gray-200 hover:border-rose-400 hover:text-rose-600 active:bg-gray-100'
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
              onClick={() => setShowCitationModal(true)}
              data-testid="detail-citation-btn"
              className="flex-1 sm:flex-initial py-2.5 px-3.5 rounded-xl text-xs font-bold flex items-center justify-center space-x-1.5 transition-all shadow-xs border bg-white text-[#2E5244] border-gray-200 hover:border-[#166554] hover:text-[#166554] active:bg-gray-100 cursor-pointer"
              title={t('academicCitation')}
            >
              <Quote className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('citeBook')}</span>
            </button>
          </div>

          {/* Tombol Baca: Prioritaskan Lanjutkan Membaca jika ada memori tersimpan */}
          {readingProgress && readingProgress.page > 1 ? (
            <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2 w-full sm:w-auto">
              <button
                onClick={() => onReadBook(book, readingProgress.page)}
                disabled={!book.pdf_path}
                data-testid="detail-resume-btn"
                className={`py-2.5 px-5 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 shadow-sm transition-all ${
                  book.pdf_path
                    ? 'bg-[#166554] hover:bg-[#0D3222] active:bg-[#0d2a1e] text-[#2EAF90] border border-[#2EAF90]/40 cursor-pointer'
                    : 'bg-stone-200 text-stone-400 border border-stone-300 cursor-not-allowed'
                }`}
              >
                <BookmarkCheck className={`w-4 h-4 ${book.pdf_path ? 'text-[#2EAF90]' : 'text-stone-400'}`} />
                <span>{t('resumeReading')} {readingProgress.page}</span>
              </button>
              {book.pdf_path && (
                <button
                  onClick={() => onReadBook(book, 1)}
                  data-testid="detail-read-start-btn"
                  className="text-[11px] text-[#2E5244] hover:text-[#166554] hover:underline font-medium text-center px-2 py-1 cursor-pointer"
                >
                  {t('startFromBeginning')}
                </button>
              )}
            </div>
          ) : (
            <button
              onClick={() => onReadBook(book, 1)}
              disabled={!book.pdf_path}
              data-testid="detail-read-start-btn"
              className={`w-full sm:w-auto py-2.5 px-6 rounded-xl text-xs font-bold flex items-center justify-center space-x-2 shadow-sm transition-all ${
                book.pdf_path
                  ? 'bg-[#166554] hover:bg-[#0D3222] active:bg-[#0d2a1e] text-white cursor-pointer'
                  : 'bg-stone-200 text-stone-400 border border-stone-300 cursor-not-allowed'
              }`}
            >
              <BookOpen className={`w-4 h-4 ${book.pdf_path ? 'text-[#2EAF90]' : 'text-stone-400'}`} />
              <span>{book.pdf_path ? t('readNowBtn') : t('noPdf')}</span>
            </button>
          )}
        </div>
      </div>

      {/* Modal Sitasi & Kutipan Ilmiah */}
      {showCitationModal && (
        <CitationModal
          book={book}
          page={readingProgress?.page}
          onClose={() => setShowCitationModal(false)}
        />
      )}
    </div>
  );
}
