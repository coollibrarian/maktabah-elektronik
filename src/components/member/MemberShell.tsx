import React, { useState, useEffect } from 'react';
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
  BookmarkCheck
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { SettingsView } from '../common/SettingsView';
import { UserAvatar } from '../common/UserAvatar';
import { BookDetailModal } from './BookDetailModal';
import { PdfReaderModal } from '../reader/PdfReaderModal';
import { catalogService } from '../../services/catalogService';
import { readingProgressService, BookReadingProgress } from '../../services/readingProgressService';
import { Book, Category } from '../../types/database';

export function MemberShell() {
  const { user, profile, signOut, refreshProfile } = useAuth();
  const { theme, setTheme } = useTheme();

  const [activeMenu, setActiveMenu] = useState<'discover' | 'categories' | 'library' | 'favourites' | 'settings'>('discover');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState<string>('all');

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

      // Ambil signed URLs untuk covers buku di koleksi pribadi
      const allCollectionBooks = [...(libBooksRes.books || []), ...(favBooksRes.books || [])];
      if (allCollectionBooks.length > 0) {
        setCoverUrls(prev => {
          const updated = { ...prev };
          for (const b of allCollectionBooks) {
            if (b.cover_path && !updated[b.id]) {
              catalogService.getSignedMediaUrl('book-covers', b.cover_path).then(url => {
                if (url) {
                  setCoverUrls(p => ({ ...p, [b.id]: url }));
                }
              });
            }
          }
          return updated;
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

        // Ambil signed URLs untuk covers
        for (const b of bookRes.books) {
          if (b.cover_path) {
            catalogService.getSignedMediaUrl('book-covers', b.cover_path).then(url => {
              if (url) setCoverUrls(p => ({ ...p, [b.id]: url }));
            });
          }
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
    <div className="min-h-screen bg-[#F5F0E6] flex flex-col md:flex-row text-[#211E19] font-sans">
      {/* Mobile Header */}
      <header className="md:hidden flex items-center justify-between p-4 bg-white border-b border-[#D9B76A]/20">
        <div className="flex items-center space-x-2">
          <div className="w-8 h-8 rounded-xl bg-[#174B35] flex items-center justify-center text-[#D9B76A]">
            <BookOpen className="w-4 h-4" />
          </div>
          <span className="font-arabic text-lg font-bold text-[#174B35]" dir="rtl">
            مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
          </span>
        </div>
        <div className="flex items-center space-x-2">
          <button
            onClick={cycleTheme}
            className="p-2 rounded-xl bg-[#F5F0E6] text-[#174B35] border border-[#D9B76A]/30 flex items-center space-x-1 text-xs font-semibold"
            title={`Mode saat ini: ${theme}. Klik untuk mengganti tema.`}
          >
            {theme === 'light' ? <Sun className="w-4 h-4 text-amber-600" /> : theme === 'brown' ? <Palette className="w-4 h-4 text-amber-800" /> : <Moon className="w-4 h-4 text-indigo-400" />}
            <span className="capitalize text-[11px] hidden sm:inline">{theme}</span>
          </button>
          <button
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-2 rounded-xl text-[#174B35] hover:bg-[#F5F0E6]"
            aria-label="Buka Menu"
          >
            {mobileMenuOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
          </button>
        </div>
      </header>

      {/* Sidebar Desktop Mengikuti Komposisi BookBase */}
      <aside className={`
        ${mobileMenuOpen ? 'block' : 'hidden'} 
        md:flex md:w-64 bg-white border-r border-[#D9B76A]/20 p-5 flex-col justify-between shrink-0
      `}>
        <div className="space-y-6">
          {/* Logo Arab Saja */}
          <div className="hidden md:flex items-center space-x-3 px-2 pt-2">
            <div className="w-9 h-9 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-sm border border-[#D9B76A]/30">
              <BookOpen className="w-5 h-5 text-[#D9B76A]" />
            </div>
            <div>
              <span className="font-arabic text-xl font-bold text-[#174B35]" dir="rtl">
                مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
              </span>
              <p className="text-[10px] text-[#594A3B] uppercase font-semibold tracking-wider">Pemustaka</p>
            </div>
          </div>

          {/* Navigasi Utama Member (Hanya menu yang disetujui PRD) */}
          <nav className="space-y-1">
            <button
              onClick={() => { setActiveMenu('discover'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'discover'
                  ? 'bg-[#174B35] text-white shadow-sm'
                  : 'text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35]'
              }`}
            >
              <Compass className="w-4 h-4" />
              <span>Discover</span>
            </button>

            <button
              onClick={() => { setActiveMenu('categories'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'categories'
                  ? 'bg-[#174B35] text-white shadow-sm'
                  : 'text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35]'
              }`}
            >
              <Tag className="w-4 h-4" />
              <span>Categories</span>
            </button>

            <button
              onClick={() => { setActiveMenu('library'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'library'
                  ? 'bg-[#174B35] text-white shadow-sm'
                  : 'text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Bookmark className="w-4 h-4" />
                <span>My Library</span>
              </div>
              {libraryBookIds.length > 0 && (
                <span className={`text-[10px] px-1.5 py-0.2 rounded-full font-bold ${
                  activeMenu === 'library' ? 'bg-[#D9B76A] text-[#174B35]' : 'bg-[#174B35]/10 text-[#174B35]'
                }`}>
                  {libraryBookIds.length}
                </span>
              )}
            </button>

            <button
              onClick={() => { setActiveMenu('favourites'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center justify-between px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'favourites'
                  ? 'bg-[#174B35] text-white shadow-sm'
                  : 'text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35]'
              }`}
            >
              <div className="flex items-center space-x-3">
                <Heart className="w-4 h-4" />
                <span>Favourites</span>
              </div>
              {favouriteBookIds.length > 0 && (
                <span className={`text-[10px] px-1.5 py-0.2 rounded-full font-bold ${
                  activeMenu === 'favourites' ? 'bg-[#D9B76A] text-[#174B35]' : 'bg-rose-100 text-rose-700'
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
                    ? 'bg-[#174B35] text-white shadow-sm'
                    : 'text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35]'
                }`}
              >
                <Settings className="w-4 h-4" />
                <span>Settings</span>
              </button>

              <button
                onClick={() => signOut()}
                className="w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold text-red-600 hover:bg-red-50 transition-all mt-1"
              >
                <LogOut className="w-4 h-4" />
                <span>Logout</span>
              </button>
            </div>
          </nav>
        </div>

        {/* Profil Singkat & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-[#F5F0E6]/50 border border-[#D9B76A]/20 mt-6 space-y-2.5">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-white/70 border border-[#D9B76A]/30 shadow-2xs">
            <button
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'light'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs font-bold'
                  : 'text-[#594A3B] hover:text-[#174B35]'
              }`}
              title="Mode Terang"
            >
              <Sun className="w-3 h-3 text-amber-500" />
              <span>Terang</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'brown'
                  ? 'bg-[#594A3B] text-white shadow-xs font-bold'
                  : 'text-[#594A3B] hover:text-[#174B35]'
              }`}
              title="Mode Coklat / Classic Paper"
            >
              <Palette className="w-3 h-3 text-amber-700" />
              <span>Coklat</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'dark'
                  ? 'bg-[#211E19] text-[#D9B76A] shadow-xs font-bold'
                  : 'text-[#594A3B] hover:text-[#174B35]'
              }`}
              title="Mode Gelap"
            >
              <Moon className="w-3 h-3 text-indigo-400" />
              <span>Gelap</span>
            </button>
          </div>

          <div className="flex items-center space-x-3">
            <UserAvatar
              avatarPath={profile?.avatar_path}
              name={profile?.display_name || user?.email}
              size="md"
              borderClassName="border-[#D9B76A]/40"
              fallbackClassName="text-[#D9B76A]"
              className="bg-[#174B35]"
            />
            <div className="overflow-hidden">
              <p className="text-xs font-bold text-[#211E19] truncate">
                {profile?.display_name || 'Pemustaka'}
              </p>
              <p className="text-[10px] text-[#594A3B] truncate font-mono">{user?.email}</p>
            </div>
          </div>
          <button
            onClick={() => refreshProfile()}
            className="w-full py-1.5 px-2 rounded-lg bg-white hover:bg-[#F5F0E6] text-[10px] font-semibold text-[#174B35] border border-[#D9B76A]/30 flex items-center justify-center space-x-1.5 transition-all shadow-2xs"
            title="Klik untuk memuat ulang status role dari database"
          >
            <RefreshCw className="w-3 h-3 text-[#D9B76A]" />
            <span>Periksa Pembaruan Role</span>
          </button>
        </div>
      </aside>

      {/* Konten Utama Area Pemustaka */}
      <main className="flex-1 p-4 md:p-8 overflow-y-auto relative">
        {/* Banner Toast Notifikasi Koleksi */}
        {collectionMsg && (
          <div className="fixed bottom-6 right-6 z-50 p-3.5 px-4 rounded-2xl bg-[#174B35] text-[#D9B76A] border border-[#D9B76A]/40 shadow-xl text-xs font-bold flex items-center space-x-2 animate-bounce">
            <Check className="w-4 h-4 text-[#D9B76A]" />
            <span>{collectionMsg}</span>
          </div>
        )}
        {/* Header Pencarian Sesuai Komposisi BookBase */}
        {activeMenu !== 'settings' && (
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 mb-6">
            <div className="relative w-full sm:max-w-md">
              <Search className="w-4 h-4 text-gray-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                placeholder="Cari judul naskah, pengarang, ISBN..."
                className="w-full pl-10 pr-9 py-2.5 rounded-2xl bg-white border border-[#D9B76A]/20 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35] focus:ring-1 focus:ring-[#174B35] shadow-sm placeholder:text-gray-400"
              />
              {searchQuery && (
                <button
                  onClick={() => setSearchQuery('')}
                  className="absolute right-3 top-1/2 -translate-y-1/2 p-1 rounded-full text-gray-400 hover:text-gray-700 hover:bg-gray-100"
                  title="Bersihkan Kata Kunci Pencarian"
                >
                  <X className="w-3.5 h-3.5" />
                </button>
              )}
            </div>

            <div className="flex items-center space-x-2 text-xs text-[#594A3B] w-full sm:w-auto justify-end">
              <span>Filter Kategori:</span>
              <select
                value={selectedCategory}
                onChange={(e) => setSelectedCategory(e.target.value)}
                className="py-2 px-3 rounded-xl bg-white border border-[#D9B76A]/20 text-xs font-medium text-[#211E19] focus:outline-none focus:border-[#174B35]"
              >
                <option value="all">Semua Kategori</option>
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
                  className="py-2 px-3 rounded-xl bg-[#174B35]/10 text-[#174B35] hover:bg-[#174B35]/20 text-xs font-semibold flex items-center space-x-1.5 transition-all shrink-0"
                  title="Reset Semua Filter"
                >
                  <RotateCcw className="w-3.5 h-3.5 text-[#D9B76A]" />
                  <span className="hidden sm:inline">Reset Filter</span>
                </button>
              )}
            </div>
          </div>
        )}

        {/* View Settings */}
        {activeMenu === 'settings' && <SettingsView />}

        {/* View Discover */}
        {activeMenu === 'discover' && (
          <div className="space-y-6">
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
              <div>
                <h2 className="text-xl sm:text-2xl font-bold text-[#174B35] tracking-tight">Katalog Pustaka Terkurasi</h2>
                <p className="text-xs text-[#594A3B] mt-0.5">
                  Koleksi buku aktif yang siap dibaca secara privat oleh pemustaka terdaftar.
                </p>
              </div>
              <span className="text-xs font-semibold text-[#174B35] bg-[#174B35]/10 px-3 py-1 rounded-full border border-[#174B35]/20 self-start sm:self-auto shrink-0">
                {books.length} Buku Siap Baca
              </span>
            </div>

            {/* Banner Indikator Kategori Terpilih */}
            {selectedCategory !== 'all' && (
              <div className="p-3.5 px-4 rounded-2xl bg-[#174B35]/10 border border-[#174B35]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-xs text-[#174B35] shadow-2xs">
                <div className="flex items-center space-x-2">
                  <Tag className="w-4 h-4 text-[#D9B76A] shrink-0" />
                  <span>
                    Menampilkan kategori: <strong>{categories.find(c => c.id === selectedCategory)?.name || 'Kategori Terpilih'}</strong> ({books.length} buku siap baca)
                  </span>
                </div>
                <button
                  onClick={() => setSelectedCategory('all')}
                  className="py-1 px-3 rounded-xl bg-white border border-[#174B35]/30 hover:bg-[#174B35] hover:text-white transition-all font-semibold text-[11px] flex items-center space-x-1.5 self-start sm:self-auto shadow-2xs"
                >
                  <RotateCcw className="w-3 h-3 text-[#D9B76A]" />
                  <span>Tampilkan Semua Kategori</span>
                </button>
              </div>
            )}

            {catalogError && (
              <div className="p-4 rounded-2xl bg-amber-50 border border-amber-200 text-amber-900 text-xs flex items-center space-x-2">
                <AlertCircle className="w-4 h-4 text-amber-700 shrink-0" />
                <span>{catalogError}</span>
              </div>
            )}

            {/* Empty State Riil & Filtered Empty State */}
            {!loadingCatalog && books.length === 0 && (
              <div className="p-12 rounded-3xl bg-white border border-[#D9B76A]/20 text-center space-y-3 shadow-sm">
                <div className="w-14 h-14 rounded-2xl bg-[#F5F0E6] flex items-center justify-center mx-auto text-[#174B35]">
                  <BookOpen className="w-7 h-7 text-[#D9B76A]" />
                </div>
                {searchQuery || selectedCategory !== 'all' ? (
                  <>
                    <h3 className="text-base font-bold text-[#211E19]">Tidak Ada Buku yang Cocok</h3>
                    <p className="text-xs text-[#594A3B] max-w-md mx-auto leading-relaxed">
                      Tidak ditemukan koleksi naskah dengan kata kunci <code className="font-mono font-semibold bg-gray-100 px-1 py-0.5 rounded">{searchQuery || 'kategori terpilih'}</code>. Coba bersihkan filter pencarian.
                    </p>
                    <button
                      onClick={() => {
                        setSearchQuery('');
                        setSelectedCategory('all');
                      }}
                      className="py-2 px-4 rounded-xl bg-[#174B35] text-white text-xs font-bold inline-flex items-center space-x-1.5 hover:bg-[#123d2b] transition-all mt-2"
                    >
                      <RotateCcw className="w-3.5 h-3.5 text-[#D9B76A]" />
                      <span>Bersihkan Filter</span>
                    </button>
                  </>
                ) : (
                  <>
                    <h3 className="text-base font-bold text-[#211E19]">Belum Ada Buku Diterbitkan</h3>
                    <p className="text-xs text-[#594A3B] max-w-md mx-auto leading-relaxed">
                      Pustakawan sedang mengunggah dan memverifikasi koleksi e-book serta metadata DDC. Buku yang berstatus <code className="font-mono font-semibold bg-gray-100 px-1 py-0.5 rounded">published</code> akan langsung tampil di sini.
                    </p>
                  </>
                )}
              </div>
            )}

            {/* Grid Kartu Buku Mengikuti Referensi BookBase - Terpasang Pas di Layar Mobile & Tablet */}
            {books.length > 0 && (
              <div className="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-3 sm:gap-4">
                {books.map((b) => {
                  const isLib = libraryBookIds.includes(b.id);
                  const isFav = favouriteBookIds.includes(b.id);
                  const progress = readingProgressMap[b.id];
                  return (
                    <div 
                      key={b.id} 
                      onClick={() => setSelectedBookForDetail(b)}
                      className="p-2.5 sm:p-3 rounded-2xl bg-white border border-[#D9B76A]/20 hover:shadow-lg hover:border-[#174B35]/40 active:scale-[0.98] transition-all flex flex-col justify-between cursor-pointer group min-w-0 w-full"
                    >
                      <div className="aspect-[3/4] rounded-xl bg-[#F5F0E6] mb-2.5 sm:mb-3 flex items-center justify-center text-[#174B35] overflow-hidden relative shadow-2xs group/card">
                        {coverUrls[b.id] ? (
                          <img 
                            src={coverUrls[b.id]} 
                            alt={b.title} 
                            className="w-full h-full object-cover group-hover/card:scale-105 transition-transform duration-300" 
                          />
                        ) : (
                          <BookOpen className="w-8 h-8 text-[#D9B76A]" />
                        )}

                        {/* Quick Action Overlay Buttons On Card */}
                        <div className="absolute top-2 right-2 flex flex-col space-y-1.5 z-10">
                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              handleToggleLibrary(b.id);
                            }}
                            className={`p-1.5 rounded-full shadow-md transition-all ${
                              isLib
                                ? 'bg-[#174B35] text-[#D9B76A] ring-2 ring-[#D9B76A]'
                                : 'bg-white/90 text-gray-400 hover:bg-[#174B35] hover:text-[#D9B76A]'
                            }`}
                            title={isLib ? 'Tersimpan di Library (Klik untuk Hapus)' : 'Simpan ke My Library'}
                          >
                            {isLib ? <Check className="w-3.5 h-3.5 text-[#D9B76A]" /> : <Bookmark className="w-3.5 h-3.5" />}
                          </button>

                          <button
                            onClick={(e) => {
                              e.stopPropagation();
                              handleToggleFavourite(b.id);
                            }}
                            className={`p-1.5 rounded-full shadow-md transition-all ${
                              isFav
                                ? 'bg-rose-600 text-white ring-2 ring-rose-300'
                                : 'bg-white/90 text-gray-400 hover:bg-rose-600 hover:text-white'
                            }`}
                            title={isFav ? 'Buku Favorit (Klik untuk Hapus)' : 'Tambah ke Favourites'}
                          >
                            <Heart className={`w-3.5 h-3.5 ${isFav ? 'fill-white text-white' : ''}`} />
                          </button>
                        </div>

                        {/* Indikator Memori Terakhir Dibaca */}
                        {progress && progress.page > 1 && (
                          <div className="absolute bottom-0 inset-x-0 bg-gradient-to-t from-black/85 via-black/50 to-transparent p-1.5 pt-4 text-[9px] text-[#D9B76A] font-bold flex items-center justify-between z-10 pointer-events-none">
                            <span className="flex items-center gap-1 font-mono">
                              <BookmarkCheck className="w-3 h-3 text-[#D9B76A]" />
                              Hal. {progress.page}
                            </span>
                            <span className="font-mono text-stone-200">{progress.progressPercent}%</span>
                          </div>
                        )}
                      </div>
                      <div className="min-w-0">
                        <span className="text-[10px] font-bold text-[#D9B76A] uppercase block truncate">
                          {b.category?.name || 'Umum'}
                        </span>
                        <h4 className="text-xs font-bold text-[#211E19] line-clamp-1 group-hover:text-[#174B35] transition-colors">
                          {b.title}
                        </h4>
                        <p className="text-[11px] text-[#594A3B] line-clamp-1 mt-0.5">{b.author}</p>
                      </div>
                    </div>
                  );
                })}
              </div>
            )}
          </div>
        )}

        {/* View Categories */}
        {activeMenu === 'categories' && (
          <div className="space-y-6">
            <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
              <div>
                <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Kategori Subjek Koleksi</h2>
                <p className="text-xs text-[#594A3B] mt-1">
                  Pilih bidang keilmuan untuk langsung menjelajahi karya-karya terkait di katalog.
                </p>
              </div>
              <span className="text-xs font-semibold text-[#174B35] bg-[#174B35]/10 px-3 py-1 rounded-full border border-[#174B35]/20 self-start sm:self-auto shrink-0">
                {categories.length} Bidang Keilmuan
              </span>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
              {categories.map((c) => {
                const count = c.book_count ?? 0;
                return (
                  <div
                    key={c.id}
                    onClick={() => {
                      setSelectedCategory(c.id);
                      setSearchQuery('');
                      setActiveMenu('discover');
                    }}
                    className="p-5 rounded-3xl bg-white border border-[#D9B76A]/20 hover:border-[#174B35] hover:shadow-lg active:scale-[0.99] transition-all cursor-pointer flex flex-col justify-between group"
                    title={`Klik untuk melihat ${count} buku dalam kategori "${c.name}"`}
                  >
                    <div>
                      <div className="flex items-start justify-between gap-2">
                        <div className="min-w-0 flex-1">
                          <h3 className="font-bold text-sm text-[#211E19] group-hover:text-[#174B35] transition-colors truncate">
                            {c.name}
                          </h3>
                          <p className="text-[11px] text-gray-400 font-mono mt-0.5">/{c.slug}</p>
                        </div>
                        {c.ddc_class_code && (
                          <span className="shrink-0 font-mono text-[10px] px-2 py-0.5 rounded-lg bg-[#F5F0E6] text-[#174B35] font-bold border border-[#D9B76A]/30">
                            DDC: {c.ddc_class_code}
                          </span>
                        )}
                      </div>

                      <p className="text-xs text-[#594A3B] mt-2.5 line-clamp-2 leading-relaxed">
                        {c.description || 'Jelajahi naskah dan literatur dalam kategori ini.'}
                      </p>
                    </div>

                    <div className="pt-4 mt-4 border-t border-gray-100 flex items-center justify-between">
                      <span className={`text-[11px] font-bold px-2.5 py-0.5 rounded-full flex items-center space-x-1.5 ${
                        count > 0 ? 'bg-[#174B35]/10 text-[#174B35]' : 'bg-gray-100 text-gray-500'
                      }`}>
                        <BookOpen className="w-3.5 h-3.5 text-[#D9B76A]" />
                        <span>{count} Buku Siap Baca</span>
                      </span>

                      <span className="text-xs font-semibold text-[#174B35] group-hover:text-[#123d2b] flex items-center space-x-1">
                        <span>Buka Buku</span>
                        <ChevronRight className="w-4 h-4 text-[#D9B76A] group-hover:translate-x-1 transition-transform" />
                      </span>
                    </div>
                  </div>
                );
              })}
            </div>
          </div>
        )}

        {/* View My Library */}
        {activeMenu === 'library' && (
          <div className="space-y-6">
            <div>
              <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Koleksi Pribadi Saya (My Library)</h2>
              <p className="text-xs text-[#594A3B] mt-1">
                Daftar naskah dan buku yang telah Anda simpan untuk kemudahan membaca.
              </p>
            </div>

            {(() => {
              const displayedLib = libraryBooks.length > 0 
                ? libraryBooks 
                : books.filter(b => libraryBookIds.includes(b.id));

              if (displayedLib.length === 0) {
                return (
                  <div className="p-12 rounded-3xl bg-white border border-[#D9B76A]/20 text-center space-y-3 shadow-sm">
                    <Bookmark className="w-10 h-10 text-[#D9B76A] mx-auto" />
                    <h3 className="text-base font-bold text-[#211E19]">Koleksi Pribadi Anda Masih Kosong</h3>
                    <p className="text-xs text-[#594A3B] max-w-md mx-auto leading-relaxed">
                      Buka menu <strong>Discover</strong>, pilih buku yang Anda minati, dan klik <strong>"Simpan ke Library"</strong>.
                    </p>
                  </div>
                );
              }

              return (
                <div className="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-3 sm:gap-4">
                  {displayedLib.map((b) => {
                    const progress = readingProgressMap[b.id];
                    return (
                      <div 
                        key={b.id} 
                        onClick={() => setSelectedBookForDetail(b)}
                        className="p-2.5 sm:p-3 rounded-2xl bg-white border border-[#D9B76A]/20 hover:shadow-lg active:scale-[0.98] transition-all flex flex-col justify-between cursor-pointer group min-w-0 w-full"
                      >
                        <div className="aspect-[3/4] rounded-xl bg-[#F5F0E6] mb-2.5 sm:mb-3 flex items-center justify-center text-[#174B35] overflow-hidden relative shadow-2xs">
                          {coverUrls[b.id] ? (
                            <img src={coverUrls[b.id]} alt={b.title} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
                          ) : (
                            <BookOpen className="w-8 h-8 text-[#D9B76A]" />
                          )}
                          <span className="absolute top-2 right-2 p-1.5 rounded-full bg-[#174B35] text-[#D9B76A] shadow-md" title="Tersimpan di My Library">
                            <Check className="w-3.5 h-3.5 text-[#D9B76A]" />
                          </span>

                          {/* Indikator Memori Terakhir Dibaca */}
                          {progress && progress.page > 1 && (
                            <div className="absolute bottom-0 inset-x-0 bg-gradient-to-t from-black/85 via-black/50 to-transparent p-1.5 pt-4 text-[9px] text-[#D9B76A] font-bold flex items-center justify-between z-10 pointer-events-none">
                              <span className="flex items-center gap-1 font-mono">
                                <BookmarkCheck className="w-3 h-3 text-[#D9B76A]" />
                                Hal. {progress.page}
                              </span>
                              <span className="font-mono text-stone-200">{progress.progressPercent}%</span>
                            </div>
                          )}
                        </div>
                        <div className="min-w-0">
                          <h4 className="text-xs font-bold text-[#211E19] line-clamp-1 group-hover:text-[#174B35] transition-colors">{b.title}</h4>
                          <p className="text-[11px] text-[#594A3B] line-clamp-1 mt-0.5">{b.author}</p>
                        </div>
                      </div>
                    );
                  })}
                </div>
              );
            })()}
          </div>
        )}

        {/* View Favourites */}
        {activeMenu === 'favourites' && (
          <div className="space-y-6">
            <div>
              <h2 className="text-xl sm:text-2xl font-bold text-[#174B35] tracking-tight">Koleksi Favorit</h2>
              <p className="text-xs text-[#594A3B] mt-1">
                Karya-karya pilihan yang telah Anda tandai sebagai favorit.
              </p>
            </div>

            {(() => {
              const displayedFav = favouriteBooks.length > 0 
                ? favouriteBooks 
                : books.filter(b => favouriteBookIds.includes(b.id));

              if (displayedFav.length === 0) {
                return (
                  <div className="p-12 rounded-3xl bg-white border border-[#D9B76A]/20 text-center space-y-3 shadow-sm">
                    <Heart className="w-10 h-10 text-[#D9B76A] mx-auto" />
                    <h3 className="text-base font-bold text-[#211E19]">Belum Ada Buku Favorit</h3>
                    <p className="text-xs text-[#594A3B] max-w-md mx-auto leading-relaxed">
                      Tandai naskah istimewa Anda dengan menekan ikon hati pada detail buku untuk menambahkannya ke sini.
                    </p>
                  </div>
                );
              }

              return (
                <div className="grid grid-cols-2 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-3 sm:gap-4">
                  {displayedFav.map((b) => {
                    const progress = readingProgressMap[b.id];
                    return (
                      <div 
                        key={b.id} 
                        onClick={() => setSelectedBookForDetail(b)}
                        className="p-2.5 sm:p-3 rounded-2xl bg-white border border-[#D9B76A]/20 hover:shadow-lg active:scale-[0.98] transition-all flex flex-col justify-between cursor-pointer group min-w-0 w-full"
                      >
                        <div className="aspect-[3/4] rounded-xl bg-[#F5F0E6] mb-2.5 sm:mb-3 flex items-center justify-center text-[#174B35] overflow-hidden relative shadow-2xs">
                          {coverUrls[b.id] ? (
                            <img src={coverUrls[b.id]} alt={b.title} className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300" />
                          ) : (
                            <BookOpen className="w-8 h-8 text-[#D9B76A]" />
                          )}
                          <span className="absolute top-2 right-2 p-1.5 rounded-full bg-rose-600 text-white shadow-md" title="Buku Favorit Saya">
                            <Heart className="w-3.5 h-3.5 fill-white text-white" />
                          </span>

                          {/* Indikator Memori Terakhir Dibaca */}
                          {progress && progress.page > 1 && (
                            <div className="absolute bottom-0 inset-x-0 bg-gradient-to-t from-black/85 via-black/50 to-transparent p-1.5 pt-4 text-[9px] text-[#D9B76A] font-bold flex items-center justify-between z-10 pointer-events-none">
                              <span className="flex items-center gap-1 font-mono">
                                <BookmarkCheck className="w-3 h-3 text-[#D9B76A]" />
                                Hal. {progress.page}
                              </span>
                              <span className="font-mono text-stone-200">{progress.progressPercent}%</span>
                            </div>
                          )}
                        </div>
                        <div className="min-w-0">
                          <h4 className="text-xs font-bold text-[#211E19] line-clamp-1 group-hover:text-[#174B35] transition-colors">{b.title}</h4>
                          <p className="text-[11px] text-[#594A3B] line-clamp-1 mt-0.5">{b.author}</p>
                        </div>
                      </div>
                    );
                  })}
                </div>
              );
            })()}
          </div>
        )}
      </main>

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
