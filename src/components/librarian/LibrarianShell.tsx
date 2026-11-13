import React, { useState, useRef, useEffect } from 'react';
import { 
  LayoutDashboard, 
  BookMarked, 
  FolderTree, 
  Users, 
  Binary, 
  History, 
  Settings, 
  LogOut, 
  BookOpen, 
  Menu,
  X,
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

export function LibrarianShell() {
  const { user, profile, signOut } = useAuth();
  const { theme, setTheme } = useTheme();
  const { t, isIndonesian } = useLanguage();
  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'books' | 'categories' | 'members' | 'ddc' | 'activity' | 'settings'>('dashboard');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [desktopSidebarOpen, setDesktopSidebarOpen] = useState(true);
  const [selectedCategoryForBooks, setSelectedCategoryForBooks] = useState<string>('all');
  const mainScrollRef = useRef<HTMLElement | null>(null);

  useEffect(() => {
    if (typeof window !== 'undefined') {
      window.scrollTo({ top: 0, behavior: 'auto' });
    }
  }, [activeMenu]);

  useEffect(() => {
    if (!mobileMenuOpen) return;
    const prevOverflow = document.body.style.overflow;
    document.body.style.overflow = 'hidden';
    return () => {
      document.body.style.overflow = prevOverflow;
    };
  }, [mobileMenuOpen]);

  const cycleTheme = () => {
    if (theme === 'light') setTheme('brown');
    else if (theme === 'brown') setTheme('dark');
    else setTheme('light');
  };

  return (
    <div className="min-h-[100dvh] bg-[#FAF7F0] flex flex-col md:flex-row text-[#0D3222] font-sans">
      {/* Mobile Drawer Backdrop */}
      {mobileMenuOpen && (
        <div 
          className="fixed inset-0 bg-black/60 z-40 md:hidden backdrop-blur-2xs transition-opacity"
          onClick={() => setMobileMenuOpen(false)}
          aria-hidden="true"
        />
      )}

      {/* Header Mobile Sticky */}
      <header className="md:hidden sticky top-0 z-30 flex items-center justify-between px-3 py-1.5 h-16 bg-[#0D3222]/95 backdrop-blur-sm text-white border-b border-[#2EAF90]/25 shrink-0">
        <MaktabahLogo
          size="sm"
          imageClassName="h-13 sm:h-14 w-auto"
          onClick={triggerMaktabahRefresh}
          title="Klik untuk memuat ulang halaman (Refresh)"
        />
        <div className="flex items-center space-x-2">
          <button
            onClick={cycleTheme}
            className="p-1.5 rounded-xl bg-[#166554]/50 text-[#2EAF90] border border-[#2EAF90]/35 flex items-center space-x-1 text-xs font-semibold cursor-pointer hover:bg-[#166554]"
            title={`Mode saat ini: ${theme}. Klik untuk mengganti tema.`}
          >
            {theme === 'light' ? <Sun className="w-3.5 h-3.5 text-[#2EAF90]" /> : theme === 'brown' ? <Palette className="w-3.5 h-3.5 text-[#2EAF90]" /> : <Moon className="w-3.5 h-3.5 text-[#2EAF90]" />}
            <span className="capitalize text-[10px] hidden sm:inline text-white">{theme}</span>
          </button>
          <button
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-1.5 rounded-xl text-white hover:bg-[#166554]/50 cursor-pointer"
            aria-label="Buka Menu"
          >
            {mobileMenuOpen ? <X className="w-4 h-4" /> : <Menu className="w-4 h-4" />}
          </button>
        </div>
      </header>

      {/* Sidebar Deep Forest Green (#0D3222) */}
      <aside className={`
        ${mobileMenuOpen 
          ? 'fixed inset-y-0 left-0 z-50 w-72 max-w-[85vw] h-[100dvh] shadow-2xl flex' 
          : desktopSidebarOpen 
          ? 'hidden md:flex md:w-64 md:sticky md:top-0 md:h-[100dvh]' 
          : 'hidden'
        }
        bg-[#0D3222] text-white p-4 flex-col justify-between shrink-0 overflow-y-auto overscroll-contain border-r border-[#2EAF90]/20 transition-all duration-300
      `}>
        <div className="space-y-4">
          {/* Logo 3D Transparan Resmi (Tanpa Bungkus Kotak, Lebih Besar) & Tombol Hamburger */}
          <div className="flex items-center justify-between px-1 pt-0.5 gap-2">
            <MaktabahLogo
              size="md"
              imageClassName="h-16 sm:h-20 w-auto"
              onClick={triggerMaktabahRefresh}
              title="Klik untuk memuat ulang halaman (Refresh)"
            />

            {/* Tombol Hamburger di Header Sidebar Pustakawan */}
            <button
              onClick={() => {
                if (window.innerWidth < 768) {
                  setMobileMenuOpen(false);
                } else {
                  setDesktopSidebarOpen(false);
                }
              }}
              className="p-1.5 rounded-xl text-gray-200 hover:text-white hover:bg-[#166554]/60 transition-all cursor-pointer border border-[#2EAF90]/25 hover:border-[#2EAF90] shrink-0"
              title={isIndonesian ? "Tutup Sidebar Menu" : "Collapse Sidebar Menu"}
              aria-label="Tutup Sidebar Menu"
            >
              <Menu className="w-4 h-4 text-[#2EAF90]" />
            </button>
          </div>

          {/* Navigasi Utama Pustakawan (Sesuai PRD) */}
          <nav className="space-y-1">
            <button
              onClick={() => { setActiveMenu('dashboard'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'dashboard'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <LayoutDashboard className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navDashboard')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('books'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'books'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <BookMarked className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navBooks')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('categories'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'categories'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <FolderTree className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navCategories')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('members'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'members'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <Users className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navMembers')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('ddc'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'ddc'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <Binary className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navDdc')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('activity'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'activity'
                  ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                  : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
              }`}
            >
              <History className="w-4 h-4 text-[#2EAF90]" />
              <span>{t('navActivity')}</span>
            </button>

            <div className="pt-4 border-t border-white/10">
              <button
                onClick={() => { setActiveMenu('settings'); setMobileMenuOpen(false); }}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                  activeMenu === 'settings'
                    ? 'bg-[#166554] text-white shadow-sm border border-[#2EAF90]/45'
                    : 'text-gray-200 hover:bg-[#166554]/35 hover:text-white'
                }`}
              >
                <Settings className="w-4 h-4 text-[#2EAF90]" />
                <span>{t('navSettings')}</span>
              </button>

              <button
                onClick={() => signOut()}
                className="w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold text-red-300 hover:text-red-200 hover:bg-red-950/40 transition-all mt-1 cursor-pointer"
              >
                <LogOut className="w-4 h-4" />
                <span>{t('navLogout')}</span>
              </button>
            </div>
          </nav>
        </div>

        {/* Profil Singkat & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-white/5 border border-[#2EAF90]/20 space-y-2.5 mt-4">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-black/35 border border-white/10 shadow-2xs">
            <button
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'light'
                  ? 'bg-[#166554] text-white shadow-xs font-bold border border-[#2EAF90]/40'
                  : 'text-gray-300 hover:text-white'
              }`}
              title={t('themeLight')}
            >
              <Sun className="w-3 h-3 text-[#2EAF90]" />
              <span>{t('themeLight')}</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'brown'
                  ? 'bg-[#166554] text-white shadow-xs font-bold border border-[#2EAF90]/40'
                  : 'text-gray-300 hover:text-white'
              }`}
              title={t('themeBrown')}
            >
              <Palette className="w-3 h-3 text-[#2EAF90]" />
              <span>{t('themeBrown')}</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'dark'
                  ? 'bg-[#166554] text-white shadow-xs font-bold border border-[#2EAF90]/40'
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
            onClick={() => {
              setActiveMenu('settings');
              setMobileMenuOpen(false);
            }}
            className="w-full flex items-center space-x-3 p-2 rounded-xl bg-white/5 hover:bg-[#166554]/40 border border-transparent hover:border-[#2EAF90]/40 transition-all cursor-pointer group text-left shadow-2xs"
            title={isIndonesian ? "Klik untuk menuju Pengaturan Profil" : "Click to go to Profile Settings"}
          >
            <div className="relative shrink-0 group-hover:scale-105 transition-transform">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                name={profile?.display_name || user?.email}
                size="md"
                borderClassName="border-[#2EAF90]/50 group-hover:border-[#2EAF90]"
                fallbackClassName="text-[#2EAF90]"
                className="bg-[#166554]"
              />
              <div className="absolute -bottom-1 -right-1 w-4 h-4 rounded-full bg-[#166554] text-[#2EAF90] border border-[#0D3222] flex items-center justify-center opacity-85 group-hover:opacity-100 transition-opacity shadow-2xs">
                <Settings className="w-2.5 h-2.5 text-[#2EAF90]" />
              </div>
            </div>
            <div className="overflow-hidden flex-1 min-w-0">
              <div className="flex items-center justify-between">
                <p className="text-xs font-bold text-white group-hover:text-[#2EAF90] transition-colors truncate">
                  {profile?.display_name || t('librarianRole')}
                </p>
                <ChevronRight className="w-3.5 h-3.5 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform shrink-0 ml-1" />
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
        className="flex-1 min-w-0 min-h-[calc(100dvh-4rem)] md:min-h-[100dvh] flex flex-col justify-between overflow-x-clip p-2.5 sm:p-3.5 md:p-4 lg:p-6 pb-4 sm:pb-5 lg:pb-6"
      >
        <div className="w-full flex-1 flex flex-col min-h-0">
          {/* Tombol Hamburger Buka Sidebar di Desktop (Hanya muncul saat sidebar ditutup) */}
          {!desktopSidebarOpen && (
            <div className="hidden md:flex items-center mb-3">
              <button
                onClick={() => setDesktopSidebarOpen(true)}
                className="p-2.5 rounded-xl bg-[#0D3222] border border-[#2EAF90]/40 text-[#2EAF90] hover:bg-[#166554] shadow-xs transition-all cursor-pointer hover:border-[#2EAF90] group"
                title={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
                aria-label={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
              >
                <Menu className="w-5 h-5 text-[#2EAF90] group-hover:scale-110 transition-transform" />
              </button>
            </div>
          )}
          {activeMenu === 'dashboard' && (
            <DashboardOverview onNavigateToTab={(tab) => setActiveMenu(tab)} />
          )}
          {activeMenu === 'books' && (
            <BookManagement
              initialCategoryFilter={selectedCategoryForBooks}
              onClearCategoryFilter={() => setSelectedCategoryForBooks('all')}
            />
          )}
          {activeMenu === 'categories' && (
            <CategoryManagement
              onSelectCategory={(categoryId) => {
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
