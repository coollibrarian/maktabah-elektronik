import React, { useState, useRef, useEffect } from 'react';
import { 
  LayoutDashboard, 
  BookMarked, 
  FolderTree, 
  Users, 
  Binary, 
  History, 
  Settings, 
  Menu,
  Sun,
  Moon,
  Palette,
  ChevronRight
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { SettingsView } from '../common/SettingsView';
import { UserAvatar } from '../common/UserAvatar';
import { AppFooter } from '../common/AppFooter';
import { DashboardOverview } from './DashboardOverview';
import { BookManagement } from './BookManagement';
import { CategoryManagement } from './CategoryManagement';
import { MemberManagement } from './MemberManagement';
import { DdcManagement } from './DdcManagement';
import { ActivityManagement } from './ActivityManagement';
import { triggerMaktabahRefresh } from '../../lib/navigation-helpers';
import { MobileScreenScrollButtons } from '../common/MobileScreenScrollButtons';
import { MaktabahLogo } from '../common/MaktabahLogo';
import { PWAInstallButton } from '../common/PWAInstallButton';
import { CatalogHealthFilter } from '../../lib/catalog-helpers';

export function LibrarianShell() {
  const { user, profile } = useAuth();
  const { theme, setTheme } = useTheme();
  const { t, isIndonesian } = useLanguage();
  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'books' | 'categories' | 'members' | 'ddc' | 'activity' | 'settings'>('dashboard');
  const [desktopSidebarOpen, setDesktopSidebarOpen] = useState(true);
  const [selectedCategoryForBooks, setSelectedCategoryForBooks] = useState<string>('all');
  const [selectedHealthFilterForBooks, setSelectedHealthFilterForBooks] = useState<CatalogHealthFilter>('all');
  const mainScrollRef = useRef<HTMLElement | null>(null);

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

  return (
    <div className="min-h-[100dvh] bg-[#FAF7F0] flex flex-col md:flex-row text-[#0D3222] font-sans">
      {/* Header Mobile Sticky (Tanpa Hamburger Menu — Navigasi via Bottom Tab Bar & Pintasan Beranda) */}
      <header className="md:hidden sticky top-0 z-30 pt-safe bg-[#0D3222] text-white border-b border-[#2EAF90]/20 shrink-0">
        <div className="flex items-center justify-between px-3 py-1.5 h-14">
          <MaktabahLogo
            size="sm"
            imageClassName="h-11 sm:h-12 w-auto"
            onClick={triggerMaktabahRefresh}
            title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to reload page (Refresh)'}
          />
          <button
            type="button"
            onClick={cycleTheme}
            className="min-h-[40px] px-2.5 rounded-xl bg-[#166554]/55 text-[#2EAF90] border border-[#2EAF90]/25 ui-btn-dark-3d flex items-center space-x-1.5 text-[11px] font-semibold cursor-pointer hover:bg-[#166554]"
            aria-label={
              isIndonesian
                ? `Tema saat ini: ${activeThemeLabel}. Ketuk untuk mengganti mode tampilan.`
                : `Current theme: ${activeThemeLabel}. Tap to switch display mode.`
            }
            title={
              isIndonesian
                ? `Mode saat ini: ${activeThemeLabel}. Ketuk untuk ganti tema.`
                : `Current mode: ${activeThemeLabel}. Tap to switch theme.`
            }
          >
            {theme === 'light' ? (
              <Sun className="w-4 h-4 text-[#2EAF90] shrink-0" />
            ) : theme === 'brown' ? (
              <Palette className="w-4 h-4 text-[#2EAF90] shrink-0" />
            ) : (
              <Moon className="w-4 h-4 text-[#2EAF90] shrink-0" />
            )}
            <span className="text-white leading-none">{activeThemeLabel}</span>
          </button>
        </div>
      </header>

      {/* Sidebar Desktop Deep Forest Green (#0D3222) */}
      <aside className={`
        ${desktopSidebarOpen 
          ? 'hidden md:flex md:w-64 md:sticky md:top-0 md:h-[100dvh]' 
          : 'hidden'
        }
        bg-[#0D3222] text-white p-4 flex-col justify-between shrink-0 overflow-y-auto overscroll-contain border-r border-[#2EAF90]/20 transition-colors duration-200
      `}>
        <div className="space-y-4">
          {/* Logo 3D Transparan Resmi & Tombol Collapse Desktop */}
          <div className="flex items-center justify-between px-1 pt-0.5 gap-2">
            <MaktabahLogo
              size="md"
              imageClassName="h-16 sm:h-20 w-auto"
              onClick={triggerMaktabahRefresh}
              title={isIndonesian ? 'Klik untuk memuat ulang halaman (Refresh)' : 'Click to reload page (Refresh)'}
            />

            <button
              type="button"
              onClick={() => setDesktopSidebarOpen(false)}
              className="p-1.5 rounded-xl text-gray-200 hover:text-white hover:bg-[#166554]/60 transition-colors cursor-pointer border border-transparent ui-btn-dark-3d shrink-0"
              title={isIndonesian ? 'Tutup Sidebar Menu' : 'Collapse Sidebar Menu'}
              aria-label={isIndonesian ? 'Tutup Sidebar Menu' : 'Collapse Sidebar Menu'}
            >
              <Menu className="w-4 h-4 text-[#2EAF90]" />
            </button>
          </div>

          {/* Navigasi Utama Pustakawan (Sesuai PRD) */}
          <nav className="space-y-1">
            <button
              type="button"
              onClick={() => setActiveMenu('dashboard')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'dashboard'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <LayoutDashboard className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navDashboard')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('books')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'books'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <BookMarked className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navBooks')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('categories')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'categories'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <FolderTree className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navCategories')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('members')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'members'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <Users className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navMembers')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('ddc')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'ddc'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <Binary className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navDdc')}</span>
            </button>

            <button
              type="button"
              onClick={() => setActiveMenu('activity')}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                activeMenu === 'activity'
                  ? 'bg-[#166554] text-white'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <History className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navActivity')}</span>
            </button>

            <div className="pt-3 mt-2 border-t border-white/10">
              <button
                type="button"
                onClick={() => setActiveMenu('settings')}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-colors cursor-pointer ${
                  activeMenu === 'settings'
                    ? 'bg-[#166554] text-white'
                    : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
                }`}
              >
                <Settings className="w-4 h-4 text-[#2EAF90]" />
                <span>{t('navSettings')}</span>
              </button>
            </div>
          </nav>
        </div>

          {/* Profil & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-white/5 border border-[#2EAF90]/20 space-y-2.5 mt-4">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-black/30 border border-white/10">
            <button
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'light'
                  ? 'bg-[#166554] text-white font-bold border border-[#2EAF90]/35'
                  : 'text-gray-300 hover:text-white'
              }`}
              title={t('themeLight')}
            >
              <Sun className="w-3 h-3 text-[#2EAF90]" />
              <span>{t('themeLight')}</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'brown'
                  ? 'bg-[#166554] text-white font-bold border border-[#2EAF90]/35'
                  : 'text-gray-300 hover:text-white'
              }`}
              title={t('themeBrown')}
            >
              <Palette className="w-3 h-3 text-[#2EAF90]" />
              <span>{t('themeBrown')}</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-colors cursor-pointer ${
                theme === 'dark'
                  ? 'bg-[#166554] text-white font-bold border border-[#2EAF90]/35'
                  : 'text-gray-300 hover:text-white'
              }`}
              title={t('themeDark')}
            >
              <Moon className="w-3 h-3 text-[#2EAF90]" />
              <span>{t('themeDark')}</span>
            </button>
          </div>

          {/* Gambar & Nama Profil Interaktif -> Mengarahkan ke Settings saat dipencet */}
          <button
            type="button"
            onClick={() => setActiveMenu('settings')}
            className="w-full flex items-center space-x-3 p-2 rounded-xl bg-white/5 hover:bg-[#166554]/35 border border-transparent hover:border-[#2EAF90]/35 transition-colors cursor-pointer group text-left"
            title={isIndonesian ? 'Klik untuk menuju Pengaturan Profil' : 'Click to go to Profile Settings'}
          >
            <div className="shrink-0">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                name={profile?.display_name || user?.email}
                size="md"
                borderClassName="border-[#2EAF90]/45 group-hover:border-[#2EAF90]"
                fallbackClassName="text-[#2EAF90]"
                className="bg-[#166554]"
              />
            </div>
            <div className="overflow-hidden flex-1 min-w-0">
              <div className="flex items-center justify-between">
                <p className="text-xs font-bold text-white group-hover:text-[#2EAF90] transition-colors truncate">
                  {profile?.display_name || t('librarianRole')}
                </p>
                <ChevronRight className="w-3.5 h-3.5 text-[#2EAF90] shrink-0 ml-1" />
              </div>
              <p className="text-[10px] text-gray-300 truncate font-mono">{user?.email}</p>
            </div>
          </button>

          <PWAInstallButton variant="sidebar-dark" />
        </div>
      </aside>

      {/* Konten Utama Area Pustakawan (Single Document Scroll — Bebas Double Scrollbar di Semua Layar) */}
      <main
        ref={mainScrollRef}
        className="flex-1 min-w-0 min-h-[calc(100dvh-3.5rem)] md:min-h-[100dvh] flex flex-col justify-between overflow-x-clip p-3 sm:p-4 md:p-5 lg:p-6 pb-mobile-tabbar md:pb-5 lg:pb-6"
      >
        <div className="w-full flex-1 flex flex-col min-h-0">
          {/* Tombol Hamburger Buka Sidebar di Desktop (Hanya muncul saat sidebar ditutup) */}
          {!desktopSidebarOpen && (
            <div className="hidden md:flex items-center mb-3">
              <button
                onClick={() => setDesktopSidebarOpen(true)}
                className="p-2.5 rounded-xl bg-[#0D3222] border border-[#2EAF90]/35 text-[#2EAF90] hover:bg-[#166554] transition-colors cursor-pointer hover:border-[#2EAF90]"
                title={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
                aria-label={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
              >
                <Menu className="w-5 h-5 text-[#2EAF90]" />
              </button>
            </div>
          )}
          {activeMenu === 'dashboard' && (
            <DashboardOverview
              onNavigateToTab={(tab) => setActiveMenu(tab)}
              onOpenBooksWithHealthFilter={(healthFilter) => {
                setSelectedCategoryForBooks('all');
                setSelectedHealthFilterForBooks(healthFilter);
                setActiveMenu('books');
              }}
            />
          )}
          {activeMenu === 'books' && (
            <BookManagement
              initialCategoryFilter={selectedCategoryForBooks}
              onClearCategoryFilter={() => setSelectedCategoryForBooks('all')}
              initialHealthFilter={selectedHealthFilterForBooks}
              onClearHealthFilter={() => setSelectedHealthFilterForBooks('all')}
            />
          )}
          {activeMenu === 'categories' && (
            <CategoryManagement
              onSelectCategory={(categoryId) => {
                setSelectedHealthFilterForBooks('all');
                setSelectedCategoryForBooks(categoryId);
                setActiveMenu('books');
              }}
            />
          )}
          {activeMenu === 'members' && <MemberManagement />}
          {activeMenu === 'ddc' && <DdcManagement />}
          {activeMenu === 'activity' && <ActivityManagement />}
          {activeMenu === 'settings' && <SettingsView />}
        </div>

        {/* Footer Resmi Pustakawan Sesuai Desain: Dipaling bawah setelah seluruh konten selesai */}
        <AppFooter role="librarian" activeMenu={activeMenu} />
      </main>

      {/* Bottom Tab Bar Mobile Pustakawan (Area Jangkauan Ibu Jari < 768px) */}
      <nav
        aria-label={isIndonesian ? 'Navigasi Cepat Pustakawan' : 'Librarian Quick Navigation'}
        data-testid="librarian-mobile-bottom-nav"
        className="md:hidden fixed bottom-0 inset-x-0 z-30 pb-safe bg-[#0D3222]/95 border-t border-[#2EAF90]/25"
      >
        <div className="grid grid-cols-5 h-[56px]">
          {([
            { id: 'dashboard' as const, label: isIndonesian ? 'Beranda' : 'Home', icon: LayoutDashboard },
            { id: 'books' as const, label: isIndonesian ? 'Buku' : 'Books', icon: BookMarked },
            { id: 'categories' as const, label: isIndonesian ? 'Kategori' : 'Categories', icon: FolderTree },
            { id: 'members' as const, label: isIndonesian ? 'Anggota' : 'Members', icon: Users },
            { id: 'settings' as const, label: isIndonesian ? 'Pengaturan' : 'Settings', icon: Settings }
          ]).map((item) => {
            const Icon = item.icon;
            const active = activeMenu === item.id;
            return (
              <button
                key={item.id}
                type="button"
                data-no-3d="true"
                onClick={() => setActiveMenu(item.id)}
                aria-current={active ? 'page' : undefined}
                className={`relative flex flex-col items-center justify-center gap-0.5 min-h-[44px] min-w-[44px] px-1 transition-colors cursor-pointer ${
                  active ? 'text-[#2EAF90]' : 'text-gray-300 hover:text-white'
                }`}
              >
                {active && (
                  <span
                    aria-hidden="true"
                    className="absolute top-0 inset-x-3 h-[2.5px] rounded-b-full bg-[#2EAF90]"
                  />
                )}
                <Icon className="w-5 h-5" />
                <span className="text-[10px] font-semibold leading-tight truncate max-w-full">
                  {item.label}
                </span>
              </button>
            );
          })}
        </div>
      </nav>

      {/* Tombol Navigasi Scroll Layar Mobile (Memudahkan Pustakawan Scroll ke Atas/Bawah di Layar Mobile) */}
      <MobileScreenScrollButtons
        useWindowScroll={true}
        scrollContainerRef={mainScrollRef}
        activeViewKey={activeMenu}
        variant="librarian"
      />
    </div>
  );
}
