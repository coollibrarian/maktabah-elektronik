import React, { useState } from 'react';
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
  Palette
} from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { useTheme } from '../../contexts/ThemeContext';
import { SettingsView } from '../common/SettingsView';
import { UserAvatar } from '../common/UserAvatar';
import { DashboardOverview } from './DashboardOverview';
import { BookManagement } from './BookManagement';
import { CategoryManagement } from './CategoryManagement';
import { MemberManagement } from './MemberManagement';
import { DdcManagement } from './DdcManagement';
import { ActivityManagement } from './ActivityManagement';

export function LibrarianShell() {
  const { user, profile, signOut } = useAuth();
  const { theme, setTheme } = useTheme();
  const [activeMenu, setActiveMenu] = useState<'dashboard' | 'books' | 'categories' | 'members' | 'ddc' | 'activity' | 'settings'>('dashboard');
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [selectedCategoryForBooks, setSelectedCategoryForBooks] = useState<string>('all');

  const cycleTheme = () => {
    if (theme === 'light') setTheme('brown');
    else if (theme === 'brown') setTheme('dark');
    else setTheme('light');
  };

  return (
    <div className="min-h-screen bg-[#F5F0E6] flex flex-col md:flex-row text-[#211E19] font-sans">
      {/* Header Mobile */}
      <header className="md:hidden flex items-center justify-between p-4 bg-[#211E19] text-white">
        <div className="flex items-center space-x-2">
          <div className="w-8 h-8 rounded-xl bg-[#174B35] flex items-center justify-center text-[#D9B76A]">
            <BookOpen className="w-4 h-4" />
          </div>
          <span className="font-arabic text-lg font-bold text-[#D9B76A]" dir="rtl">
            مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
          </span>
        </div>
        <div className="flex items-center space-x-2">
          <button
            onClick={cycleTheme}
            className="p-2 rounded-xl bg-white/10 text-[#D9B76A] border border-[#D9B76A]/30 flex items-center space-x-1 text-xs font-semibold"
            title={`Mode saat ini: ${theme}. Klik untuk mengganti tema.`}
          >
            {theme === 'light' ? <Sun className="w-4 h-4 text-amber-400" /> : theme === 'brown' ? <Palette className="w-4 h-4 text-amber-600" /> : <Moon className="w-4 h-4 text-indigo-300" />}
            <span className="capitalize text-[11px] hidden sm:inline">{theme}</span>
          </button>
          <button
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            className="p-2 rounded-xl text-white hover:bg-white/10"
            aria-label="Buka Menu"
          >
            {mobileMenuOpen ? <X className="w-5 h-5" /> : <Menu className="w-5 h-5" />}
          </button>
        </div>
      </header>

      {/* Sidebar Gelap Mengikuti Komposisi Archivium */}
      <aside className={`
        ${mobileMenuOpen ? 'block' : 'hidden'} 
        md:flex md:w-64 bg-[#211E19] text-white p-5 flex-col justify-between shrink-0
      `}>
        <div className="space-y-6">
          {/* Logo Arab Saja */}
          <div className="hidden md:flex items-center space-x-3 px-2 pt-2">
            <div className="w-9 h-9 rounded-2xl bg-[#174B35] flex items-center justify-center shadow-sm border border-[#D9B76A]/40">
              <BookOpen className="w-5 h-5 text-[#D9B76A]" />
            </div>
            <div>
              <span className="font-arabic text-xl font-bold text-[#D9B76A]" dir="rtl">
                مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ
              </span>
              <p className="text-[10px] text-gray-400 uppercase font-semibold tracking-wider">Pustakawan</p>
            </div>
          </div>

          {/* Navigasi Utama Pustakawan (Sesuai PRD) */}
          <nav className="space-y-1">
            <button
              onClick={() => { setActiveMenu('dashboard'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'dashboard'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <LayoutDashboard className="w-4 h-4 text-[#D9B76A]" />
              <span>Dashboard</span>
            </button>

            <button
              onClick={() => { setActiveMenu('books'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'books'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <BookMarked className="w-4 h-4 text-[#D9B76A]" />
              <span>Books</span>
            </button>

            <button
              onClick={() => { setActiveMenu('categories'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'categories'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <FolderTree className="w-4 h-4 text-[#D9B76A]" />
              <span>Categories</span>
            </button>

            <button
              onClick={() => { setActiveMenu('members'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'members'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <Users className="w-4 h-4 text-[#D9B76A]" />
              <span>Members</span>
            </button>

            <button
              onClick={() => { setActiveMenu('ddc'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'ddc'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <Binary className="w-4 h-4 text-[#D9B76A]" />
              <span>DDC Management</span>
            </button>

            <button
              onClick={() => { setActiveMenu('activity'); setMobileMenuOpen(false); }}
              className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                activeMenu === 'activity'
                  ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                  : 'text-gray-300 hover:bg-white/5 hover:text-white'
              }`}
            >
              <History className="w-4 h-4 text-[#D9B76A]" />
              <span>Activity History</span>
            </button>

            <div className="pt-4 border-t border-white/10">
              <button
                onClick={() => { setActiveMenu('settings'); setMobileMenuOpen(false); }}
                className={`w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold transition-all ${
                  activeMenu === 'settings'
                    ? 'bg-[#174B35] text-white shadow-sm border border-[#D9B76A]/30'
                    : 'text-gray-300 hover:bg-white/5 hover:text-white'
                }`}
              >
                <Settings className="w-4 h-4 text-[#D9B76A]" />
                <span>Settings</span>
              </button>

              <button
                onClick={() => signOut()}
                className="w-full flex items-center space-x-3 px-3.5 py-2.5 rounded-xl text-xs font-semibold text-red-400 hover:bg-red-950/40 transition-all mt-1"
              >
                <LogOut className="w-4 h-4" />
                <span>Logout</span>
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
              title="Mode Terang"
            >
              <Sun className="w-3 h-3 text-amber-400" />
              <span>Terang</span>
            </button>
            <button
              onClick={() => setTheme('brown')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'brown'
                  ? 'bg-[#594A3B] text-white shadow-xs font-bold'
                  : 'text-gray-400 hover:text-white'
              }`}
              title="Mode Coklat / Classic Paper"
            >
              <Palette className="w-3 h-3 text-amber-600" />
              <span>Coklat</span>
            </button>
            <button
              onClick={() => setTheme('dark')}
              className={`flex-1 py-1 rounded-lg text-[10px] font-semibold flex items-center justify-center space-x-1 transition-all ${
                theme === 'dark'
                  ? 'bg-[#174B35] text-[#D9B76A] shadow-xs font-bold border border-[#D9B76A]/40'
                  : 'text-gray-400 hover:text-white'
              }`}
              title="Mode Gelap"
            >
              <Moon className="w-3 h-3 text-indigo-300" />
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
              <p className="text-xs font-bold text-white truncate">
                {profile?.display_name || 'Pustakawan'}
              </p>
              <p className="text-[10px] text-gray-400 truncate font-mono">{user?.email}</p>
            </div>
          </div>
        </div>
      </aside>

      {/* Konten Utama Area Pustakawan */}
      <main className="flex-1 p-4 md:p-8 overflow-y-auto">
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
      </main>
    </div>
  );
}
