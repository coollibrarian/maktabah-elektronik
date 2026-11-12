import React, { useState, useEffect, useRef } from 'react';
import { 
  Compass, 
  Tag, 
  Bookmark, 
  Heart, 
  Settings, 
  LogOut, 
  Search, 
  BookOpen, 
  AlertCircle,
  Menu,
  X,
  RefreshCw,
  Loader2,
  Filter,
  Check,
  ChevronRight,
  Sun,
  Moon,
  Palette,
  RotateCcw,
  BookmarkCheck,
  LayoutDashboard
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { SettingsView } from '../common/SettingsView';
import { UserAvatar } from '../common/UserAvatar';
import { BookDetailModal } from './BookDetailModal';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { Book3DCard } from '../common/Book3DCard';
import { getSyncCachedCoverUrl, resolveBookCoverSignedUrl } from '../common/BookCoverImage';
import { Category3DShelfStack } from '../librarian/Category3DShelfStack';
import { CategoryOpenFolderModal } from '../librarian/CategoryOpenFolderModal';
import { Member3DBookShelf } from './Member3DBookShelf';
import { categoryColorService } from '../../services/categoryColorService';
import { MemberDashboardView } from './MemberDashboardView';
import { AppFooter } from '../common/AppFooter';
import { catalogService } from '../../services/catalogService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { Book, Category } from '../../types/database';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';
import { Sparkles } from 'lucide-react';
import { MobileScreenScrollButtons } from '../common/MobileScreenScrollButtons';
import { MaktabahLogo } from '../common/MaktabahLogo';

export function MemberShell() {
  const { user, profile, signOut, refreshProfile } = useAuth();
  const { theme, setTheme } = useTheme();
  const { t, language, isIndonesian } = useLanguage();

  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'discover' | 'categories' | 'library' | 'favourites' | 'settings'>('dashboard');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [desktopSidebarOpen, setDesktopSidebarOpen] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState<string>('all');
  const [discoverPage, setDiscoverPage] = useState(1);
  const [categoriesPage, setCategoriesPage] = useState(1);
  const [libraryPage, setLibraryPage] = useState(1);
  const [favouritesPage, setFavouritesPage] = useState(1);
  const [isTabletViewport, setIsTabletViewport] = useState(false);
  const [openedMemberFolder, setOpenedMemberFolder] = useState<(Category & { book_count?: number }) | null>(null);
  const mainScrollRef = useRef<HTMLElement | null>(null);

  useEffect(() => {
    const checkViewport = () => {
      setIsTabletViewport(window.innerWidth >= 640 && window.innerWidth < 1024);
    };
    checkViewport();
    window.addEventListener('resize', checkViewport);
    return () => window.removeEventListener('resize', checkViewport);
  }, []);

  useEffect(() => {
    setDiscoverPage(1);
  }, [searchQuery, selectedCategory]);

  const cycleTheme = () => {
    if (theme === 'light') setTheme('brown');
    else if (theme === 'brown') setTheme('dark');
    else setTheme('light');
  };


  const [books, setBooks] = useState<Book[]>([]);
  const [categories, setCategories] = useState<(Category & { book_count?: number })[]>([]);
  const [loadingCatalog, setLoadingCatalog] = useState(false);
  const [catalogError, setCatalogError] = useState<string | null>(null);

  // Koleksi personal user
  const [libraryBookIds, setLibraryBookIds] = useState<string[]>([]);
  const [favouriteBookIds, setFavouriteBookIds] = useState<string[]>([]);
  const [libraryBooks, setLibraryBooks] = useState<Book[]>([]);
  const [favouriteBooks, setFavouriteBooks] = useState<Book[]>([]);

  // Toast Notification
  const [collectionMsg, setCollectionMsg] = useState<string | null>(null);

  // Modal Detail Buku
  const [selectedBookForDetail, setSelectedBookForDetail] = useState<Book | null>(null);

  // Modal Pembaca In-App PDF & Memori Halaman Terakhir
  const [readingBook, setReadingBook] = useState<Book | null>(null);
  const [readingStartPage, setReadingStartPage] = useState<number | undefined>(undefined);
  const [readingProgressMap, setReadingProgressMap] = useState<Record<string, BookReadingProgress>>({});

  // Muat memori bacaan dan sinkronkan secara reaktif
  useEffect(() => {
    setReadingProgressMap(readingProgressService.getAllProgress(user?.id));

    const handleProgressUpdated = (e: any) => {
      if (e.detail?.bookId) {
        setReadingProgressMap(prev => ({
          ...prev,
          [e.detail.bookId]: e.detail
        }));
      }
    };

    window.addEventListener('maktabah:reading_progress_updated', handleProgressUpdated);
    return () => window.removeEventListener('maktabah:reading_progress_updated', handleProgressUpdated);
  }, [user?.id]);

  // Signed URL Cache untuk Covers
  const [coverUrls, setCoverUrls] = useState<Record<string, string>>({});

  // Function untuk memuat koleksi pribadi pemustaka (My Library & Favourites) secara independen
  const loadCollections = async (currentUserId: string) => {
    try {
      const [colRes, libBooksRes, favBooksRes] = await Promise.all([
        catalogService.getUserCollections(currentUserId),
        catalogService.getSavedLibraryBooks(currentUserId),
        catalogService.getFavouriteBooks(currentUserId)
      ]);

      setLibraryBookIds(colRes.libraryBookIds);
      setFavouriteBookIds(colRes.favouriteBookIds);

      if (libBooksRes.books) setLibraryBooks(libBooksRes.books);
      if (favBooksRes.books) setFavouriteBooks(favBooksRes.books);

      // Ambil signed URLs untuk covers buku di koleksi pribadi secara ter-batch (mencegah N+1 re-render)
      const allCollectionBooks = [...(libBooksRes.books || []), ...(favBooksRes.books || [])];
      if (allCollectionBooks.length > 0) {
        const entries = await Promise.all(
          allCollectionBooks
            .filter(b => Boolean(b.cover_path))
            .map(async (b) => {
              const cached = getSyncCachedCoverUrl(b.cover_path);
              const url = cached || (await resolveBookCoverSignedUrl(b.cover_path));
              return [b.id, url] as const;
            })
        );
        setCoverUrls(prev => {
          let changed = false;
          const next = { ...prev };
          for (const [id, url] of entries) {
            if (url && next[id] !== url) {
              next[id] = url;
              changed = true;
            }
          }
          return changed ? next : prev;
        });
      }
    } catch (err) {
      console.warn('Gagal memuat koleksi pribadi:', err);
    }
  };

  // Muat data buku dan kategori
  const loadData = async () => {
    setLoadingCatalog(true);
    setCatalogError(null);
    try {
      const [bookRes, catRes] = await Promise.all([
        catalogService.getBooks({
          categoryId: selectedCategory,
          searchQuery,
          status: 'published', // Pemustaka HANYA bisa membaca status published
          pageSize: 50
        }),
        catalogService.getCategoriesWithBookCounts('published')
      ]);

      if (bookRes.error) {
        setCatalogError(bookRes.error);
      } else {
        setBooks(bookRes.books);

        // Ambil signed URLs untuk covers secara ter-batch (mencegah N+1 re-render saat scroll)
        const booksWithCover = bookRes.books.filter(b => Boolean(b.cover_path));
        if (booksWithCover.length > 0) {
          Promise.all(
            booksWithCover.map(async (b) => {
              const cached = getSyncCachedCoverUrl(b.cover_path);
              const url = cached || (await resolveBookCoverSignedUrl(b.cover_path));
              return [b.id, url] as const;
            })
          ).then((entries) => {
            setCoverUrls(prev => {
              let changed = false;
              const next = { ...prev };
              for (const [id, url] of entries) {
                if (url && next[id] !== url) {
                  next[id] = url;
                  changed = true;
                }
              }
              return changed ? next : prev;
            });
          });
        }
      }

      if (catRes.categories) {
        setCategories(catRes.categories);
      }

      if (user?.id) {
        await loadCollections(user.id);
      }
    } catch (err) {
      setCatalogError(err instanceof Error ? err.message : 'Gagal memuat katalog');
    } finally {
      setLoadingCatalog(false);
    }
  };

  useEffect(() => {
    loadData();
  }, [selectedCategory, searchQuery, user?.id]);

  useEffect(() => {
    if (user?.id && (activeMenu === 'library' || activeMenu === 'favourites')) {
      loadCollections(user.id);
    }
  }, [activeMenu, user?.id]);

  const showToast = (msg: string) => {
    setCollectionMsg(msg);
    setTimeout(() => setCollectionMsg(null), 3000);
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
      showToast(isCurrentlyIn ? 'Buku dihapus dari My Library.' : 'Buku berhasil disimpan ke My Library!');
      await loadCollections(user.id);
    } else {
      // Kembalikan state jika ada kegagalan server
      setLibraryBookIds(prev => 
        isCurrentlyIn ? [...prev, bookId] : prev.filter(id => id !== bookId)
      );
      showToast(`Gagal: ${res.error || 'Terjadi kesalahan'}`);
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
      showToast(isCurrentlyFav ? 'Buku dihapus dari Favourites.' : 'Buku berhasil ditambahkan ke Favourites!');
      await loadCollections(user.id);
    } else {
      // Kembalikan state jika ada kegagalan server
      setFavouriteBookIds(prev => 
        isCurrentlyFav ? [...prev, bookId] : prev.filter(id => id !== bookId)
      );
      showToast(`Gagal: ${res.error || 'Terjadi kesalahan'}`);
    }
  };

  const handleReadBook = (book: Book, startPage?: number) => {
    // Buka modal pembaca PDF Flipbook HTML5 in-app dengan akses privat
    setSelectedBookForDetail(null);
    setReadingStartPage(startPage);
    setReadingBook(book);
  };



  return (
    <div className="h-[100dvh] max-h-[100dvh] overflow-hidden bg-[#FAF7F0] flex flex-col md:flex-row text-[#0D3222] font-sans">
      {/* Mobile Drawer Backdrop */}
      {mobileMenuOpen && (
        <div 
          className="fixed inset-0 bg-black/60 z-40 md:hidden backdrop-blur-2xs transition-opacity"
          onClick={() => setMobileMenuOpen(false)}
          aria-hidden="true"
        />
      )}

      {/* Mobile Header (Compact Single Bar) */}
      <header className="md:hidden flex items-center justify-between px-3 py-1.5 h-16 bg-white border-b border-[#2EAF90]/25 shrink-0 z-30">
        <MaktabahLogo
          size="sm"
          imageClassName="h-13 sm:h-14 w-auto"
          onClick={triggerMaktabahRefresh}
          title="Klik untuk memuat ulang halaman (Refresh)"
        />
        <div className="flex items-center space-x-1.5">
          <button
            onClick={cycleTheme}
            className="p-1.5 rounded-lg bg-[#FAF7F0] text-[#166554] border border-[#2EAF90]/35 flex items-center space-x-1 text-xs font-semibold cursor-pointer"
            title={`Mode saat ini: ${theme}. Klik untuk mengganti tema.`}
          >
            {theme === 'light' ? <Sun className="w-3.5 h-3.5 text-[#166554]" /> : theme === 'brown' ? <Palette className="w-3.5 h-3.5 text-[#166554]" /> : <Moon className="w-3.5 h-3.5 text-[#2EAF90]" />}
            <span className="capitalize text-[10px] hidden sm:inline">{theme}</span>
          </button>
          <button
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-1.5 rounded-lg text-[#0D3222] hover:bg-[#FAF7F0] cursor-pointer"
            aria-label="Buka Menu"
          >
            {mobileMenuOpen ? <X className="w-4 h-4" /> : <Menu className="w-4 h-4" />}
          </button>
        </div>
      </header>

      {/* Sidebar Desktop & Mobile Drawer (Fixed/Sticky Menetap Tidak Ikut Scroll) */}
      <aside className={`
        ${mobileMenuOpen 
          ? 'fixed inset-y-0 left-0 z-50 w-72 max-w-[85vw] shadow-2xl flex' 
          : desktopSidebarOpen 
          ? 'hidden md:flex md:w-64' 
          : 'hidden'
        }
        h-full md:h-screen md:sticky md:top-0 bg-white border-r border-[#2EAF90]/25 p-5 flex-col justify-between shrink-0 overflow-y-auto transition-all duration-300
      `}>
        <div className="space-y-6">
          {/* Logo 3D Transparan Resmi (Tanpa Bungkus Kotak, Lebih Besar) & Tombol Hamburger */}
          <div className="flex items-center justify-between px-1 pt-1 gap-2">
            <MaktabahLogo
              size="md"
              imageClassName="h-20 sm:h-24 w-auto"
              onClick={triggerMaktabahRefresh}
              title="Klik untuk memuat ulang halaman (Refresh)"
            />

            {/* Tombol Hamburger di Header Sidebar */}
            <button
              onClick={() => {
                if (window.innerWidth < 768) {
                  setMobileMenuOpen(false);
                } else {
                  setDesktopSidebarOpen(false);
                }
              }}
              className="p-1.5 rounded-xl text-[#166554] hover:bg-[#FAF7F0] transition-all cursor-pointer border border-[#2EAF90]/30 hover:border-[#166554] shrink-0"
              title={isIndonesian ? "Tutup Sidebar Menu" : "Collapse Sidebar Menu"}
              aria-label="Tutup Sidebar Menu"
            >
              <Menu className="w-4 h-4 text-[#166554]" />
            </button>
          </div>

          {/* Navigasi Utama Member */}
          <nav className="space-y-1">
            <button
              onClick={() => { setActiveMenu('dashboard'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'dashboard'
                  ? 'bg-[#166554] text-white shadow-sm'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <LayoutDashboard className="w-4 h-4" />
              <span>{t('navDashboard')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('discover'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'discover'
                  ? 'bg-[#166554] text-white shadow-sm'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <Compass className="w-4 h-4" />
              <span>{t('navDiscover')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('categories'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'categories'
                  ? 'bg-[#166554] text-white shadow-sm'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <Tag className="w-4 h-4" />
              <span>{t('navCategories')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('library'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'library'
                  ? 'bg-[#166554] text-white shadow-sm'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Bookmark className="w-4 h-4" />
                <span>{t('navMyLibrary')}</span>
              </div>
              {libraryBookIds.length > 0 && (
                <span className={`text-[10px] px-1.5 py-0.2 rounded-full font-bold ${
                  activeMenu === 'library' ? 'bg-[#2EAF90] text-[#166554]' : 'bg-[#166554]/10 text-[#166554]'
                }`}>
                  {libraryBookIds.length}
                </span>
              )}
            </button>

            <button
              onClick={() => { setActiveMenu('favourites'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'favourites'
                  ? 'bg-[#166554] text-white shadow-sm'
                  : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Heart className="w-4 h-4" />
                <span>{t('navFavourites')}</span>
              </div>
              {favouriteBookIds.length > 0 && (
                <span className={`text-[10px] px-1.5 py-0.2 rounded-full font-bold ${
                  activeMenu === 'favourites' ? 'bg-[#2EAF90] text-[#166554]' : 'bg-rose-100 text-rose-700'
                }`}>
                  {favouriteBookIds.length}
                </span>
              )}
            </button>

            <div className="pt-4 border-t border-gray-100">
              <button
                onClick={() => { setActiveMenu('settings'); setMobileMenuOpen(false); }}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                  activeMenu === 'settings'
                    ? 'bg-[#166554] text-white shadow-sm'
                    : 'text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554]'
                }`}
              >
                <Settings className="w-4 h-4" />
                <span>{t('navSettings')}</span>
              </button>

              <button
                onClick={() => signOut()}
                className="w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold text-red-600 hover:bg-red-50 transition-all mt-1"
              >
                <LogOut className="w-4 h-4" />
                <span>{t('navLogout')}</span>
              </button>
            </div>
          </nav>
        </div>

        {/* Profil Singkat & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-[#FAF7F0]/50 border border-[#2EAF90]/20 mt-6 space-y-2.5">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-white/70 border border-[#2EAF90]/30 shadow-2xs">
            <button
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'light'
                  ? 'bg-[#166554] text-[#2EAF90] shadow-xs font-bold'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeLight')}
            >
              <Sun className="w-3 h-3 text-amber-500" />
              <span>{t('themeLight')}</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'brown'
                  ? 'bg-[#2E5244] text-white shadow-xs font-bold'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeBrown')}
            >
              <Palette className="w-3 h-3 text-amber-700" />
              <span>{t('themeBrown')}</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'dark'
                  ? 'bg-[#0D3222] text-[#2EAF90] shadow-xs font-bold'
                  : 'text-[#2E5244] hover:text-[#166554]'
              }`}
              title={t('themeDark')}
            >
              <Moon className="w-3 h-3 text-indigo-400" />
              <span>{t('themeDark')}</span>
            </button>
          </div>

          {/* Gambar & Nama Profil Interaktif -> Mengarahkan ke Settings saat dipencet */}
          <button
            type="button"
            onClick={() => {
              setActiveMenu('settings');
              setMobileMenuOpen(false);
            }}
            className="w-full flex items-center space-x-3 p-2 rounded-xl bg-white/70 hover:bg-white border border-[#2EAF90]/30 hover:border-[#166554]/50 hover:shadow-xs transition-all cursor-pointer group text-left"
            title={isIndonesian ? "Klik untuk menuju Pengaturan Profil" : "Click to go to Profile Settings"}
          >
            <div className="relative shrink-0 group-hover:scale-105 transition-transform">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                name={profile?.display_name || user?.email}
                size="md"
                borderClassName="border-[#2EAF90]/40 group-hover:border-[#166554]"
                fallbackClassName="text-[#2EAF90]"
                className="bg-[#166554]"
              />
              <div className="absolute -bottom-1 -right-1 w-4 h-4 rounded-full bg-[#166554] text-[#2EAF90] border border-white flex items-center justify-center opacity-85 group-hover:opacity-100 transition-opacity shadow-2xs">
                <Settings className="w-2.5 h-2.5 text-[#2EAF90]" />
              </div>
            </div>
            <div className="overflow-hidden flex-1 min-w-0">
              <div className="flex items-center justify-between">
                <p className="text-xs font-bold text-[#0D3222] group-hover:text-[#166554] transition-colors truncate">
                  {profile?.display_name || t('memberRole')}
                </p>
                <ChevronRight className="w-3.5 h-3.5 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform shrink-0 ml-1" />
              </div>
              <p className="text-[10px] text-[#2E5244] truncate font-mono">{user?.email}</p>
            </div>
          </button>

          <button
            onClick={() => refreshProfile()}
            className="w-full py-1.5 px-2 rounded-lg bg-white hover:bg-[#FAF7F0] text-[10px] font-semibold text-[#166554] border border-[#2EAF90]/30 flex items-center justify-center space-x-1.5 transition-all shadow-2xs cursor-pointer"
            title="Klik untuk memuat ulang status role dari database"
          >
            <RefreshCw className="w-3 h-3 text-[#2EAF90]" />
            <span>{t('checkRoleUpdateBtn')}</span>
          </button>
        </div>
      </aside>

      {/* Konten Utama Area Pemustaka (Smooth Scrollable di Semua Ukuran Layar) */}
      <main
        ref={mainScrollRef}
        className="flex-1 h-full min-h-0 overflow-y-auto overflow-x-hidden overscroll-y-contain touch-pan-y p-2 sm:p-3.5 md:p-4 lg:p-6 pb-2 sm:pb-4 lg:pb-6"
      >
        <div className="min-h-full flex flex-col justify-between">
          <div className="w-full flex-1 flex flex-col min-h-0">
          {/* Tombol Hamburger Buka Sidebar di Desktop (Hanya muncul saat sidebar ditutup) */}
        {!desktopSidebarOpen && (
          <div className="hidden md:flex items-center mb-2 lg:mb-3 shrink-0">
            <button
              onClick={() => setDesktopSidebarOpen(true)}
              className="p-2 rounded-xl bg-white border border-[#2EAF90]/35 text-[#166554] hover:bg-[#FAF7F0] shadow-xs transition-all cursor-pointer hover:border-[#166554]/50 group"
              title={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
              aria-label={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
            >
              <Menu className="w-4 h-4 lg:w-5 lg:h-5 text-[#166554] group-hover:scale-110 transition-transform" />
            </button>
          </div>
        )}
        {/* Banner Toast Notifikasi Koleksi */}
        {collectionMsg && (
          <div className="fixed bottom-6 right-6 z-50 p-3.5 px-4 rounded-2xl bg-[#166554] text-[#2EAF90] border border-[#2EAF90]/40 shadow-xl text-xs font-bold flex items-center space-x-2 animate-bounce">
            <Check className="w-4 h-4 text-[#2EAF90]" />
            <span>{collectionMsg}</span>
          </div>
        )}
        {/* Header Pencarian (SEO) & Filter Kategori: Hanya tampil di menu Discover */}
        {activeMenu === 'discover' && (
          <div className="flex flex-row items-center justify-between gap-2 mb-2.5 lg:mb-6 shrink-0">
            <div className="relative flex-1 sm:max-w-md">
              <Search className="w-3.5 h-3.5 lg:w-4 lg:h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder={t('searchBookPlaceholder')}
                className="w-full pl-8 lg:pl-10 pr-7 lg:pr-9 py-1.5 lg:py-2.5 rounded-xl lg:rounded-2xl bg-white border border-[#2EAF90]/20 text-[11px] lg:text-xs text-[#0D3222] focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554] shadow-xs placeholder:text-gray-400"
              />
              {searchQuery && (
                <button
                  onClick={() => setSearchQuery('')}
                  className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 rounded-full text-gray-400 hover:text-gray-700 hover:bg-gray-100"
                  title={t('reset')}
                >
                  <X className="w-3 h-3 lg:w-3.5 lg:h-3.5" />
                </button>
              )}
            </div>

            <div className="flex items-center space-x-1.5 lg:space-x-2 text-xs text-[#2E5244] shrink-0">
              <span className="hidden sm:inline">{t('categoryFilterLabel')}</span>
              <select
                value={selectedCategory}
                onChange={(e) => setSelectedCategory(e.target.value)}
                className="py-1.5 lg:py-2 px-2.5 lg:px-3 rounded-xl bg-white border border-[#2EAF90]/20 text-[11px] lg:text-xs font-medium text-[#0D3222] focus:outline-none focus:border-[#166554] max-w-[130px] sm:max-w-none"
              >
                <option value="all">{t('allCategories')}</option>
                {categories.map((c) => (
                  <option key={c.id} value={c.id}>{c.name}</option>
                ))}
              </select>

              {(searchQuery || selectedCategory !== 'all') && (
                <button
                  onClick={() => {
                    setSearchQuery('');
                    setSelectedCategory('all');
                  }}
                  className="py-1.5 lg:py-2 px-2.5 lg:px-3 rounded-xl bg-[#166554]/10 text-[#166554] hover:bg-[#166554]/20 text-[11px] lg:text-xs font-semibold flex items-center space-x-1 transition-all shrink-0"
                  title={t('resetFilters')}
                >
                  <RotateCcw className="w-3 h-3 lg:w-3.5 lg:h-3.5 text-[#2EAF90]" />
                  <span className="hidden sm:inline">{t('resetFilters')}</span>
                </button>
              )}
            </div>
          </div>
        )}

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
          const mobilePageSize = 4;
          const totalMobilePages = Math.max(1, Math.ceil(books.length / mobilePageSize));
          const safeDiscoverPage = Math.min(discoverPage, totalMobilePages);
          const mobileBooks = books.slice((safeDiscoverPage - 1) * mobilePageSize, safeDiscoverPage * mobilePageSize);

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-2.5 sm:gap-4 lg:gap-6 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div className="min-w-0">
                  <h2 className="text-base sm:text-lg lg:text-2xl font-bold text-[#166554] tracking-tight truncate">{t('discoverTitle')}</h2>
                  <p className="hidden sm:block text-[11px] lg:text-xs text-[#2E5244] mt-0.5 truncate">
                    {t('discoverSubtitle')}
                  </p>
                </div>
                <span className="text-[10px] sm:text-xs font-semibold text-[#166554] bg-[#166554]/10 px-2.5 py-1 rounded-full border border-[#166554]/20 shrink-0">
                  {books.length} {t('readyBooksBadge')}
                </span>
              </div>

              {/* Banner Indikator Kategori Terpilih */}
              {selectedCategory !== 'all' && (
                <div className="p-2 lg:p-3.5 px-3 lg:px-4 mb-2 lg:mb-0 rounded-xl lg:rounded-2xl bg-[#166554]/10 border border-[#166554]/20 flex items-center justify-between gap-2 text-[11px] lg:text-xs text-[#166554] shadow-2xs shrink-0">
                  <div className="flex items-center space-x-1.5 min-w-0">
                    <Tag className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
                    <span className="truncate">
                      {t('displayingCategory')} <strong>{categories.find(c => c.id === selectedCategory)?.name || selectedCategory}</strong> ({books.length})
                    </span>
                  </div>
                  <button
                    onClick={() => setSelectedCategory('all')}
                    className="py-1 px-2.5 rounded-lg bg-white border border-[#166554]/30 hover:bg-[#166554] hover:text-white transition-all font-semibold text-[10px] flex items-center space-x-1 shrink-0 shadow-2xs"
                  >
                    <RotateCcw className="w-3 h-3 text-[#2EAF90]" />
                    <span>{t('showAllCategories')}</span>
                  </button>
                </div>
              )}

              {catalogError && (
                <div className="p-3 lg:p-4 rounded-2xl bg-amber-50 border border-amber-200 text-amber-900 text-xs flex items-center space-x-2 shrink-0">
                  <AlertCircle className="w-4 h-4 text-amber-700 shrink-0" />
                  <span>{catalogError}</span>
                </div>
              )}

              {/* Empty State Riil & Filtered Empty State */}
              {!loadingCatalog && books.length === 0 && (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-3xl bg-white border border-[#2EAF90]/20 text-center space-y-2.5 shadow-sm">
                  <div className="w-12 h-12 rounded-2xl bg-[#FAF7F0] flex items-center justify-center mx-auto text-[#166554]">
                    <BookOpen className="w-6 h-6 text-[#2EAF90]" />
                  </div>
                  {searchQuery || selectedCategory !== 'all' ? (
                    <>
                      <h3 className="text-sm lg:text-base font-bold text-[#0D3222]">Tidak Ada Buku yang Cocok</h3>
                      <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                        Tidak ditemukan koleksi naskah dengan kata kunci <code className="font-mono font-semibold bg-gray-100 px-1 py-0.5 rounded">{searchQuery || 'kategori terpilih'}</code>.
                      </p>
                      <button
                        onClick={() => {
                          setSearchQuery('');
                          setSelectedCategory('all');
                        }}
                        className="py-1.5 px-3.5 rounded-xl bg-[#166554] text-white text-xs font-bold inline-flex items-center space-x-1.5 hover:bg-[#0D3222] transition-all"
                      >
                        <RotateCcw className="w-3.5 h-3.5 text-[#2EAF90]" />
                        <span>Bersihkan Filter</span>
                      </button>
                    </>
                  ) : (
                    <>
                      <h3 className="text-sm lg:text-base font-bold text-[#0D3222]">Belum Ada Buku Diterbitkan</h3>
                      <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                        Buku yang berstatus <code className="font-mono font-semibold bg-gray-100 px-1 py-0.5 rounded">published</code> akan tampil di sini.
                      </p>
                    </>
                  )}
                </div>
              )}

              {/* Grid Kartu Buku 3D: Mobile/Tablet Paginated (4 Buku 2x2 Tanpa Ruang Kosong), Desktop 4 Kolom */}
              {books.length > 0 && (
                <>
                  {/* Mobile & Tablet (< 1024px) 2x2 Full-Height Grid (4 Buku per Tampilan) */}
                  <div
                    key={`discover-page-${safeDiscoverPage}`}
                    className={`lg:hidden flex-1 min-h-0 overflow-hidden grid grid-cols-2 ${
                      mobileBooks.length <= 2 ? 'grid-rows-1' : 'grid-rows-2'
                    } gap-2.5 sm:gap-3.5 animate-slide-smooth`}
                  >
                    {mobileBooks.map((b) => (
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
                  {totalMobilePages > 1 && (
                    <div className="lg:hidden relative z-20 flex items-center justify-between px-3 py-1.5 bg-white rounded-xl border border-[#2EAF90]/30 shadow-2xs shrink-0 mt-2">
                      <button
                        type="button"
                        onClick={() => setDiscoverPage(p => Math.max(1, p - 1))}
                        disabled={safeDiscoverPage <= 1}
                        className="px-3 py-1 rounded-lg bg-[#FAF7F0] text-[#166554] font-bold text-xs disabled:opacity-40 cursor-pointer"
                      >
                        ← {isIndonesian ? 'Sebelumnya' : 'Prev'}
                      </button>
                      <span className="text-[11px] font-mono font-bold text-[#2E5244]">
                        {isIndonesian ? 'Hal' : 'Page'} {safeDiscoverPage} / {totalMobilePages}
                      </span>
                      <button
                        type="button"
                        onClick={() => setDiscoverPage(p => Math.min(totalMobilePages, p + 1))}
                        disabled={safeDiscoverPage >= totalMobilePages}
                        className="px-3 py-1 rounded-lg bg-[#166554] text-[#2EAF90] font-bold text-xs disabled:opacity-40 cursor-pointer"
                      >
                        {isIndonesian ? 'Selanjutnya' : 'Next'} →
                      </button>
                    </div>
                  )}

                  {/* Desktop (>= 1024px) 4-Column Grid */}
                  <div className="hidden lg:grid lg:grid-cols-4 gap-4">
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
                </>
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
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-6 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight">{t('categoriesTitle')}</h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('categoriesSubtitle')}
                  </p>
                </div>
                <span className="text-[10px] sm:text-xs font-semibold text-[#166554] bg-[#166554]/10 px-2.5 py-1 rounded-full border border-[#166554]/20 shrink-0">
                  {categories.length} {t('fieldsOfStudyBadge')}
                </span>
              </div>

              {/* Rak Arsip Dokumen & Folder Keilmuan 3D Bertingkat (Maks 6 Folder per Tingkat Rak) */}
              <div className="flex-1 flex flex-col justify-between rounded-2xl sm:rounded-3xl bg-[#19120D] border border-[#2EAF90]/30 p-3.5 sm:p-6 lg:p-7 shadow-xl space-y-3.5 sm:space-y-5">
                <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-3 pb-4 border-b border-white/10">
                  <div className="flex items-start sm:items-center space-x-3.5">
                    <div className="w-10 h-10 sm:w-12 sm:h-12 rounded-2xl bg-[#166554] border border-[#2EAF90]/50 flex items-center justify-center text-[#2EAF90] shrink-0 shadow-md">
                      <span className="font-mono font-extrabold text-sm sm:text-base tracking-tighter">
                        |||\
                      </span>
                    </div>
                    <div className="space-y-1">
                      <div className="flex items-center flex-wrap gap-2">
                        <h3 className="font-serif font-bold text-base sm:text-xl text-white tracking-tight">
                          {isIndonesian
                            ? 'Rak Arsip Dokumen & Folder Keilmuan 3D'
                            : '3D Document Archive & Knowledge Folder Shelf'}
                        </h3>
                        <span className="px-2.5 py-0.5 rounded-md bg-[#2E2213] border border-[#2EAF90]/60 text-[#2EAF90] font-mono font-bold text-[9px] sm:text-[10px] tracking-widest uppercase">
                          {isIndonesian ? 'INTERAKTIF' : 'INTERACTIVE'}
                        </span>
                      </div>
                      <p className="text-[11px] sm:text-xs text-stone-300/85 leading-relaxed">
                        {isIndonesian
                          ? 'Klik salah satu jilid folder di rak bawah untuk menarik dokumen keluar dari rak dan membukanya satu layar penuh.'
                          : 'Click any folder volume on the shelf below to pull the document out of the shelf and open it in full-page view.'}
                      </p>
                    </div>
                  </div>

                  <div className="flex items-center space-x-2 text-[#2EAF90] font-mono text-[11px] sm:text-xs shrink-0 self-end lg:self-center">
                    <Sparkles className="w-3.5 h-3.5 text-[#2EAF90]" />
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

        {/* View My Library (Menggunakan Rak Perpustakaan 3D Serupa dengan Categories) */}
        {activeMenu === 'library' && (() => {
          const displayedLib = libraryBooks.length > 0 
            ? libraryBooks 
            : books.filter(b => libraryBookIds.includes(b.id));

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-6 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight">{t('navMyLibrary')}</h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('myLibrarySubtitle')}
                  </p>
                </div>
                <span className="text-[10px] sm:text-xs font-semibold text-[#166554] bg-[#166554]/10 px-2.5 py-1 rounded-full border border-[#166554]/20 shrink-0">
                  {displayedLib.length} {isIndonesian ? 'Buku Tersimpan' : 'Saved Books'}
                </span>
              </div>

              {displayedLib.length === 0 ? (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-3xl bg-white border border-[#2EAF90]/20 text-center space-y-3 shadow-sm">
                  <Bookmark className="w-10 h-10 text-[#2EAF90] mx-auto" />
                  <h3 className="text-base font-bold text-[#0D3222]">{t('myLibraryEmptyTitle')}</h3>
                  <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                    {t('myLibraryEmptyDesc')}
                  </p>
                </div>
              ) : (
                <Member3DBookShelf
                  mode="library"
                  books={displayedLib}
                  libraryBookIds={libraryBookIds}
                  favouriteBookIds={favouriteBookIds}
                  readingProgressMap={readingProgressMap}
                  onSelectBook={setSelectedBookForDetail}
                  onReadBook={handleReadBook}
                  onToggleLibrary={handleToggleLibrary}
                  onToggleFavourite={handleToggleFavourite}
                />
              )}
            </div>
          );
        })()}

        {/* View Favourites (Menggunakan Rak Perpustakaan 3D Serupa dengan Categories) */}
        {activeMenu === 'favourites' && (() => {
          const displayedFav = favouriteBooks.length > 0 
            ? favouriteBooks 
            : books.filter(b => favouriteBookIds.includes(b.id));

          return (
            <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-6 min-h-0">
              <div className="flex items-center justify-between gap-2 mb-0.5 lg:mb-0 shrink-0">
                <div>
                  <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight">{t('navFavourites')}</h2>
                  <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5">
                    {t('myFavouritesSubtitle')}
                  </p>
                </div>
                <span className="text-[10px] sm:text-xs font-semibold text-[#166554] bg-[#166554]/10 px-2.5 py-1 rounded-full border border-[#166554]/20 shrink-0">
                  {displayedFav.length} {isIndonesian ? 'Buku Favorit' : 'Favourite Books'}
                </span>
              </div>

              {displayedFav.length === 0 ? (
                <div className="flex-1 flex flex-col items-center justify-center p-6 lg:p-12 rounded-3xl bg-white border border-[#2EAF90]/20 text-center space-y-3 shadow-sm">
                  <Heart className="w-10 h-10 text-[#2EAF90] mx-auto" />
                  <h3 className="text-base font-bold text-[#0D3222]">{t('myFavouritesEmptyTitle')}</h3>
                  <p className="text-xs text-[#2E5244] max-w-md mx-auto leading-relaxed">
                    {t('myFavouritesEmptyDesc')}
                  </p>
                </div>
              ) : (
                <Member3DBookShelf
                  mode="favourites"
                  books={displayedFav}
                  libraryBookIds={libraryBookIds}
                  favouriteBookIds={favouriteBookIds}
                  readingProgressMap={readingProgressMap}
                  onSelectBook={setSelectedBookForDetail}
                  onReadBook={handleReadBook}
                  onToggleLibrary={handleToggleLibrary}
                  onToggleFavourite={handleToggleFavourite}
                />
              )}
            </div>
          );
        })()}
          </div>

          {/* Footer Resmi Pemustaka Sesuai Desain: Diletakkan dipaling bawah setelah seluruh konten selesai */}
          <AppFooter role="member" activeMenu={activeMenu} />
        </div>
      </main>

      {/* Tombol Navigasi Scroll Layar Mobile (Memudahkan Pemustaka/User Scroll ke Atas/Bawah di Layar Mobile) */}
      <MobileScreenScrollButtons
        scrollContainerRef={mainScrollRef}
        activeViewKey={`${activeMenu}-${discoverPage}-${categoriesPage}-${libraryPage}-${favouritesPage}`}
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
