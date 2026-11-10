import React, { useState, useEffect } from 'react';
import { 
  BookMarked, 
  Users, 
  FolderTree, 
  Binary, 
  RefreshCw, 
  TrendingUp, 
  Layers, 
  ArrowUpRight,
  ShieldCheck,
  Activity,
  Printer,
  FileText
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { Book, Category, Profile, BookActivity } from '../../types/database';
import { getSupabaseClient } from '../../lib/supabase';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { LibraryReportModal, ReportTabType } from './LibraryReportModal';
import { DashboardGuide } from './DashboardGuide';

interface DashboardOverviewProps {
  onNavigateToTab: (tab: 'books' | 'categories' | 'members' | 'ddc' | 'activity') => void;
}

export function DashboardOverview({ onNavigateToTab }: DashboardOverviewProps) {
  const supabase = getSupabaseClient();
  const { profile } = useAuth();
  const { t } = useLanguage();

  const [loading, setLoading] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);
  const [reportTab, setReportTab] = useState<ReportTabType>('executive');
  const [activeBooksCount, setActiveBooksCount] = useState(0);
  const [draftBooksCount, setDraftBooksCount] = useState(0);
  const [archivedBooksCount, setArchivedBooksCount] = useState(0);
  const [membersCount, setMembersCount] = useState(0);
  const [categories, setCategories] = useState<Category[]>([]);
  const [categoryDistribution, setCategoryDistribution] = useState<Record<string, number>>({});
  const [ddcStats, setDdcStats] = useState({ unverified: 0, verified: 0, rejected: 0 });
  const [recentActivities, setRecentActivities] = useState<BookActivity[]>([]);

  const loadDashboardData = async () => {
    if (!supabase) return;
    setLoading(true);
    try {
      // 1. Hitung agregasi buku berdasarkan status
      const [pubRes, draftRes, archRes, memRes, catRes, allBooksRes, actRes] = await Promise.all([
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'published').is('deleted_at', null),
        supabase.from('books').select('*', { count: 'exact', head: true }).eq('status', 'draft'),
        supabase.from('books').select('*', { count: 'exact', head: true }).or('status.eq.archived,deleted_at.not.is.null'),
        supabase.from('profiles').select('*', { count: 'exact', head: true }).eq('role', 'member'),
        supabase.from('categories').select('*'),
        supabase.from('books').select('category_id, ddc_status'),
        supabase.from('book_activity').select('*').order('created_at', { ascending: false }).limit(5)
      ]);

      setActiveBooksCount(pubRes.count || 0);
      setDraftBooksCount(draftRes.count || 0);
      setArchivedBooksCount(archRes.count || 0);
      setMembersCount(memRes.count || 0);

      if (catRes.data) {
        setCategories(catRes.data as Category[]);
      }

      // Distribusi kategori & status DDC
      if (allBooksRes.data) {
        const catMap: Record<string, number> = {};
        let unverified = 0;
        let verified = 0;
        let rejected = 0;

        for (const b of allBooksRes.data) {
          if (b.category_id) {
            catMap[b.category_id] = (catMap[b.category_id] || 0) + 1;
          }
          if (b.ddc_status === 'verified') verified++;
          else if (b.ddc_status === 'rejected') rejected++;
          else unverified++;
        }

        setCategoryDistribution(catMap);
        setDdcStats({ unverified, verified, rejected });
      }

      if (actRes.data) {
        setRecentActivities(actRes.data as BookActivity[]);
      }
    } finally {
      setLoading(false);
    }
  };

  const [mobilePanelTab, setMobilePanelTab] = useState<'categories' | 'activity' | 'guide'>('categories');

  useEffect(() => {
    loadDashboardData();
  }, [supabase]);

  return (
    <div className="h-full min-h-0 flex flex-col justify-between gap-2.5 lg:block lg:h-auto lg:space-y-4 overflow-hidden lg:overflow-visible">
      {/* Header Overview Ringkas */}
      <div className="flex flex-wrap items-center justify-between gap-2 bg-white p-2.5 sm:p-3.5 lg:p-4 rounded-2xl border border-[#D9B76A]/20 shadow-2xs shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl font-bold text-[#174B35] font-serif tracking-tight truncate">{t('librarianDashboardTitle')}</h2>
          <p className="text-[10px] sm:text-xs text-[#594A3B] mt-0.5 line-clamp-1">
            {t('librarianDashboardSubtitle')}
          </p>
        </div>

        <div className="flex items-center gap-1.5 sm:gap-2 shrink-0">
          <button
            onClick={() => { setReportTab('executive'); setShowReportModal(true); }}
            className="inline-flex items-center space-x-1.5 py-1.5 px-2.5 sm:px-3 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-[11px] sm:text-xs font-semibold shadow-2xs transition-all cursor-pointer"
            title="Buka pratinjau cetak dan ekspor berkas laporan resmi"
          >
            <Printer className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span>{t('exportReport')}</span>
          </button>

          <button
            onClick={loadDashboardData}
            disabled={loading}
            className="inline-flex items-center space-x-1.5 py-1.5 px-2.5 sm:px-3 rounded-xl bg-[#FAF8F5] border border-[#D9B76A]/30 text-[11px] sm:text-xs font-semibold text-[#174B35] hover:bg-gray-100 shadow-2xs cursor-pointer"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span className="hidden xs:inline">{t('reset')}</span>
          </button>
        </div>
      </div>

      {/* Komponen Dashboard Guide Khusus Pustakawan (Desktop: langsung tampil, Mobile/Tablet: di dalam tab SOP agar tidak perlu scroll) */}
      <div className="hidden lg:block">
        <DashboardGuide />
      </div>

      {/* 4 Kartu Utama Metrik Riil (Compact & High-Density) */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 sm:gap-3 shrink-0">
        <div 
          onClick={() => onNavigateToTab('books')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalBooks')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all shrink-0">
              <BookMarked className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#174B35] mt-0.5 sm:mt-1.5">{activeBooksCount}</p>
          <div className="flex items-center space-x-1 text-[9px] sm:text-[11px] text-[#594A3B] mt-0.5 font-mono truncate">
            <span>{draftBooksCount} Draft</span>
            <span>&bull;</span>
            <span>{archivedBooksCount} Arch</span>
          </div>
        </div>

        <div 
          onClick={() => onNavigateToTab('members')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statTotalMembers')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all shrink-0">
              <Users className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#174B35] mt-0.5 sm:mt-1.5">{membersCount}</p>
          <p className="text-[9px] sm:text-[11px] text-[#594A3B] mt-0.5 flex items-center space-x-1 truncate">
            <ShieldCheck className="w-3 h-3 text-emerald-600 shrink-0" />
            <span>{t('memberRole')}: {t('activeStatus')}</span>
          </p>
        </div>

        <div 
          onClick={() => onNavigateToTab('categories')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statCategories')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all shrink-0">
              <FolderTree className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#174B35] mt-0.5 sm:mt-1.5">{categories.length}</p>
          <p className="text-[9px] sm:text-[11px] text-[#594A3B] mt-0.5 truncate">{t('fieldsOfStudyBadge')}</p>
        </div>

        <div 
          onClick={() => onNavigateToTab('ddc')}
          className="p-2.5 sm:p-3.5 lg:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs hover:shadow-xs transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-[10px] sm:text-xs font-semibold truncate">{t('statDdcVerified')}</span>
            <div className="w-5 h-5 sm:w-6 sm:h-6 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all shrink-0">
              <Binary className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
            </div>
          </div>
          <p className="text-xl sm:text-2xl lg:text-3xl font-bold font-serif text-[#174B35] mt-0.5 sm:mt-1.5">{ddcStats.verified}</p>
          <p className="text-[9px] sm:text-[11px] text-emerald-700 mt-0.5 font-medium truncate">
            {ddcStats.verified} {t('success')}
          </p>
        </div>
      </div>

      {/* Segmented Panel Switcher untuk Mobile & Tablet (< 1024px) */}
      <div className="lg:hidden grid grid-cols-3 gap-1.5 p-1 rounded-2xl bg-white border border-[#D9B76A]/30 shadow-2xs shrink-0">
        <button
          type="button"
          onClick={() => setMobilePanelTab('categories')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobilePanelTab === 'categories'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <FolderTree className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">Kategori</span>
        </button>
        <button
          type="button"
          onClick={() => setMobilePanelTab('activity')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobilePanelTab === 'activity'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <Activity className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">Aktivitas</span>
        </button>
        <button
          type="button"
          onClick={() => setMobilePanelTab('guide')}
          className={`py-1.5 px-2 rounded-xl text-[11px] sm:text-xs font-bold flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mobilePanelTab === 'guide'
              ? 'bg-[#174B35] text-[#D9B76A] shadow-xs'
              : 'text-[#594A3B] hover:bg-[#F5F0E6]'
          }`}
        >
          <ShieldCheck className="w-3.5 h-3.5 shrink-0" />
          <span className="truncate">Panduan SOP</span>
        </button>
      </div>

      {/* Tab SOP Guide Khusus Mobile & Tablet */}
      {mobilePanelTab === 'guide' && (
        <div className="lg:hidden flex-1 min-h-0 overflow-hidden flex flex-col justify-center">
          <DashboardGuide defaultOpen={true} />
        </div>
      )}

      {/* Grid Distribusi Kategori & Status DDC (Proporsional Viewport-Friendly) */}
      <div className={`${mobilePanelTab === 'guide' ? 'hidden lg:grid' : 'grid flex-1 min-h-0'} grid-cols-1 lg:grid-cols-2 gap-3 lg:gap-4`}>
        {/* Distribusi Koleksi Berdasarkan Kategori */}
        <div className={`${mobilePanelTab === 'categories' ? 'flex' : 'hidden lg:flex'} p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs flex-col justify-between min-h-0 overflow-hidden`}>
          <div className="flex flex-col h-full min-h-0">
            <div className="flex items-center justify-between pb-2 border-b border-gray-100 mb-2.5 shrink-0">
              <div className="flex items-center space-x-2">
                <FolderTree className="w-4 h-4 text-[#174B35]" />
                <h3 className="font-bold text-xs sm:text-sm text-[#211E19] font-serif">Distribusi Koleksi per Kategori</h3>
              </div>
              <button
                onClick={() => onNavigateToTab('categories')}
                className="text-xs font-semibold text-[#174B35] hover:underline flex items-center space-x-0.5 cursor-pointer"
              >
                <span>Kelola</span>
                <ArrowUpRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {categories.length === 0 ? (
              <p className="text-xs text-gray-400 py-6 text-center my-auto">Belum ada kategori yang ditambahkan.</p>
            ) : (
              <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-1 gap-2 sm:gap-2.5 content-start flex-1 min-h-0 overflow-hidden">
                {categories.slice(0, 6).map((c) => {
                  const count = categoryDistribution[c.id] || 0;
                  const percentage = activeBooksCount > 0 ? Math.round((count / activeBooksCount) * 100) : 0;
                  return (
                    <div key={c.id} className="space-y-1 p-1.5 sm:p-2 lg:p-0 rounded-xl bg-[#FAF8F5] lg:bg-transparent border border-[#D9B76A]/15 lg:border-0">
                      <div className="flex items-center justify-between text-xs">
                        <span className="font-semibold text-[#211E19] truncate pr-2">{c.name}</span>
                        <span className="text-[#594A3B] shrink-0 font-mono text-[10px] sm:text-[11px]">{count} buku ({percentage}%)</span>
                      </div>
                      <div className="w-full bg-[#F5F0E6] h-1.5 rounded-full overflow-hidden">
                        <div
                          className="bg-[#174B35] h-full rounded-full transition-all duration-500"
                          style={{ width: `${Math.min(100, Math.max(activeBooksCount > 0 ? (count / activeBooksCount) * 100 : 0, 0))}%` }}
                        />
                      </div>
                    </div>
                  );
                })}
              </div>
            )}
          </div>
        </div>

        {/* Status Verifikasi Klasifikasi DDC & Riwayat Audit Terkini */}
        <div className={`${mobilePanelTab === 'activity' ? 'flex' : 'hidden lg:flex'} p-3.5 sm:p-4 lg:p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs flex-col justify-between min-h-0 overflow-hidden`}>
          <div className="flex flex-col h-full min-h-0">
            <div className="flex items-center justify-between pb-2 border-b border-gray-100 mb-2.5 shrink-0">
              <div className="flex items-center space-x-2">
                <Activity className="w-4 h-4 text-[#174B35]" />
                <h3 className="font-bold text-xs sm:text-sm text-[#211E19] font-serif">Riwayat Aktivitas Terakhir</h3>
              </div>
              <button
                onClick={() => onNavigateToTab('activity')}
                className="text-xs font-semibold text-[#174B35] hover:underline flex items-center space-x-0.5 cursor-pointer"
              >
                <span>Selengkapnya</span>
                <ArrowUpRight className="w-3.5 h-3.5" />
              </button>
            </div>

            {recentActivities.length === 0 ? (
              <p className="text-xs text-gray-400 py-6 text-center my-auto">Belum ada aktivitas katalog tercatat.</p>
            ) : (
              <div className="space-y-1.5 sm:space-y-2 flex-1 min-h-0 overflow-hidden">
                {recentActivities.slice(0, 4).map((a) => (
                  <div key={a.id} className="p-2 sm:p-2.5 rounded-xl bg-[#F5F0E6]/50 border border-[#D9B76A]/20 flex items-center justify-between text-xs">
                    <div className="truncate mr-2">
                      <span className="font-bold text-[#174B35] uppercase text-[9px] px-1.5 py-0.5 rounded bg-white mr-1.5 border border-[#D9B76A]/20 inline-block">
                        {a.action}
                      </span>
                      <span className="font-medium text-[#211E19]">{a.summary}</span>
                    </div>
                    <span className="text-[10px] text-gray-400 shrink-0 font-mono">
                      {new Date(a.created_at).toLocaleDateString('id-ID', { day: 'numeric', month: 'short' })}
                    </span>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      </div>

      {/* Modal Laporan Resmi Perpustakaan */}
      <LibraryReportModal
        isOpen={showReportModal}
        onClose={() => setShowReportModal(false)}
        defaultTab={reportTab}
        librarianProfile={profile}
      />
    </div>
  );
}
