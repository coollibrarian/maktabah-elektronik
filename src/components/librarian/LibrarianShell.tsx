import React, { useState, useRef } from 'react';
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

export function LibrarianShell() {
  const { user, profile, signOut } = useAuth();
  const { theme, setTheme } = useTheme();
  const { t, isIndonesian } = useLanguage();
  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'books' | 'categories' | 'members' | 'ddc' | 'activity' | 'settings'>('dashboard');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [desktopSidebarOpen, setDesktopSidebarOpen] = useState(true);
  const [selectedCategoryForBooks, setSelectedCategoryForBooks] = useState<string>('all');
  const mainScrollRef = useRef<HTMLElement | null>(null);

  const cycleTheme = () => {
    if (theme === 'light') setTheme('brown');
    else if (theme === 'brown') setTheme('dark');
    else setTheme('light');
  };

  return (
    <div className="h-[100dvh] max-h-[100dvh] overflow-hidden bg-[#F5F0E6] flex flex-col md:flex-row text-[#211E19] font-sans">
      {/* Mobile Drawer Backdrop */}
      {mobileMenuOpen && (
        <div 
          className="fixed inset-0 bg-black/60 z-40 md:hidden backdrop-blur-2xs transition-opacity"
          onClick={() => setMobileMenuOpen(false)}
          aria-hidden="true"
        />
      )}

      {/* Header Mobile */}
      <header className="md:hidden flex items-center justify-between px-3 py-1.5 h-12 bg-[#211E19] text-white shrink-0 z-30">
        <button
          type="button"
          onClick={triggerMaktabahRefresh}
          title="Klik untuk memuat ulang halaman (Refresh)"
          className="flex items-center space-x-2 cursor-pointer hover:opacity-85 active:scale-95 transition-all"
        >
          <div className="w-7 h-7 rounded-xl bg-[#174B35] flex items-center justify-center text-[#D9B76A]">
            <BookOpen className="w-3.5 h-3.5" />
          </div>
          <span className="font-arabic text-base font-bold text-[#D9B76A]" dir="rtl">
            مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
          </span>
        </button>
        <div className="flex items-center space-x-2">
          <button
            onClick={cycleTheme}
            className="p-1.5 rounded-xl bg-white/10 text-[#D9B76A] border border-[#D9B76A]/30 flex items-center space-x-1 text-xs font-semibold cursor-pointer"
            title={`Mode saat ini: ${theme}. Klik untuk mengganti tema.`}
          >
            {theme === 'light' ? <Sun className="w-3.5 h-3.5 text-amber-400" /> : theme === 'brown' ? <Palette className="w-3.5 h-3.5 text-amber-600" /> : <Moon className="w-3.5 h-3.5 text-indigo-300" />}
            <span className="capitalize text-[10px] hidden sm:inline">{theme}</span>
          </button>
          <button
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-1.5 rounded-xl text-white hover:bg-white/10 cursor-pointer"
            aria-label="Buka Menu"
          >
            {mobileMenuOpen ? <X className="w-4 h-4" /> : <Menu className="w-4 h-4" />}
          </button>
        </div>
      </header>

      {/* Sidebar Gelap Mengikuti Komposisi Archivium (Menetap & Sticky) */}
      <aside className={`
        ${mobileMenuOpen 
          ? 'fixed inset-y-0 left-0 z-50 w-72 max-w-[85vw] shadow-2xl flex' 
          : desktopSidebarOpen 
          ? 'hidden md:flex md:w-64' 
          : 'hidden'
        }
        h-full md:h-screen md:sticky md:top-0 bg-[#211E19] text-white p-5 flex-col justify-between shrink-0 overflow-y-auto transition-all duration-300
      `}>
        <div className="space-y-6">
          {/* Logo Arab & Tombol Hamburger Buka-Tutup Sidebar */}
          <div className="flex items-center justify-between px-1 pt-1">
            <button
              type="button"
              onClick={triggerMaktabahRefresh}
              title="Klik untuk memuat ulang halaman (Refresh)"
              className="flex items-center space-x-3 text-left cursor-pointer hover:opacity-85 active:scale-95 transition-all"
            >
              <div className="w-9 h-9 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-sm border border-[#D9B76A]/40 shrink-0">
                <BookOpen className="w-5 h-5 text-[#D9B76A]" />
              </div>
              <div>
                <span className="font-arabic text-xl font-bold text-[#D9B76A] block" dir="rtl">
                  مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
                </span>
                <p className="text-[10px] text-gray-400 uppercase font-semibold tracking-wider">{t('librarianRole')}</p>
              </div>
            </button>

            {/* Tombol Hamburger di Header Sidebar Pustakawan */}
            <button
              onClick={() => {
                if (window.innerWidth < 768) {
                  setMobileMenuOpen(false);
                } else {
                  setDesktopSidebarOpen(false);
                }
              }}
              className="p-1.5 rounded-xl text-gray-300 hover:text-white hover:bg-white/10 transition-all cursor-pointer border border-white/10 hover:border-white/30 shrink-0 ml-1"
              title={isIndonesian ? "Tutup Sidebar Menu" : "Collapse Sidebar Menu"}
              aria-label="Tutup Sidebar Menu"
            >
              <Menu className="w-4 h-4 text-[#D9B76A]" />
            </button>
          </div>

          {/* Navigasi Utama Pustakawan (Sesuai PRD) */}
          <nav className="space-y-1">
            <button
              onClick={() => { setActiveMenu('dashboard'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'dashboard'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <LayoutDashboard className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navDashboard')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('books'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'books'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <BookMarked className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navBooks')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('categories'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'categories'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <FolderTree className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navCategories')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('members'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'members'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <Users className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navMembers')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('ddc'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'ddc'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <Binary className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navDdc')}</span>
            </button>

            <button
              onClick={() => { setActiveMenu('activity'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                activeMenu === 'activity'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <History className="w-4 h-4 text-[#D9B76A]" />
              <span>{t('navActivity')}</span>
            </button>

            <div className="pt-4 border-t border-white/10">
              <button
                onClick={() => { setActiveMenu('settings'); setMobileMenuOpen(false); }}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all cursor-pointer ${
                  activeMenu === 'settings'
                    ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                    : 'text-gray-300 hover:bg-white/5 hover:text-white'
                }`}
              >
                <Settings className="w-4 h-4 text-[#D9B76A]" />
                <span>{t('navSettings')}</span>
              </button>

              <button
                onClick={() => signOut()}
                className="w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold text-red-400 hover:bg-red-950/40 transition-all mt-1 cursor-pointer"
              >
                <LogOut className="w-4 h-4" />
                <span>{t('navLogout')}</span>
              </button>
            </div>
          </nav>
        </div>

        {/* Profil Singkat & Theme Switcher di Bawah Sidebar */}
        <div className="p-3 rounded-2xl bg-white/5 border border-white/10 space-y-2.5 mt-6">
          {/* Quick Theme Switcher */}
          <div className="flex items-center justify-between p-1 rounded-xl bg-black/40 border border-white/10 shadow-2xs">
            <button
              onClick={() => setTheme('light')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'light'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs font-bold'
                  : 'text-gray-400 hover:text-white'
              }`}
              title={t('themeLight')}
            >
              <Sun className="w-3 h-3 text-amber-400" />
              <span>{t('themeLight')}</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'brown'
                  ? 'bg-[#594A3B] text-white shadow-xs font-bold'
                  : 'text-gray-400 hover:text-white'
              }`}
              title={t('themeBrown')}
            >
              <Palette className="w-3 h-3 text-amber-600" />
              <span>{t('themeBrown')}</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'dark'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs font-bold border border-[#D9B76A]/40'
                  : 'text-gray-400 hover:text-white'
              }`}
              title={t('themeDark')}
            >
              <Moon className="w-3 h-3 text-indigo-300" />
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
            className="w-full flex items-center space-x-3 p-2 rounded-xl bg-white/5 hover:bg-white/10 border border-transparent hover:border-white/20 transition-all cursor-pointer group text-left shadow-2xs"
            title={isIndonesian ? "Klik untuk menuju Pengaturan Profil" : "Click to go to Profile Settings"}
          >
            <div className="relative shrink-0 group-hover:scale-105 transition-transform">
              <UserAvatar
                avatarPath={profile?.avatar_path}
                name={profile?.display_name || user?.email}
                size="md"
                borderClassName="border-[#D9B76A]/40 group-hover:border-[#D9B76A]"
                fallbackClassName="text-[#D9B76A]"
                className="bg-[#174B35]"
              />
              <div className="absolute -bottom-1 -right-1 w-4 h-4 rounded-full bg-[#174B35] text-[#D9B76A] border border-stone-900 flex items-center justify-center opacity-85 group-hover:opacity-100 transition-opacity shadow-2xs">
                <Settings className="w-2.5 h-2.5 text-[#D9B76A]" />
              </div>
            </div>
            <div className="overflow-hidden flex-1 min-w-0">
              <div className="flex items-center justify-between">
                <p className="text-xs font-bold text-white group-hover:text-[#D9B76A] transition-colors truncate">
                  {profile?.display_name || t('librarianRole')}
                </p>
                <ChevronRight className="w-3.5 h-3.5 text-[#D9B76A] group-hover:translate-x-0.5 transition-transform shrink-0 ml-1" />
              </div>
              <p className="text-[10px] text-gray-400 truncate font-mono">{user?.email}</p>
            </div>
          </button>
        </div>
      </aside>

      {/* Konten Utama Area Pustakawan (Smooth Scrollable di Semua Ukuran Layar) */}
      <main
        ref={mainScrollRef}
        className="flex-1 h-full min-h-0 overflow-y-auto overflow-x-hidden overscroll-y-contain touch-pan-y p-2.5 sm:p-3.5 md:p-4 lg:p-6 pb-20 lg:pb-6"
      >
        <div className="min-h-full flex flex-col justify-between">
          <div className="w-full flex-1">
            {/* Tombol Hamburger Buka Sidebar di Desktop (Hanya muncul saat sidebar ditutup) */}
            {!desktopSidebarOpen && (
              <div className="hidden md:flex items-center mb-3">
                <button
                  onClick={() => setDesktopSidebarOpen(true)}
                  className="p-2.5 rounded-xl bg-[#211E19] border border-[#D9B76A]/35 text-[#D9B76A] hover:bg-stone-900 shadow-xs transition-all cursor-pointer hover:border-[#D9B76A] group"
                  title={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
                  aria-label={isIndonesian ? "Buka Menu Sidebar" : "Open Sidebar Menu"}
                >
                  <Menu className="w-5 h-5 text-[#D9B76A] group-hover:scale-110 transition-transform" />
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
        </div>
      </main>

      {/* Tombol Navigasi Scroll Layar Mobile (Memudahkan Pustakawan Scroll ke Atas/Bawah di Layar Mobile) */}
      <MobileScreenScrollButtons
        scrollContainerRef={mainScrollRef}
        activeViewKey={activeMenu}
        variant="librarian"
      />
    </div>
  );
}
