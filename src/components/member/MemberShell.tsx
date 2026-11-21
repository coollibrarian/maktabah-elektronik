import React, { useState, useEffect, useRef } from 'react';
import { 
  Compass, 
  Tag, 
  Bookmark, 
  Heart, 
  Settings, 
  Search, 
  BookOpen, 
  AlertCircle,
  Menu,
  X,
  RefreshCw,
  Loader2,
  Filter,
  Check,
  ArrowUpDown,
  ChevronLeft,
  ChevronRight,
  Sun,
  Moon,
  Palette,
  RotateCcw,
  BookmarkCheck,
  LayoutDashboard,
  History
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { SettingsView } from '../common/SettingsView';
import { UserAvatar } from '../common/UserAvatar';
import { PWAInstallButton } from '../common/PWAInstallButton';
import { BookDetailModal } from './BookDetailModal';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { Book3DCard } from '../common/Book3DCard';
import { getSyncCachedCoverUrl } from '../common/BookCoverImage';
import { batchResolveBookCoverUrls, getPreferBlobUrl } from '../../lib/mediaPreloadCache';
import {
  getMemberWarmupSnapshot,
  invalidateCatalogPrefetchCache,
  waitForActiveWarmup
} from '../../services/sessionWarmupService';
import { Category3DShelfStack } from '../librarian/Category3DShelfStack';
import { CategoryOpenFolderModal } from '../librarian/CategoryOpenFolderModal';
import { DiscoverContinueReadingStrip } from './DiscoverContinueReadingStrip';
import { categoryColorService } from '../../services/categoryColorService';
import { MemberDashboardView } from './MemberDashboardView';
import { AppFooter } from '../common/AppFooter';
import { catalogService } from '../../services/catalogService';
import { DDC_MAIN_CLASSES } from '../../services/ddcReaderService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { Book, Category } from '../../types/database';
import {
  BOOK_LANGUAGE_OPTIONS,
  BookReadStatusFilter,
  DiscoverSortOption,
  classifyBookReadStatus,
  countBooksByReadStatus,
  filterBooksByReadStatus,
  formatBookLanguageLabel,
  getBookIdsByReadStatus,
  getContinueReadingStripItems,
  getVisiblePaginationPages,
  hasActiveDiscoverFilters,
  matchesBookExtendedSearch,
  normalizeBookLanguageCode,
  recentSearchService
} from '../../lib/catalog-helpers';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';
import { MobileScreenScrollButtons } from '../common/MobileScreenScrollButtons';
import { MaktabahLogo } from '../common/MaktabahLogo';
import { useOnlineStatus } from '../../hooks/useOnlineStatus';
import {
  VAULT_UPDATED_EVENT,
  localFileVault,
  vaultEntryToBook
} from '../../lib/platform/localFileVault';
import { useMobileBackHandler } from '../../hooks/useMobileBackHandler';

const CATEGORIES_CACHE_TTL_MS = 5 * 60 * 1000;

export function MemberShell() {
  const { user, profile, refreshProfile } = useAuth();
  const { theme, setTheme } = useTheme();
  const { t, language, isIndonesian } = useLanguage();
  const isOnline = useOnlineStatus();

  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'discover' | 'categories' | 'library' | 'favourites' | 'settings'>('dashboard');
  const [desktopSidebarOpen, setDesktopSidebarOpen] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [debouncedSearchQuery, setDebouncedSearchQuery] = useState('');
  const [recentSearches, setRecentSearches] = useState<string[]>(() =>
    recentSearchService.getRecentSearches(user?.id)
  );
  const [selectedCategory, setSelectedCategory] = useState<string>('all');
  const [selectedLanguage, setSelectedLanguage] = useState<string>('all');
  const [selectedDdcClass, setSelectedDdcClass] = useState<string>('all');
  const [selectedReadStatus, setSelectedReadStatus] = useState<BookReadStatusFilter>('all');
  const [sortBy, setSortBy] = useState<DiscoverSortOption>('newest');
  const [libraryReadStatusFilter, setLibraryReadStatusFilter] = useState<BookReadStatusFilter>('all');
  const [discoverPage, setDiscoverPage] = useState(1);
  const [totalDiscoverCount, setTotalDiscoverCount] = useState(
    () => getMemberWarmupSnapshot(user?.id)?.totalDiscoverCount || 0
  );
  const [availableLanguages, setAvailableLanguages] = useState<string[]>(() =>
    BOOK_LANGUAGE_OPTIONS.map((opt) => opt.code)
  );
  const initialWarmup = getMemberWarmupSnapshot(user?.id);
  const [continueReadingBooks, setContinueReadingBooks] = useState<Book[]>(() => {
    if (!initialWarmup?.allPublishedBooks?.length) return [];
    const progressMap = readingProgressService.getAllProgress(user?.id);
    const inProgressIds = Object.entries(progressMap)
      .filter(([, prog]) => classifyBookReadStatus(prog) === 'in_progress')
      .sort((a, b) => {
        const tA = a[1]?.updatedAt ? new Date(a[1].updatedAt).getTime() : 0;
        const tB = b[1]?.updatedAt ? new Date(b[1].updatedAt).getTime() : 0;
        return tB - tA;
      })
      .slice(0, 8)
      .map(([id]) => id);
    if (inProgressIds.length === 0) return [];
    const byId = new Map(initialWarmup.allPublishedBooks.map((b) => [b.id, b]));
    return inProgressIds.map((id) => byId.get(id)).filter((b): b is Book => Boolean(b));
  });
  const [categoriesPage, setCategoriesPage] = useState(1);
  const [libraryPage, setLibraryPage] = useState(1);
  const [favouritesPage, setFavouritesPage] = useState(1);
  const [isDesktopViewport, setIsDesktopViewport] = useState(() =>
    typeof window !== 'undefined' ? window.innerWidth >= 1024 : true
  );
  const [openedMemberFolder, setOpenedMemberFolder] = useState<(Category & { book_count?: number }) | null>(null);
  const mainScrollRef = useRef<HTMLElement | null>(null);

  useEffect(() => {
    setRecentSearches(recentSearchService.getRecentSearches(user?.id));
  }, [user?.id]);

  // Simpan otomatis kata kunci pencarian ke Riwayat Pencarian Cepat setelah pengguna selesai mengetik (debounce 900ms)
  useEffect(() => {
    const clean = searchQuery.trim();
    if (clean.length < 2) return;
    const timer = setTimeout(() => {
      setRecentSearches(recentSearchService.saveSearchTerm(clean, user?.id));
    }, 900);
    return () => clearTimeout(timer);
  }, [searchQuery, user?.id]);

  const handleCommitRecentSearch = (term: string) => {
    const clean = term.trim();
    if (clean.length >= 2) {
      setRecentSearches(recentSearchService.saveSearchTerm(clean, user?.id));
    }
  };

  const handleRemoveRecentSearch = (term: string, e?: React.MouseEvent) => {
    if (e) e.stopPropagation();
    setRecentSearches(recentSearchService.removeSearchTerm(term, user?.id));
  };

  const handleClearAllRecentSearches = () => {
    recentSearchService.clearRecentSearches(user?.id);
    setRecentSearches([]);
  };

  const catalogLoadSeqRef = useRef(0);

  // Debounce pencarian katalog (250ms) agar pengetikan cepat tidak membanjiri query ke Supabase; reset instan saat dikosongkan
  useEffect(() => {
    const trimmed = searchQuery.trim();
    if (!trimmed) {
      setDebouncedSearchQuery('');
      return;
    }
    const timer = setTimeout(() => {
      setDebouncedSearchQuery(searchQuery);
    }, 250);
    return () => clearTimeout(timer);
  }, [searchQuery]);

  useEffect(() => {
    const checkViewport = () => {
      setIsDesktopViewport(window.innerWidth >= 1024);
    };
    checkViewport();
    window.addEventListener('resize', checkViewport);
    return () => window.removeEventListener('resize', checkViewport);
  }, []);

  useEffect(() => {
    setDiscoverPage(1);
  }, [debouncedSearchQuery, selectedCategory, selectedLanguage, selectedDdcClass, selectedReadStatus, sortBy, isDesktopViewport]);

  useEffect(() => {
    if (typeof window !== 'undefined') {
      window.scrollTo({ top: 0, behavior: 'auto' });
    }
  }, [activeMenu]);

  const cycleTheme = () => {
    if (theme === 'light') setTheme('brown');
    else if (theme === 'brown') setTheme('dark');
    else setTheme('light');
  };

  const activeThemeLabel =
    theme === 'light'
      ? isIndonesian ? 'Terang' : 'Light'
      : theme === 'brown'
      ? 'Sepia'
      : isIndonesian ? 'Gelap' : 'Dark';


  const [books, setBooks] = useState<Book[]>(() => initialWarmup?.books || []);
  const [categories, setCategories] = useState<(Category & { book_count?: number })[]>(
    () => initialWarmup?.categories || []
  );
  const [loadingCatalog, setLoadingCatalog] = useState(
    () => !(initialWarmup && initialWarmup.allPublishedBooks.length > 0)
  );
  const [catalogError, setCatalogError] = useState<string | null>(null);

  // Koleksi personal user
  const [libraryBookIds, setLibraryBookIds] = useState<string[]>(
    () => initialWarmup?.libraryBookIds || []
  );
  const [favouriteBookIds, setFavouriteBookIds] = useState<string[]>(
    () => initialWarmup?.favouriteBookIds || []
  );
  const [libraryBooks, setLibraryBooks] = useState<Book[]>(
    () => initialWarmup?.libraryBooks || []
  );
  const [favouriteBooks, setFavouriteBooks] = useState<Book[]>(
    () => initialWarmup?.favouriteBooks || []
  );

  // Toast Notification
  const [collectionMsg, setCollectionMsg] = useState<string | null>(null);

  // Modal Detail Buku
  const [selectedBookForDetail, setSelectedBookForDetail] = useState<Book | null>(null);

  // Modal Pembaca In-App PDF & Memori Halaman Terakhir
  const [readingBook, setReadingBook] = useState<Book | null>(null);
  const [readingStartPage, setReadingStartPage] = useState<number | undefined>(undefined);
  const [readingProgressMap, setReadingProgressMap] = useState<Record<string, BookReadingProgress>>({});

  // Penangan tombol Back Android (menutup lapisan paling atas secara berurutan)
  useMobileBackHandler(Boolean(openedMemberFolder), () => setOpenedMemberFolder(null), 20);
  useMobileBackHandler(Boolean(selectedBookForDetail), () => setSelectedBookForDetail(null), 25);

  // Muat memori bacaan dan sinkronkan secara reaktif
  useEffect(() => {
    setReadingProgressMap(readingProgressService.getAllProgress(user?.id));

    const handleProgressUpdated = () => {
      setReadingProgressMap(readingProgressService.getAllProgress(user?.id));
    };

    window.addEventListener('maktabah:reading_progress_updated', handleProgressUpdated);
    return () => window.removeEventListener('maktabah:reading_progress_updated', handleProgressUpdated);
  }, [user?.id]);

  // Signed URL Cache untuk Covers
  const [coverUrls, setCoverUrls] = useState<Record<string, string>>(
    () => initialWarmup?.coverUrlMap || {}
  );
  const categoriesCacheMetaRef = useRef<{ userId?: string; fetchedAt: number }>({
    userId: initialWarmup?.categories?.length ? user?.id : undefined,
    fetchedAt: initialWarmup?.categories?.length ? Date.now() : 0
  });
  const collectionsSyncedUserRef = useRef<string | undefined>(
    initialWarmup ? user?.id : undefined
  );

  const applyCoverMapForBooks = async (targetBooks: Book[]) => {
    const booksWithCover = targetBooks.filter((b) => Boolean(b.cover_path));
    if (booksWithCover.length === 0) return;

    const signedByPath = await batchResolveBookCoverUrls(
      booksWithCover.map((b) => b.cover_path),
      { waitForPixels: false }
    );
    setCoverUrls((prev) => {
      let changed = false;
      const next = { ...prev };
      for (const b of booksWithCover) {
        const rawResolved =
          (b.cover_path && (signedByPath[b.cover_path] || getSyncCachedCoverUrl(b.cover_path))) || null;
        const resolved = getPreferBlobUrl(rawResolved) || rawResolved;
        if (resolved && next[b.id] !== resolved) {
          next[b.id] = resolved;
          changed = true;
        }
      }
      return changed ? next : prev;
    });
  };

  // Function untuk memuat koleksi pribadi pemustaka (My Library & Favourites) secara independen
  const loadCollections = async (currentUserId: string) => {
    try {
      const [colRes, libBooksRes, favBooksRes] = await Promise.all([
        catalogService.getUserCollections(currentUserId),
        catalogService.getSavedLibraryBooks(currentUserId, { slim: true }),
        catalogService.getFavouriteBooks(currentUserId, { slim: true })
      ]);

      setLibraryBookIds(colRes.libraryBookIds);
      setFavouriteBookIds(colRes.favouriteBookIds);
      collectionsSyncedUserRef.current = currentUserId;

      if (libBooksRes.books) setLibraryBooks(libBooksRes.books);
      if (favBooksRes.books) setFavouriteBooks(favBooksRes.books);

      const allCollectionBooks = [...(libBooksRes.books || []), ...(favBooksRes.books || [])];
      if (allCollectionBooks.length > 0) {
        await applyCoverMapForBooks(allCollectionBooks);
      }
    } catch (err) {
      console.warn('Gagal memuat koleksi pribadi:', err);
    }
  };

  const discoverPageSize = isDesktopViewport ? 12 : 4;

  // Muat daftar bahasa katalog terbit secara terpisah agar dropdown bahasa selalu lengkap lintas halaman
  useEffect(() => {
    let isMounted = true;
    catalogService.getPublishedLanguages().then((langs) => {
      if (isMounted) setAvailableLanguages(langs);
    });
    return () => {
      isMounted = false;
    };
  }, [user?.id]);

  // Muat buku yang sedang dibaca untuk strip "Lanjutkan Membaca" di puncak Discover (maks 4 buku aktif)
  useEffect(() => {
    let isMounted = true;
    const inProgressIds = Object.entries(readingProgressMap)
      .filter(([, prog]) => classifyBookReadStatus(prog) === 'in_progress')
      .sort((a, b) => {
        const tA = a[1]?.updatedAt ? new Date(a[1].updatedAt).getTime() : 0;
        const tB = b[1]?.updatedAt ? new Date(b[1].updatedAt).getTime() : 0;
        return tB - tA;
      })
      .slice(0, 8)
      .map(([id]) => id);

    if (inProgressIds.length === 0) {
      setContinueReadingBooks([]);
      return;
    }

    const warmAll = getMemberWarmupSnapshot(user?.id)?.allPublishedBooks || [];
    const warmById = new Map(warmAll.map((b) => [b.id, b]));
    const matchedFromWarm = inProgressIds.map((id) => warmById.get(id)).filter((b): b is Book => Boolean(b));
    const missingIds = inProgressIds.filter((id) => !warmById.has(id));

    if (matchedFromWarm.length > 0 && missingIds.length === 0) {
      setContinueReadingBooks(matchedFromWarm);
      void applyCoverMapForBooks(matchedFromWarm);
      return;
    }

    catalogService.getBooksByIds(inProgressIds, { slim: true }).then((fetched) => {
      if (!isMounted) return;
      setContinueReadingBooks(fetched);
      void applyCoverMapForBooks(fetched);
    });

    return () => {
      isMounted = false;
    };
  }, [readingProgressMap, user?.id]);

  // Muat data buku terpaginasi dan kategori
  const isDefaultDiscoverQuery =
    selectedCategory === 'all' &&
    !debouncedSearchQuery.trim() &&
    selectedLanguage === 'all' &&
    selectedDdcClass === 'all' &&
    selectedReadStatus === 'all' &&
    sortBy === 'newest' &&
    discoverPage === 1;

  const loadData = async (options?: { forceRefreshMeta?: boolean }) => {
    const requestSeq = ++catalogLoadSeqRef.current;
    setCatalogError(null);
    if (books.length === 0) {
      setLoadingCatalog(true);
    }

    if (!options?.forceRefreshMeta && isDefaultDiscoverQuery && user?.id) {
      await waitForActiveWarmup(user.id, 'member');
      if (requestSeq !== catalogLoadSeqRef.current) return;
      const warm = getMemberWarmupSnapshot(user.id);
      if (warm && warm.allPublishedBooks.length > 0) {
        const pagedBooks = warm.allPublishedBooks.slice(0, discoverPageSize);
        if (pagedBooks.length > 0) {
          setBooks(pagedBooks);
          setTotalDiscoverCount(warm.totalDiscoverCount);
          setCategories(warm.categories);
          categoriesCacheMetaRef.current = { userId: user.id, fetchedAt: Date.now() };
          setLibraryBookIds(warm.libraryBookIds);
          setFavouriteBookIds(warm.favouriteBookIds);
          collectionsSyncedUserRef.current = user.id;
          if (warm.libraryBooks.length > 0) setLibraryBooks(warm.libraryBooks);
          if (warm.favouriteBooks.length > 0) setFavouriteBooks(warm.favouriteBooks);
          setCoverUrls((prev) => ({ ...prev, ...warm.coverUrlMap }));
          setLoadingCatalog(false);
          return;
        }
      }
    }

    if (!isOnline && user?.id) {
      const offlineAllowed = localFileVault.isOfflineAccessAllowed(user.id);
      const savedBooks = offlineAllowed
        ? localFileVault.listVaultEntries(user.id).map(vaultEntryToBook)
        : [];
      const filteredOffline = savedBooks.filter((b) => {
        if (!matchesBookExtendedSearch(b, debouncedSearchQuery)) return false;
        if (selectedCategory !== 'all' && b.category_id !== selectedCategory) return false;
        if (selectedLanguage !== 'all' && normalizeBookLanguageCode(b.language) !== normalizeBookLanguageCode(selectedLanguage)) {
          return false;
        }
        if (selectedDdcClass !== 'all') {
          const firstDigit = (b.ddc_number || '').trim().charAt(0);
          if (firstDigit !== selectedDdcClass) return false;
        }
        if (selectedReadStatus !== 'all' && classifyBookReadStatus(readingProgressMap[b.id]) !== selectedReadStatus) {
          return false;
        }
        return true;
      });
      if (requestSeq !== catalogLoadSeqRef.current) return;
      setBooks(filteredOffline);
      setTotalDiscoverCount(filteredOffline.length);
      if (savedBooks.length > 0) {
        setLibraryBooks((prev) => (prev.length > 0 ? prev : savedBooks));
      }
      setCatalogError(
        offlineAllowed
          ? null
          : isIndonesian
          ? 'Masa tenggang offline 7 hari telah habis. Hubungkan internet sekali untuk memverifikasi sesi.'
          : '7-day offline grace window expired. Connect to the internet once to verify your session.'
      );
      setLoadingCatalog(false);
      return;
    }

    setLoadingCatalog(true);
    try {
      const readStatusIdFilter =
        selectedReadStatus !== 'all'
          ? getBookIdsByReadStatus(readingProgressMap, selectedReadStatus)
          : {};

      const shouldFetchCategories =
        Boolean(options?.forceRefreshMeta) ||
        categories.length === 0 ||
        categoriesCacheMetaRef.current.userId !== user?.id ||
        Date.now() - categoriesCacheMetaRef.current.fetchedAt >= CATEGORIES_CACHE_TTL_MS;

      const [bookRes, catRes] = await Promise.all([
        catalogService.getBooks({
          categoryId: selectedCategory,
          searchQuery: debouncedSearchQuery,
          language: selectedLanguage,
          ddcMainClass: selectedDdcClass,
          sortBy,
          ...readStatusIdFilter,
          status: 'published', // Pemustaka HANYA bisa membaca status published
          page: discoverPage,
          pageSize: discoverPageSize,
          slim: true
        }),
        shouldFetchCategories
          ? catalogService.getCategoriesWithBookCounts('published')
          : Promise.resolve({ categories: null as (Category & { book_count?: number })[] | null })
      ]);

      // Abaikan respons kadaluwarsa jika pengguna sudah mengubah pencarian/filter/halaman
      if (requestSeq !== catalogLoadSeqRef.current) return;

      if (bookRes.error) {
        setCatalogError(bookRes.error);
      } else {
        setBooks(bookRes.books);
        setTotalDiscoverCount(bookRes.count);
        void applyCoverMapForBooks(bookRes.books);
      }

      if (catRes.categories) {
        setCategories(catRes.categories);
        categoriesCacheMetaRef.current = { userId: user?.id, fetchedAt: Date.now() };
      }

      if (user?.id) {
        if (activeMenu === 'library' || activeMenu === 'favourites') {
          await loadCollections(user.id);
        } else if (
          Boolean(options?.forceRefreshMeta) ||
          collectionsSyncedUserRef.current !== user.id
        ) {
          const colRes = await catalogService.getUserCollections(user.id);
          if (requestSeq !== catalogLoadSeqRef.current) return;
          setLibraryBookIds(colRes.libraryBookIds);
          setFavouriteBookIds(colRes.favouriteBookIds);
          collectionsSyncedUserRef.current = user.id;
        }
      }
    } catch (err) {
      if (requestSeq !== catalogLoadSeqRef.current) return;
      setCatalogError(err instanceof Error ? err.message : 'Gagal memuat katalog');
    } finally {
      if (requestSeq === catalogLoadSeqRef.current) {
        setLoadingCatalog(false);
      }
    }
  };

  const progressFilterKey =
    selectedReadStatus === 'all'
      ? 'all'
      : Object.entries(readingProgressMap)
          .map(([id, p]) => `${id}:${classifyBookReadStatus(p)}`)
          .sort()
          .join('|');

  useEffect(() => {
    loadData();
  }, [
    selectedCategory,
    debouncedSearchQuery,
    selectedLanguage,
    selectedDdcClass,
    selectedReadStatus,
    sortBy,
    discoverPage,
    discoverPageSize,
    progressFilterKey,
    user?.id,
    isOnline
  ]);

  useEffect(() => {
    if (!user?.id || isOnline) return;
    const handleVaultChanged = () => {
      void loadData();
    };
    window.addEventListener(VAULT_UPDATED_EVENT, handleVaultChanged);
    return () => window.removeEventListener(VAULT_UPDATED_EVENT, handleVaultChanged);
  }, [user?.id, isOnline]);

  useEffect(() => {
    if (user?.id && (activeMenu === 'library' || activeMenu === 'favourites')) {
      loadCollections(user.id);
    }
  }, [activeMenu, user?.id]);

  const handleDiscoverPageChange = (nextPage: number) => {
    const totalPages = Math.max(1, Math.ceil(totalDiscoverCount / discoverPageSize));
    const bounded = Math.min(Math.max(1, nextPage), totalPages);
    setDiscoverPage(bounded);
    if (typeof window !== 'undefined') {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    }
  };

  const resetAllDiscoverFilters = () => {
    setSearchQuery('');
    setSelectedCategory('all');
    setSelectedLanguage('all');
    setSelectedDdcClass('all');
    setSelectedReadStatus('all');
    setSortBy('newest');
    setDiscoverPage(1);
  };

  const toastTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  useEffect(() => {
    return () => {
      if (toastTimerRef.current) {
        clearTimeout(toastTimerRef.current);
      }
    };
  }, []);

  const showToast = (msg: string) => {
    setCollectionMsg(msg);
    if (toastTimerRef.current) {
      clearTimeout(toastTimerRef.current);
    }
    toastTimerRef.current = setTimeout(() => setCollectionMsg(null), 3000);
  };

  const handleToggleLibrary = async (bookId: string) => {
    if (!user) return;
    const isCurrentlyIn = libraryBookIds.includes(bookId);

    // Optimistic state update untuk responsivitas seketika
    setLibraryBookIds(prev => 
      isCurrentlyIn ? prev.filter(id => id !== bookId) : [...prev, bookId]
    );

    const res = await catalogService.toggleMyLibrary(user.id, bookId, isCurrentlyIn);
    if (res.success) {
      invalidateCatalogPrefetchCache(user.id);
      showToast(
        isCurrentlyIn
          ? (isIndonesian ? 'Buku dihapus dari My Library.' : 'Book removed from My Library.')
          : (isIndonesian ? 'Buku berhasil disimpan ke My Library!' : 'Book saved to My Library!')
      );
      await loadCollections(user.id);
    } else {
      // Kembalikan state jika ada kegalan server
      setLibraryBookIds(prev => 
        isCurrentlyIn ? [...prev, bookId] : prev.filter(id => id !== bookId)
      );
      showToast(`${isIndonesian ? 'Gagal' : 'Error'}: ${res.error || (isIndonesian ? 'Terjadi kesalahan' : 'An error occurred')}`);
    }
  };

  const handleToggleFavourite = async (bookId: string) => {
    if (!user) return;
    const isCurrentlyFav = favouriteBookIds.includes(bookId);

    // Optimistic state update untuk responsivitas seketika
    setFavouriteBookIds(prev => 
      isCurrentlyFav ? prev.filter(id => id !== bookId) : [...prev, bookId]
    );

    const res = await catalogService.toggleFavourite(user.id, bookId, isCurrentlyFav);
    if (res.success) {
      invalidateCatalogPrefetchCache(user.id);
      showToast(
        isCurrentlyFav
          ? (isIndonesian ? 'Buku dihapus dari Favourites.' : 'Book removed from Favourites.')
          : (isIndonesian ? 'Buku berhasil ditambahkan ke Favourites!' : 'Book added to Favourites!')
      );
      await loadCollections(user.id);
    } else {
      // Kembalikan state jika ada kegalan server
      setFavouriteBookIds(prev => 
        isCurrentlyFav ? [...prev, bookId] : prev.filter(id => id !== bookId)
      );
      showToast(`${isIndonesian ? 'Gagal' : 'Error'}: ${res.error || (isIndonesian ? 'Terjadi kesalahan' : 'An error occurred')}`);
    }
  };

  const handleReadBook = (book: Book, startPage?: number) => {
    // Buka modal pembaca PDF Flipbook HTML5 in-app dengan akses privat
    setSelectedBookForDetail(null);
    setReadingStartPage(startPage);
    setReadingBook(book);
  };



  return (
    <div className="min-h-[100dvh] bg-[#FAF7F0] flex flex-col md:flex-row text-[#0D3222] font-sans">
      {/* Mobile Header (Compact Sticky Top Bar: Logo kiri, Suka & 1 Tombol Siklus Tema kanan) */}
      <header className="md:hidden sticky top-0 z-30 pt-safe bg-white border-b border-[#2EAF90]/20 shrink-0">
        <div className="flex items-center justify-between px-3 py-1.5 h-14">
          <MaktabahLogo
            size="sm"
            imageClassName="h-11 sm:h-12 w-auto"
            onClick={triggerMaktabahRefresh}
            title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to reload page (Refresh)'}
          />
          <div className="flex items-center space-x-2">
            <button
              type="button"
              onClick={() => setActiveMenu('favourites')}
              aria-label={t('navFavourites')}
              title={t('navFavourites')}
              aria-pressed={activeMenu === 'favourites'}
              className={`min-h-[40px] min-w-[40px] px-2.5 rounded-xl border flex items-center justify-center transition-colors cursor-pointer ${
                activeMenu === 'favourites'
                  ? 'bg-[#166554] text-white border-[#166554]'
                  : 'bg-[#FAF7F0] text-[#166554] border-[#2EAF90]/25'
              }`}
            >
              <Heart className={`w-4 h-4 ${activeMenu === 'favourites' ? 'fill-current text-[#2EAF90]' : ''}`} />
            </button>
            <button
              type="button"
              onClick={cycleTheme}
              aria-label={
                isIndonesian
                  ? `Tema saat ini: ${activeThemeLabel}. Ketuk untuk mengganti mode tampilan.`
                  : `Current theme: ${activeThemeLabel}. Tap to switch display mode.`
              }
              title={
                isIndonesian
                  ? `Mode saat ini: ${activeThemeLabel}. Ketuk untuk ganti (Terang / Sepia / Gelap).`
                  : `Current mode: ${activeThemeLabel}. Tap to switch (Light / Sepia / Dark).`
              }
              className="min-h-[40px] px-2.5 rounded-xl bg-[#FAF7F0] text-[#166554] border border-[#2EAF90]/25 flex items-center justify-center space-x-1.5 text-[11px] font-semibold cursor-pointer"
            >
              {theme === 'light' ? (
                <Sun className="w-4 h-4 text-[#166554] shrink-0" />
              ) : theme === 'brown' ? (
                <Palette className="w-4 h-4 text-[#166554] shrink-0" />
              ) : (
                <Moon className="w-4 h-4 text-[#2EAF90] shrink-0" />
              )}
              <span className="leading-none">{activeThemeLabel}</span>
            </button>
          </div>
        </div>
      </header>

      {/* Sidebar Desktop (>= 768px) */}
      <aside className={`
        ${desktopSidebarOpen 
          ? 'hidden md:flex md:w-64 md:sticky md:top-0 md:h-[100dvh]' 
          : 'hidden'
        }
        bg-white border-r border-[#2EAF90]/20 p-4 flex-col justify-between shrink-0 overflow-y-auto overscroll-contain transition-colors duration-200
      `}>
        <div className="space-y-4">
          {/* Logo & Collapse Button */}
          <div className="flex items-center justify-between px-1 pt-0.5 gap-2 pb-3 border-b border-[#2EAF90]/15">
            <MaktabahLogo
              size="md"
              imageClassName="h-16 sm:h-20 w-auto"
              onClick={triggerMaktabahRefresh}
              title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to reload page (Refresh)'}
            />

            <button
              type="button"
              onClick={() => setDesktopSidebarOpen(false)}
              className="p-1.5 rounded-lg text-[#166554] hover:bg-[#FAF7F0] transition-colors cursor-pointer border border-[#2EAF90]/25 hover:border-[#166554] shrink-0"
              title={isIndonesian ? 'Tutup Sidebar Menu' : 'Collapse Sidebar Menu'}
              aria-label={isIndonesian ? 'Tutup Sidebar Menu' : 'Collapse Sidebar Menu'}
            >
              <Menu className="w-4 h-4 text-[#166554]" />
            </button>
          </div>

          {/* Navigasi Utama Member */}
          <nav className="space-y-1">
            <button
              type="button"
              onClick={() => setActiveMenu('dashboard')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'dashboard'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <LayoutDashboard className="w-4 h-4" />
              <span>{t('navDashboard')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('discover')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'discover'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <Compass className="w-4 h-4" />
              <span>{t('navDiscover')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('categories')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'categories'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <Tag className="w-4 h-4" />
              <span>{t('navCategories')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('library')}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'library'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Bookmark className="w-4 h-4" />
                <span>{t('navMyLibrary')}</span>
              </div>
              {libraryBookIds.length > 0 && (
                <span className={`text-[10px] font-mono tabular-nums px-1.5 py-0.5 rounded-md font-bold ${
                  activeMenu === 'library' ? 'bg-white/15 text-[#2EAF90]' : 'bg-[#166554]/10 text-[#166554]'
                }`}>
                  {libraryBookIds.length}
                </span>
              )}
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('favourites')}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'favourites'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Heart className="w-4 h-4" />
                <span>{t('navFavourites')}</span>
              </div>
              {favouriteBookIds.length > 0 && (
                <span className={`text-[10px] font-mono tabular-nums px-1.5 py-0.5 rounded-md font-bold ${
                  activeMenu === 'favourites' ? 'bg-white/15 text-[#2EAF90]' : 'bg-rose-100 text-rose-700'
                }`}>
                  {favouriteBookIds.length}
                </span>
              )}
            </button>

            <div className="pt-3 mt-2 border-t border-[#2EAF90]/15">
              <button
                type="button"
                onClick={() => setActiveMenu('settings')}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                  activeMenu === 'settings'
                    ? 'bg-[#166554] text-white'
                    : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
                }`}
              >
                <Settings className="w-4 h-4" />
                <span>{t('navSettings')}</span>
              </button>
            </div>
          </nav>
        </div>

        {/* Profil Singkat & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 mt-4 space-y-2.5">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-white border border-[#2EAF90]/20">
            <button
              type="button"
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'light'
                  ? 'bg-[#166554] text-white'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeLight')}
            >
              <Sun className="w-3 h-3 text-amber-500" />
              <span>{t('themeLight')}</span>
            </button>
            <button
              type="button"
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'brown'
                  ? 'bg-[#2E5244] text-white'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeBrown')}
            >
              <Palette className="w-3 h-3 text-amber-700" />
              <span>{t('themeBrown')}</span>
            </button>
            <button
              type="button"
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'dark'
                  ? 'bg-[#0D3222] text-[#2EAF90]'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeDark')}
            >
              <Moon className="w-3 h-3 text-indigo-400" />
              <span>{t('themeDark')}</span>
            </button>
          </div>

          {/* Gambar & Nama Profil Interaktif */}
          <button
            type="button"
            onClick={() => setActiveMenu('settings')}
            className="w-full flex items-center space-x-3 p-2 rounded-xl bg-white border border-[#2EAF90]/20 hover:border-[#166554]/50 transition-colors cursor-pointer group text-left"
            title={isIndonesian ? 'Klik untuk menuju Pengaturan Profil' : 'Click to go to Profile Settings'}
          >
            <div className="relative shrink-0">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                name={profile?.display_name || user?.email}
                size="md"
                borderClassName="border-[#2EAF90]/40 group-hover:border-[#166554]"
                fallbackClassName="text-[#2EAF90]"
                className="bg-[#166554]"
              />
            </div>
            <div className="overflow-hidden flex-1 min-w-0">
              <div className="flex items-center justify-between">
                <p className="text-xs font-bold text-[#0D3222] group-hover:text-[#166554] transition-colors truncate">
                  {profile?.display_name || t('memberRole')}
                </p>
                <ChevronRight className="w-3.5 h-3.5 text-[#2EAF90] shrink-0 ml-1" />
              </div>
              <p className="text-[10px] text-[#2E5244] truncate font-mono">{user?.email}</p>
            </div>
          </button>

          <button
            type="button"
            onClick={() => refreshProfile()}
            className="w-full py-1.5 px-2 rounded-lg bg-white hover:bg-[#FAF7F0] text-[10px] font-semibold text-[#166554] border border-[#2EAF90]/20 flex items-center justify-center space-x-1.5 transition-colors cursor-pointer"
            title={isIndonesian ? 'Klik untuk memuat ulang status role dari database' : 'Click to reload role status from database'}
          >
            <RefreshCw className="w-3 h-3 text-[#166554]" />
            <span>{t('checkRoleUpdateBtn')}</span>
          </button>

          <PWAInstallButton variant="sidebar-light" />
        </div>
      </aside>

      {/* Konten Utama Area Pemustaka */}
      <main
        ref={mainScrollRef}
        className="flex-1 min-w-0 min-h-[calc(100dvh-3.5rem)] md:min-h-[100dvh] flex flex-col justify-between overflow-x-clip p-3 sm:p-4 md:p-5 lg:p-6 pb-mobile-tabbar md:pb-5 lg:pb-6"
      >
        <div className="w-full flex-1 flex flex-col min-h-0">
          {/* Tombol Hamburger Buka Sidebar di Desktop (Hanya muncul saat sidebar ditutup) */}
        {!desktopSidebarOpen && (
          <div className="hidden md:flex items-center mb-3 shrink-0">
            <button
              type="button"
              onClick={() => setDesktopSidebarOpen(true)}
              className="p-2 rounded-xl bg-white border border-[#2EAF90]/25 text-[#166554] hover:border-[#166554]/50 transition-colors cursor-pointer"
              title={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
              aria-label={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
            >
              <Menu className="w-4 h-4 lg:w-5 lg:h-5 text-[#166554]" />
            </button>
          </div>
        )}
        {/* Banner Toast Notifikasi Koleksi */}
        {collectionMsg && (
          <div className="fixed bottom-mobile-tabbar md:bottom-6 right-4 md:right-6 z-50 p-3 px-4 rounded-xl bg-[#0D3222] text-white border border-[#2EAF90]/40 shadow-lg text-xs font-semibold flex items-center space-x-2">
            <Check className="w-4 h-4 text-[#2EAF90]" />
            <span>{collectionMsg}</span>
          </div>
        )}
        {/* Header Pencarian, Filter Tambahan & Pengurutan: Hanya tampil di menu Discover */}
        {activeMenu === 'discover' && (() => {
          const isFilterActive = hasActiveDiscoverFilters({
            searchQuery,
            selectedCategory,
            selectedLanguage,
            selectedDdcClass,
            selectedReadStatus,
            sortBy
          });

          return (
            <div className="space-y-2.5 mb-3 lg:mb-5 shrink-0">
              {/* Baris Utama: Pencarian + Pengurutan + Reset */}
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div className="relative flex-1 sm:max-w-md min-w-0">
                  <Search className="w-3.5 h-3.5 lg:w-4 lg:h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    type="text"
                    enterKeyHint="search"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    onKeyDown={(e) => {
                      if (e.key === 'Enter') {
                        if (e.nativeEvent.isComposing || e.keyCode === 229) {
                          return;
                        }
                        handleCommitRecentSearch(searchQuery);
                      }
                    }}
                    placeholder={t('searchBookPlaceholder')}
                    className="w-full min-h-[40px] pl-8 lg:pl-10 pr-8 lg:pr-9 py-1.5 lg:py-2 rounded-xl bg-white border border-[#2EAF90]/25 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554] shadow-2xs placeholder:text-gray-400"
                  />
                  {searchQuery && (
                    <button
                      type="button"
                      onClick={() => setSearchQuery('')}
                      className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 rounded-full text-gray-400 hover:text-gray-700 hover:bg-gray-100 cursor-pointer"
                      title={t('reset')}
                      aria-label={t('reset')}
                    >
                      <X className="w-3.5 h-3.5" />
                    </button>
                  )}
                </div>

                <div className="flex items-center justify-between sm:justify-end gap-2 shrink-0">
                  <label className="flex items-center gap-1.5 text-xs text-[#2E5244] min-w-0">
                    <ArrowUpDown className="w-3.5 h-3.5 text-[#166554] shrink-0" />
                    <span className="hidden md:inline whitespace-nowrap">
                      {isIndonesian ? 'Urutkan:' : 'Sort:'}
                    </span>
                    <select
                      aria-label={isIndonesian ? 'Urutkan katalog buku' : 'Sort book catalog'}
                      value={sortBy}
                      onChange={(e) => setSortBy(e.target.value as DiscoverSortOption)}
                      className="min-h-[40px] py-1.5 px-2.5 lg:px-3 rounded-xl bg-white border border-[#2EAF90]/25 text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] cursor-pointer"
                    >
                      <option value="newest">{isIndonesian ? 'Terbaru' : 'Newest'}</option>
                      <option value="title_asc">{isIndonesian ? 'Judul (A–Z)' : 'Title (A–Z)'}</option>
                      <option value="title_desc">{isIndonesian ? 'Judul (Z–A)' : 'Title (Z–A)'}</option>
                      <option value="year_desc">{isIndonesian ? 'Tahun Terbit Terbaru' : 'Year (Newest)'}</option>
                      <option value="year_asc">{isIndonesian ? 'Tahun Terbit Terlama' : 'Year (Oldest)'}</option>
                      <option value="ddc_asc">{isIndonesian ? 'Notasi DDC (000–999)' : 'DDC Notation (000–999)'}</option>
                    </select>
                  </label>

                  {isFilterActive && (
                    <button
                      type="button"
                      onClick={resetAllDiscoverFilters}
                      className="min-h-[40px] py-1.5 px-3 rounded-xl bg-[#166554]/10 text-[#166554] hover:bg-[#166554] hover:text-white text-xs font-semibold flex items-center gap-1.5 transition-colors whitespace-nowrap shrink-0 cursor-pointer"
                      title={t('resetFilters')}
                    >
                      <RotateCcw className="w-3.5 h-3.5 shrink-0" />
                      <span>{t('resetFilters')}</span>
                    </button>
                  )}
                </div>
              </div>

              {/* Strip Riwayat Pencarian Cepat (Recent Searches) */}
              {recentSearches.length > 0 && (
                <div
                  data-testid="discover-recent-searches"
                  className="flex items-center gap-1.5 overflow-x-auto pb-0.5 shelf-scrollbar"
                >
                  <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-[#2E5244] whitespace-nowrap shrink-0 pr-0.5">
                    <History className="w-3 h-3 text-[#166554]" />
                    <span>{isIndonesian ? 'Pencarian Terakhir:' : 'Recent:'}</span>
                  </span>

                  {recentSearches.map((term) => {
                    const isCurrentSearch = searchQuery.trim().toLowerCase() === term.toLowerCase();
                    return (
                      <div
                        key={term}
                        className={`inline-flex items-center rounded-lg border text-[11px] font-medium transition-colors shrink-0 ${
                          isCurrentSearch
                            ? 'bg-[#166554] text-white border-[#166554]'
                            : 'bg-white text-[#0D3222] border-[#2EAF90]/25 hover:border-[#166554]/50 hover:bg-[#FAF7F0]'
                        }`}
                      >
                        <button
                          type="button"
                          onClick={() => {
                            setSearchQuery(term);
                            setDebouncedSearchQuery(term);
                            setDiscoverPage(1);
                            handleCommitRecentSearch(term);
                          }}
                          className="pl-2.5 pr-1.5 py-0.5 cursor-pointer truncate max-w-[160px]"
                          title={isIndonesian ? `Cari ulang "${term}"` : `Search "${term}" again`}
                        >
                          {term}
                        </button>
                        <button
                          type="button"
                          onClick={(e) => handleRemoveRecentSearch(term, e)}
                          className={`pr-2 pl-0.5 py-0.5 rounded-r-lg transition-colors cursor-pointer ${
                            isCurrentSearch
                              ? 'text-white/80 hover:text-white'
                              : 'text-gray-400 hover:text-rose-600'
                          }`}
                          title={isIndonesian ? `Hapus "${term}" dari riwayat` : `Remove "${term}"`}
                          aria-label={isIndonesian ? `Hapus ${term}` : `Remove ${term}`}
                        >
                          <X className="w-3 h-3" />
                        </button>
                      </div>
                    );
                  })}

                  <button
                    type="button"
                    onClick={handleClearAllRecentSearches}
                    className="ml-1 px-2 py-0.5 rounded-lg text-[10px] font-semibold text-gray-500 hover:text-rose-700 hover:bg-rose-50 transition-colors whitespace-nowrap shrink-0 cursor-pointer"
                    title={isIndonesian ? 'Bersihkan seluruh riwayat pencarian' : 'Clear all recent searches'}
                  >
                    {isIndonesian ? 'Hapus Riwayat' : 'Clear All'}
                  </button>
                </div>
              )}

              {/* Baris Filter Sekunder: Kategori, Bahasa, Kelas DDC Utama, Status Baca */}
              <div className="flex items-center gap-2 overflow-x-auto pb-1 sm:pb-0 sm:flex-wrap shelf-scrollbar">
                <span className="hidden lg:inline-flex items-center gap-1 text-[11px] font-semibold text-[#2E5244] whitespace-nowrap shrink-0">
                  <Filter className="w-3 h-3 text-[#166554]" />
                  <span>{isIndonesian ? 'Filter:' : 'Filters:'}</span>
                </span>

                <select
                  aria-label={t('categoryFilterLabel')}
                  value={selectedCategory}
                  onChange={(e) => {
                    setSelectedCategory(e.target.value);
                    setDiscoverPage(1);
                  }}
                  className="min-h-[38px] py-1.5 px-2.5 rounded-xl bg-white border border-[#2EAF90]/25 text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] shrink-0 cursor-pointer"
                >
                  <option value="all">{t('allCategories')}</option>
                  {categories.map((c) => (
                    <option key={c.id} value={c.id}>{c.name}</option>
                  ))}
                </select>

                <select
                  aria-label={isIndonesian ? 'Filter Bahasa Naskah' : 'Filter Language'}
                  value={selectedLanguage}
                  onChange={(e) => {
                    setSelectedLanguage(e.target.value);
                    setDiscoverPage(1);
                  }}
                  className="min-h-[38px] py-1.5 px-2.5 rounded-xl bg-white border border-[#2EAF90]/25 text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] shrink-0 cursor-pointer"
                >
                  <option value="all">{isIndonesian ? 'Semua Bahasa' : 'All Languages'}</option>
                  {availableLanguages.map((lang) => (
                    <option key={lang} value={lang}>
                      {formatBookLanguageLabel(lang, isIndonesian)}
                    </option>
                  ))}
                </select>

                <select
                  aria-label={isIndonesian ? 'Filter Kelas DDC Utama' : 'Filter DDC Main Class'}
                  value={selectedDdcClass}
                  onChange={(e) => {
                    setSelectedDdcClass(e.target.value);
                    setDiscoverPage(1);
                  }}
                  className="min-h-[38px] py-1.5 px-2.5 rounded-xl bg-white border border-[#2EAF90]/25 text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] shrink-0 cursor-pointer"
                >
                  <option value="all">{isIndonesian ? 'Semua Kelas DDC' : 'All DDC Classes'}</option>
                  {DDC_MAIN_CLASSES.map((mc) => (
                    <option key={mc.code} value={mc.code.charAt(0)}>
                      {mc.code} · {isIndonesian ? mc.titleId : mc.titleEn}
                    </option>
                  ))}
                </select>

                <select
                  aria-label={isIndonesian ? 'Filter Status Baca' : 'Filter Reading Status'}
                  value={selectedReadStatus}
                  onChange={(e) => {
                    setSelectedReadStatus(e.target.value as BookReadStatusFilter);
                    setDiscoverPage(1);
                  }}
                  className="min-h-[38px] py-1.5 px-2.5 rounded-xl bg-white border border-[#2EAF90]/25 text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] shrink-0 cursor-pointer"
                >
                  <option value="all">{isIndonesian ? 'Semua Status Baca' : 'All Reading Status'}</option>
                  <option value="unread">{isIndonesian ? 'Belum Dibaca' : 'Unread'}</option>
                  <option value="in_progress">{isIndonesian ? 'Sedang Dibaca' : 'In Progress'}</option>
                  <option value="completed">{isIndonesian ? 'Selesai Dibaca' : 'Completed'}</option>
                </select>
              </div>
            </div>
          );
        })()}

        {/* View Dashboard */}
        {activeMenu === 'dashboard' && (
          <MemberDashboardView
            onReadBook={handleReadBook}
            onNavigateDiscover={() => setActiveMenu('discover')}
          />
        )}

        {/* View Settings */}
        {activeMenu === 'settings' && <SettingsView />}

        {/* View Discover */}
        {activeMenu === 'discover' && (() => {
          const totalPages = Math.max(1, Math.ceil(totalDiscoverCount / discoverPageSize));
          const safeDiscoverPage = Math.min(discoverPage, totalPages);
          const rangeStart = totalDiscoverCount === 0 ? 0 : (safeDiscoverPage - 1) * discoverPageSize + 1;
          const rangeEnd = Math.min(safeDiscoverPage * discoverPageSize, totalDiscoverCount);
          const isFilterActive = hasActiveDiscoverFilters({
            searchQuery,
            selectedCategory,
            selectedLanguage,
            selectedDdcClass,
            selectedReadStatus,
            sortBy
          });
          const continueItems = isFilterActive
            ? []
            : getContinueReadingStripItems(continueReadingBooks, readingProgressMap, 4);
          const visibleDesktopPages = getVisiblePaginationPages(safeDiscoverPage, totalPages);

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-5 min-h-0">
              {/* Strip Lanjutkan Membaca di Puncak Discover (Otomatis sembunyi saat pencarian/filter aktif) */}
              {!isFilterActive && continueItems.length > 0 && (
                <DiscoverContinueReadingStrip
                  items={continueItems}
                  onReadBook={handleReadBook}
                  onSelectBook={setSelectedBookForDetail}
                  isIndonesian={isIndonesian}
                />
              )}

              <div className="flex items-center justify-between gap-2 shrink-0">
                <div className="min-w-0">
                  <h2 className="text-base sm:text-lg lg:text-2xl font-bold font-serif text-[#166554] tracking-tight truncate">
                    {t('discoverTitle')}
                  </h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
                    {t('discoverSubtitle')}
                  </p>
                </div>
                <span className="text-xs font-mono tabular-nums font-semibold text-[#2E5244] whitespace-nowrap shrink-0">
                  {totalDiscoverCount} {t('readyBooksBadge')}
                </span>
              </div>

              {/* Banner Indikator Kategori Terpilih */}
              {selectedCategory !== 'all' && (
                <div className="p-2 lg:p-3 px-3 lg:px-4 rounded-xl bg-[#166554]/10 border border-[#166554]/20 flex items-center justify-between gap-2 text-xs text-[#166554] shrink-0">
                  <div className="flex items-center space-x-1.5 min-w-0">
                    <Tag className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
                    <span className="truncate">
                      {t('displayingCategory')}{' '}
                      <strong>{categories.find(c => c.id === selectedCategory)?.name || selectedCategory}</strong>{' '}
                      <span className="font-mono tabular-nums">({totalDiscoverCount})</span>
                    </span>
                  </div>
                  <button
                    type="button"
                    onClick={() => setSelectedCategory('all')}
                    className="py-1 px-2.5 rounded-lg bg-white border border-[#166554]/30 hover:bg-[#166554] hover:text-white transition-colors font-semibold text-[11px] flex items-center space-x-1 shrink-0 cursor-pointer"
                  >
                    <RotateCcw className="w-3 h-3 text-[#2EAF90]" />
                    <span>{t('showAllCategories')}</span>
                  </button>
                </div>
              )}

              {catalogError && (
                <div className="p-3 lg:p-4 rounded-2xl bg-amber-50 border border-amber-200 text-amber-900 text-xs flex items-center justify-between gap-3 shrink-0">
                  <div className="flex items-center space-x-2 min-w-0">
                    <AlertCircle className="w-4 h-4 text-amber-700 shrink-0" />
                    <span className="truncate">{catalogError}</span>
                  </div>
                  <button
                    type="button"
                    onClick={() => loadData({ forceRefreshMeta: true })}
                    className="px-3 py-1.5 rounded-lg bg-amber-900 text-white text-xs font-semibold whitespace-nowrap shrink-0 cursor-pointer"
                  >
                    {isIndonesian ? 'Coba Lagi' : 'Retry'}
                  </button>
                </div>
              )}

              {/* Loading Skeleton State */}
              {loadingCatalog && books.length === 0 && (
                <div className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4 flex-1">
                  {Array.from({ length: discoverPageSize }).map((_, idx) => (
                    <div
                      key={`discover-skeleton-${idx}`}
                      className="rounded-2xl bg-white border border-[#2EAF90]/20 p-3 space-y-2.5 animate-pulse min-h-[220px] lg:min-h-[300px]"
                    >
                      <div className="aspect-[3/4] w-full bg-gray-100 rounded-xl" />
                      <div className="h-3.5 w-3/4 bg-gray-200 rounded" />
                      <div className="h-3 w-1/2 bg-gray-100 rounded" />
                    </div>
                  ))}
                </div>
              )}

              {/* Empty State Riil & Filtered Empty State */}
              {!loadingCatalog && books.length === 0 && (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-2xl bg-white border border-[#2EAF90]/20 text-center space-y-3">
                  <div className="w-12 h-12 rounded-2xl bg-[#FAF7F0] flex items-center justify-center mx-auto text-[#166554]">
                    <BookOpen className="w-6 h-6 text-[#166554]" />
                  </div>
                  {isFilterActive ? (
                    <>
                      <h3 className="text-sm lg:text-base font-bold font-serif text-[#0D3222]">
                        {isIndonesian ? 'Tidak Ada Buku yang Cocok' : 'No Matching Books Found'}
                      </h3>
                      <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                        {isIndonesian
                          ? 'Tidak ditemukan koleksi naskah yang sesuai dengan kombinasi pencarian, filter, atau status baca saat ini.'
                          : 'No manuscripts match your current search, filters, or reading status selection.'}
                      </p>
                      <button
                        type="button"
                        onClick={resetAllDiscoverFilters}
                        className="py-2 px-4 rounded-xl bg-[#166554] text-white text-xs font-bold inline-flex items-center space-x-1.5 hover:bg-[#0D3222] transition-colors cursor-pointer"
                      >
                        <RotateCcw className="w-3.5 h-3.5 text-[#2EAF90]" />
                        <span>{isIndonesian ? 'Bersihkan Filter' : 'Clear Filters'}</span>
                      </button>
                    </>
                  ) : (
                    <>
                      <h3 className="text-sm lg:text-base font-bold font-serif text-[#0D3222]">
                        {isIndonesian ? 'Belum Ada Buku Diterbitkan' : 'No Published Books Yet'}
                      </h3>
                      <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                        {isIndonesian
                          ? 'Buku yang berstatus published akan tampil di katalog ini.'
                          : 'Books with published status will appear in this catalog.'}
                      </p>
                    </>
                  )}
                </div>
              )}

              {/* Grid Kartu Buku 3D: Mobile/Tablet 4 Buku (2x2), Desktop 12 Buku (3 baris x 4 kolom) + Pagination */}
              {books.length > 0 && (
                <div className="flex-1 flex flex-col justify-between gap-3 lg:gap-5 min-h-0">
                  {/* Mobile & Tablet (< 1024px): 4 Buku per halaman dari server-side query */}
                  <div
                    key={`discover-mobile-page-${safeDiscoverPage}`}
                    className={`lg:hidden grid grid-cols-2 ${
                      books.length <= 2 ? 'grid-rows-1' : ''
                    } gap-2.5 sm:gap-3.5 animate-slide-smooth ${loadingCatalog ? 'opacity-60 transition-opacity' : ''}`}
                  >
                    {books.map((b) => (
                      <Book3DCard
                        key={b.id}
                        book={b}
                        coverUrl={coverUrls[b.id]}
                        isLib={libraryBookIds.includes(b.id)}
                        isFav={favouriteBookIds.includes(b.id)}
                        progress={readingProgressMap[b.id]}
                        onSelectBook={setSelectedBookForDetail}
                        onReadBook={handleReadBook}
                        onToggleLibrary={handleToggleLibrary}
                        onToggleFavourite={handleToggleFavourite}
                      />
                    ))}
                  </div>

                  {/* Mobile & Tablet Pagination Bar */}
                  {totalPages > 1 && (
                    <div className="lg:hidden relative z-20 flex items-center justify-between px-3 py-2 bg-white rounded-xl border border-[#2EAF90]/30 shadow-2xs shrink-0">
                      <button
                        type="button"
                        onClick={() => handleDiscoverPageChange(safeDiscoverPage - 1)}
                        disabled={safeDiscoverPage <= 1 || loadingCatalog}
                        className="px-3 py-1.5 rounded-lg bg-[#FAF7F0] text-[#166554] font-bold text-xs disabled:opacity-40 cursor-pointer whitespace-nowrap"
                      >
                        ← {isIndonesian ? 'Sebelumnya' : 'Prev'}
                      </button>
                      <span className="text-xs font-mono tabular-nums font-bold text-[#2E5244]">
                        {isIndonesian ? 'Hal' : 'Page'} {safeDiscoverPage} / {totalPages}
                      </span>
                      <button
                        type="button"
                        onClick={() => handleDiscoverPageChange(safeDiscoverPage + 1)}
                        disabled={safeDiscoverPage >= totalPages || loadingCatalog}
                        className="px-3 py-1.5 rounded-lg bg-[#166554] text-[#2EAF90] font-bold text-xs disabled:opacity-40 cursor-pointer whitespace-nowrap"
                      >
                        {isIndonesian ? 'Selanjutnya' : 'Next'} →
                      </button>
                    </div>
                  )}

                  {/* Desktop (>= 1024px): 12 Buku per halaman (3 baris x 4 kolom) */}
                  <div
                    key={`discover-desktop-page-${safeDiscoverPage}`}
                    className={`hidden lg:grid lg:grid-cols-4 gap-4 animate-slide-smooth ${
                      loadingCatalog ? 'opacity-60 transition-opacity' : ''
                    }`}
                  >
                    {books.map((b) => (
                      <Book3DCard
                        key={b.id}
                        book={b}
                        coverUrl={coverUrls[b.id]}
                        isLib={libraryBookIds.includes(b.id)}
                        isFav={favouriteBookIds.includes(b.id)}
                        progress={readingProgressMap[b.id]}
                        onSelectBook={setSelectedBookForDetail}
                        onReadBook={handleReadBook}
                        onToggleLibrary={handleToggleLibrary}
                        onToggleFavourite={handleToggleFavourite}
                      />
                    ))}
                  </div>

                  {/* Desktop Pagination Bar */}
                  <div className="hidden lg:flex items-center justify-between gap-4 px-4 py-3 bg-white rounded-2xl border border-[#2EAF90]/25 shadow-2xs shrink-0">
                    <p className="text-xs text-[#2E5244] font-mono tabular-nums">
                      {isIndonesian
                        ? `Menampilkan ${rangeStart}–${rangeEnd} dari ${totalDiscoverCount} buku`
                        : `Showing ${rangeStart}–${rangeEnd} of ${totalDiscoverCount} books`}
                    </p>

                    {totalPages > 1 && (
                      <nav
                        aria-label={isIndonesian ? 'Navigasi halaman katalog' : 'Catalog pagination'}
                        className="flex items-center gap-1.5"
                      >
                        <button
                          type="button"
                          onClick={() => handleDiscoverPageChange(safeDiscoverPage - 1)}
                          disabled={safeDiscoverPage <= 1 || loadingCatalog}
                          className="min-h-[36px] px-3 py-1.5 rounded-xl bg-[#FAF7F0] hover:bg-[#166554]/10 border border-[#2EAF90]/25 text-xs font-semibold text-[#166554] disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 transition-colors cursor-pointer whitespace-nowrap"
                        >
                          <ChevronLeft className="w-3.5 h-3.5" />
                          <span>{isIndonesian ? 'Sebelumnya' : 'Previous'}</span>
                        </button>

                        {visibleDesktopPages.map((item, idx) =>
                          item === 'ellipsis' ? (
                            <span
                              key={`ellipsis-${idx}`}
                              className="px-2 text-xs font-mono text-[#2E5244]"
                              aria-hidden="true"
                            >
                              …
                            </span>
                          ) : (
                            <button
                              key={`page-${item}`}
                              type="button"
                              onClick={() => handleDiscoverPageChange(item)}
                              disabled={loadingCatalog}
                              aria-current={item === safeDiscoverPage ? 'page' : undefined}
                              className={`min-w-[36px] min-h-[36px] px-2.5 py-1.5 rounded-xl text-xs font-mono tabular-nums font-bold transition-colors cursor-pointer ${
                                item === safeDiscoverPage
                                  ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
                                  : 'bg-[#FAF7F0] text-[#0D3222] hover:bg-[#166554]/10 border border-[#2EAF90]/20'
                              }`}
                            >
                              {item}
                            </button>
                          )
                        )}

                        <button
                          type="button"
                          onClick={() => handleDiscoverPageChange(safeDiscoverPage + 1)}
                          disabled={safeDiscoverPage >= totalPages || loadingCatalog}
                          className="min-h-[36px] px-3 py-1.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-xs font-semibold text-[#2EAF90] disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 transition-colors cursor-pointer whitespace-nowrap"
                        >
                          <span>{isIndonesian ? 'Selanjutnya' : 'Next'}</span>
                          <ChevronRight className="w-3.5 h-3.5" />
                        </button>
                      </nav>
                    )}
                  </div>
                </div>
              )}
            </div>
          );
        })()}

        {/* View Categories */}
        {activeMenu === 'categories' && (() => {
          const memberColorMap = categoryColorService.resolveCategoryColorMap(categories);
          const getMemberCatTheme = (cat: Category) => {
            const colorId = memberColorMap[cat.id];
            return categoryColorService.resolveThemeByIdOrHex(colorId);
          };

          return (
            <div className="w-full flex-1 flex flex-col justify-start gap-2.5 sm:gap-4 lg:gap-6 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold font-serif text-[#0D3222] tracking-tight">{t('categoriesTitle')}</h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('categoriesSubtitle')}
                  </p>
                </div>
                <span className="text-xs font-mono tabular-nums font-semibold text-[#2E5244] shrink-0">
                  {categories.length} {t('fieldsOfStudyBadge')}
                </span>
              </div>

              {/* Rak Arsip Dokumen & Folder Keilmuan 3D Bertingkat */}
              <div className="flex-1 min-h-0 flex flex-col justify-between rounded-2xl bg-[#19120D] border border-[#2EAF90]/25 p-3 sm:p-6 gap-3 sm:gap-5">
                <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-2 sm:gap-3 pb-2.5 sm:pb-4 border-b border-white/10">
                  <div className="flex items-start sm:items-center space-x-2.5 sm:space-x-3.5">
                    <div className="w-8 h-8 sm:w-11 sm:h-11 rounded-lg sm:rounded-xl bg-[#166554] border border-[#2EAF90]/40 flex items-center justify-center text-[#2EAF90] shrink-0">
                      <span className="font-mono font-bold text-[11px] sm:text-sm tracking-tighter">
                        |||\
                      </span>
                    </div>
                    <div className="space-y-0.5 min-w-0">
                      <div className="flex items-center flex-wrap gap-x-2 gap-y-0.5">
                        <h3 className="font-serif font-bold text-[13px] sm:text-lg text-white tracking-tight leading-snug">
                          {isIndonesian
                            ? 'Rak Arsip Dokumen & Folder Keilmuan 3D'
                            : '3D Document Archive & Knowledge Folder Shelf'}
                        </h3>
                        <span className="text-[9px] sm:text-[10px] font-mono font-semibold text-[#2EAF90] uppercase tracking-wider shrink-0">
                          · {isIndonesian ? 'Interaktif' : 'Interactive'}
                        </span>
                      </div>
                      <p className="text-[10.5px] sm:text-xs text-stone-300/85 leading-snug sm:leading-relaxed line-clamp-2 sm:line-clamp-none">
                        {isIndonesian
                          ? 'Klik salah satu jilid folder di rak bawah untuk menarik dokumen keluar dari rak dan membukanya satu layar penuh.'
                          : 'Click any folder volume on the shelf below to pull the document out of the shelf and open it in full-page view.'}
                      </p>
                    </div>
                  </div>

                  <div className="flex items-center space-x-1.5 text-[#2EAF90] font-mono text-[10px] sm:text-[11px] shrink-0 self-end lg:self-center">
                    <BookOpen className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#2EAF90]" />
                    <span>
                      {isIndonesian ? 'Pilih Folder untuk Membuka' : 'Select a Folder to Open'}
                    </span>
                  </div>
                </div>

                <Category3DShelfStack
                  categories={categories}
                  getThemeForCategory={getMemberCatTheme}
                  onOpenFolder={(cat) => setOpenedMemberFolder(cat)}
                />
              </div>

              {/* Modal Folder Terbuka Satu Halaman Penuh (Gambar 3) */}
              {openedMemberFolder && (
                <CategoryOpenFolderModal
                  category={openedMemberFolder}
                  theme={getMemberCatTheme(openedMemberFolder)}
                  onClose={() => setOpenedMemberFolder(null)}
                  onNavigateToCatalog={(catId) => {
                    setOpenedMemberFolder(null);
                    setSelectedCategory(catId);
                    setSearchQuery('');
                    setActiveMenu('discover');
                  }}
                  onReadBookOverride={(b) => {
                    setOpenedMemberFolder(null);
                    handleReadBook(b);
                  }}
                  onSelectBookDetailOverride={(b) => {
                    setSelectedBookForDetail(b);
                  }}
                />
              )}
            </div>
          );
        })()}

        {/* View My Library (Menggunakan Rak Perpustakaan 3D + Filter Status Baca) */}
        {activeMenu === 'library' && (() => {
          const libIdSet = new Set(libraryBookIds);
          const displayedLib = [
            ...libraryBooks.filter((b) => libIdSet.has(b.id)),
            ...books.filter((b) => libIdSet.has(b.id) && !libraryBooks.some((lb) => lb.id === b.id))
          ];
          const libraryStatusCounts = countBooksByReadStatus(displayedLib, readingProgressMap);
          const filteredLib = filterBooksByReadStatus(
            displayedLib,
            readingProgressMap,
            libraryReadStatusFilter
          );

          const statusTabs: Array<{ key: BookReadStatusFilter; label: string; count: number }> = [
            {
              key: 'all',
              label: isIndonesian ? 'Semua' : 'All',
              count: libraryStatusCounts.all
            },
            {
              key: 'unread',
              label: isIndonesian ? 'Belum Dibaca' : 'Unread',
              count: libraryStatusCounts.unread
            },
            {
              key: 'in_progress',
              label: isIndonesian ? 'Sedang Dibaca' : 'In Progress',
              count: libraryStatusCounts.in_progress
            },
            {
              key: 'completed',
              label: isIndonesian ? 'Selesai' : 'Completed',
              count: libraryStatusCounts.completed
            }
          ];

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-5 min-h-0">
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2.5 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold font-serif text-[#166554] tracking-tight">
                    {t('navMyLibrary')}
                  </h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('myLibrarySubtitle')}
                  </p>
                </div>
                <span className="text-xs font-mono tabular-nums font-semibold text-[#2E5244] whitespace-nowrap shrink-0">
                  {filteredLib.length} / {displayedLib.length} {isIndonesian ? 'buku tersimpan' : 'saved books'}
                </span>
              </div>

              {displayedLib.length > 0 && (
                <div
                  role="tablist"
                  aria-label={isIndonesian ? 'Filter status baca My Library' : 'My Library reading status filter'}
                  className="flex items-center gap-1.5 p-1 rounded-xl bg-white border border-[#2EAF90]/25 overflow-x-auto shelf-scrollbar shrink-0 w-full sm:w-fit"
                >
                  {statusTabs.map((tab) => {
                    const isActive = libraryReadStatusFilter === tab.key;
                    return (
                      <button
                        key={tab.key}
                        type="button"
                        role="tab"
                        aria-selected={isActive}
                        onClick={() => setLibraryReadStatusFilter(tab.key)}
                        className={`min-h-[38px] px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors whitespace-nowrap shrink-0 flex items-center gap-1.5 cursor-pointer ${
                          isActive
                            ? 'bg-[#166554] text-[#2EAF90] shadow-xs'
                            : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#0D3222]'
                        }`}
                      >
                        <span>{tab.label}</span>
                        <span
                          className={`font-mono tabular-nums text-[11px] ${
                            isActive ? 'text-white/90' : 'text-[#2E5244]/75'
                          }`}
                        >
                          {tab.count}
                        </span>
                      </button>
                    );
                  })}
                </div>
              )}

              {displayedLib.length === 0 ? (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-2xl bg-white border border-[#2EAF90]/20 text-center space-y-3 shadow-2xs">
                  <Bookmark className="w-10 h-10 text-[#2EAF90] mx-auto" />
                  <h3 className="text-base font-bold font-serif text-[#0D3222]">{t('myLibraryEmptyTitle')}</h3>
                  <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                    {t('myLibraryEmptyDesc')}
                  </p>
                </div>
              ) : filteredLib.length === 0 ? (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-2xl bg-white border border-[#2EAF90]/20 text-center space-y-3 shadow-2xs">
                  <BookmarkCheck className="w-10 h-10 text-[#2EAF90] mx-auto" />
                  <h3 className="text-base font-bold font-serif text-[#0D3222]">
                    {isIndonesian
                      ? `Belum Ada Buku Berstatus "${statusTabs.find(tb => tb.key === libraryReadStatusFilter)?.label}"`
                      : `No "${statusTabs.find(tb => tb.key === libraryReadStatusFilter)?.label}" Books Yet`}
                  </h3>
                  <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                    {isIndonesian
                      ? 'Ubah tab status baca di atas atau lanjutkan membaca koleksi Anda untuk memperbarui progres.'
                      : 'Switch the reading status tab above or keep reading your saved books to update progress.'}
                  </p>
                  <button
                    type="button"
                    onClick={() => setLibraryReadStatusFilter('all')}
                    className="py-2 px-4 rounded-xl bg-[#166554] text-white text-xs font-bold inline-flex items-center gap-1.5 hover:bg-[#0D3222] transition-colors cursor-pointer"
                  >
                    <RotateCcw className="w-3.5 h-3.5 text-[#2EAF90]" />
                    <span>{isIndonesian ? 'Tampilkan Semua Koleksi' : 'Show All Saved Books'}</span>
                  </button>
                </div>
              ) : (
                <div className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
                  {filteredLib.map((b) => (
                    <Book3DCard
                      key={b.id}
                      book={b}
                      coverUrl={coverUrls[b.id]}
                      isLib={libraryBookIds.includes(b.id)}
                      isFav={favouriteBookIds.includes(b.id)}
                      progress={readingProgressMap[b.id]}
                      onSelectBook={setSelectedBookForDetail}
                      onReadBook={handleReadBook}
                      onToggleLibrary={handleToggleLibrary}
                      onToggleFavourite={handleToggleFavourite}
                    />
                  ))}
                </div>
              )}
            </div>
          );
        })()}

        {/* View Favourites (Grid Kartu Editorial Datar) */}
        {activeMenu === 'favourites' && (() => {
          const favIdSet = new Set(favouriteBookIds);
          const displayedFav = [
            ...favouriteBooks.filter((b) => favIdSet.has(b.id)),
            ...books.filter((b) => favIdSet.has(b.id) && !favouriteBooks.some((fb) => fb.id === b.id))
          ];

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-5 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold font-serif text-[#0D3222] tracking-tight">{t('navFavourites')}</h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('myFavouritesSubtitle')}
                  </p>
                </div>
                <span className="text-xs font-mono tabular-nums font-semibold text-[#2E5244] shrink-0">
                  {displayedFav.length} {isIndonesian ? 'Buku Favorit' : 'Favourite Books'}
                </span>
              </div>

              {displayedFav.length === 0 ? (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-2xl bg-white border border-[#2EAF90]/20 text-center space-y-3">
                  <Heart className="w-10 h-10 text-[#166554] mx-auto" />
                  <h3 className="text-base font-bold font-serif text-[#0D3222]">{t('myFavouritesEmptyTitle')}</h3>
                  <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                    {t('myFavouritesEmptyDesc')}
                  </p>
                </div>
              ) : (
                <div className="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
                  {displayedFav.map((b) => (
                    <Book3DCard
                      key={b.id}
                      book={b}
                      coverUrl={coverUrls[b.id]}
                      isLib={libraryBookIds.includes(b.id)}
                      isFav={favouriteBookIds.includes(b.id)}
                      progress={readingProgressMap[b.id]}
                      onSelectBook={setSelectedBookForDetail}
                      onReadBook={handleReadBook}
                      onToggleLibrary={handleToggleLibrary}
                      onToggleFavourite={handleToggleFavourite}
                    />
                  ))}
                </div>
              )}
            </div>
          );
        })()}
        </div>

        {/* Footer Resmi Pemustaka Sesuai Desain: Diletakkan dipaling bawah setelah seluruh konten selesai */}
        <AppFooter role="member" activeMenu={activeMenu} />
      </main>

      {/* Bottom Tab Bar Mobile Pemustaka (Ergonomi Area Ibu Jari < 768px) */}
      <nav
        aria-label={isIndonesian ? 'Navigasi Utama Mobile' : 'Mobile Primary Navigation'}
        data-testid="member-mobile-bottom-nav"
        className="md:hidden fixed bottom-0 inset-x-0 z-30 pb-safe bg-white/98 border-t border-[#2EAF90]/20"
      >
        <div className="grid grid-cols-5 h-[56px]">
          {([
            { id: 'dashboard' as const, label: isIndonesian ? 'Beranda' : 'Home', icon: LayoutDashboard },
            { id: 'discover' as const, label: isIndonesian ? 'Jelajah' : 'Discover', icon: Compass },
            { id: 'categories' as const, label: isIndonesian ? 'Kategori' : 'Categories', icon: Tag },
            {
              id: 'library' as const,
              label: isIndonesian ? 'Koleksi' : 'Library',
              icon: Bookmark,
              count: libraryBookIds.length
            },
            { id: 'settings' as const, label: isIndonesian ? 'Pengaturan' : 'Settings', icon: Settings }
          ]).map((tab) => {
            const Icon = tab.icon;
            const active = activeMenu === tab.id;
            return (
              <button
                key={tab.id}
                type="button"
                data-no-3d="true"
                onClick={() => setActiveMenu(tab.id)}
                aria-current={active ? 'page' : undefined}
                className={`relative flex flex-col items-center justify-center gap-0.5 min-h-[44px] min-w-[44px] px-1 transition-colors cursor-pointer ${
                  active
                    ? 'text-[#166554]'
                    : 'text-[#2E5244]/75 hover:text-[#166554]'
                }`}
              >
                {active && (
                  <span
                    aria-hidden="true"
                    className="absolute top-0 inset-x-3 h-[2.5px] rounded-b-full bg-[#166554]"
                  />
                )}
                <div className="relative">
                  <Icon className={`w-5 h-5 ${active ? 'stroke-[2.25]' : 'stroke-[1.9]'}`} />
                  {typeof tab.count === 'number' && tab.count > 0 && (
                    <span className="absolute -top-1.5 -right-2.5 min-w-[16px] h-[15px] px-1 rounded-full bg-[#166554] text-white text-[9px] font-mono tabular-nums font-bold flex items-center justify-center leading-none">
                      {tab.count > 99 ? '99+' : tab.count}
                    </span>
                  )}
                </div>
                <span className={`text-[10px] leading-tight truncate max-w-full ${active ? 'font-bold' : 'font-medium'}`}>
                  {tab.label}
                </span>
              </button>
            );
          })}
        </div>
      </nav>

      {/* Tombol Navigasi Scroll Layar Mobile (Memudahkan Pemustaka/User Scroll ke Atas/Bawah di Layar Mobile) */}
      <MobileScreenScrollButtons
        useWindowScroll={true}
        scrollContainerRef={mainScrollRef}
        activeViewKey={`${activeMenu}-${discoverPage}-${categoriesPage}-${libraryPage}-${favouritesPage}-${libraryReadStatusFilter}-${selectedCategory}`}
        variant="member"
      />

      {/* Modal Detail Buku saat diklik */}
      {selectedBookForDetail && (
        <BookDetailModal
          book={selectedBookForDetail}
          userId={user?.id}
          isSavedInLibrary={libraryBookIds.includes(selectedBookForDetail.id)}
          isFavourite={favouriteBookIds.includes(selectedBookForDetail.id)}
          onClose={() => setSelectedBookForDetail(null)}
          onToggleLibrary={handleToggleLibrary}
          onToggleFavourite={handleToggleFavourite}
          onReadBook={handleReadBook}
          onSelectBook={setSelectedBookForDetail}
        />
      )}

      {/* Modal In-App PDF Reader */}
      {readingBook && (
        <PdfReaderModal
          book={readingBook}
          userId={user?.id}
          initialPage={readingStartPage}
          onClose={() => {
            setReadingBook(null);
            setReadingStartPage(undefined);
          }}
        />
      )}
    </div>
  );
}
