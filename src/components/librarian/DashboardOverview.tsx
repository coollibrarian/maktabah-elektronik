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
import { LibraryReportModal, ReportTabType } from './LibraryReportModal';

interface DashboardOverviewProps {
  onNavigateToTab: (tab: 'books' | 'categories' | 'members' | 'ddc' | 'activity') => void;
}

export function DashboardOverview({ onNavigateToTab }: DashboardOverviewProps) {
  const supabase = getSupabaseClient();
  const { profile } = useAuth();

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

  useEffect(() => {
    loadDashboardData();
  }, [supabase]);

  return (
    <div className="space-y-6">
      {/* Header Overview */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Dashboard Ringkasan Pustakawan</h2>
          <p className="text-xs text-[#594A3B] mt-1">
            Pantau metrik koleksi naskah, klasifikasi DDC, dan pertumbuhan anggota berbasis data aktual PostgreSQL.
          </p>
        </div>

        <div className="flex flex-wrap items-center gap-2 self-start sm:self-auto">
          <button
            onClick={() => { setReportTab('executive'); setShowReportModal(true); }}
            className="inline-flex items-center space-x-2 py-2 px-3.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold shadow-sm transition-all"
            title="Buka pratinjau cetak dan ekspor berkas laporan resmi"
          >
            <Printer className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span>Cetak & Ekspor Laporan</span>
          </button>

          <button
            onClick={loadDashboardData}
            disabled={loading}
            className="inline-flex items-center space-x-2 py-2 px-3.5 rounded-xl bg-white border border-[#D9B76A]/20 text-xs font-semibold text-[#174B35] hover:bg-gray-50 shadow-2xs"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${loading ? 'animate-spin' : ''}`} />
            <span>Segarkan Statistik</span>
          </button>
        </div>
      </div>

      {/* 4 Kartu Utama Metrik Riil */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-4">
        <div 
          onClick={() => onNavigateToTab('books')}
          className="p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-sm hover:shadow-md transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-xs font-semibold">Buku Terbit (Aktif)</span>
            <div className="w-7 h-7 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all">
              <BookMarked className="w-4 h-4" />
            </div>
          </div>
          <p className="text-3xl font-bold text-[#174B35] mt-2">{activeBooksCount}</p>
          <div className="flex items-center space-x-1.5 text-[11px] text-[#594A3B] mt-2">
            <span>{draftBooksCount} Draft</span>
            <span>&bull;</span>
            <span>{archivedBooksCount} Diarsipkan</span>
          </div>
        </div>

        <div 
          onClick={() => onNavigateToTab('members')}
          className="p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-sm hover:shadow-md transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-xs font-semibold">Total Pemustaka</span>
            <div className="w-7 h-7 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all">
              <Users className="w-4 h-4" />
            </div>
          </div>
          <p className="text-3xl font-bold text-[#174B35] mt-2">{membersCount}</p>
          <p className="text-[11px] text-[#594A3B] mt-2 flex items-center space-x-1">
            <ShieldCheck className="w-3.5 h-3.5 text-emerald-600" />
            <span>Role: Member Terverifikasi</span>
          </p>
        </div>

        <div 
          onClick={() => onNavigateToTab('categories')}
          className="p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-sm hover:shadow-md transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-xs font-semibold">Kategori Terdaftar</span>
            <div className="w-7 h-7 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all">
              <FolderTree className="w-4 h-4" />
            </div>
          </div>
          <p className="text-3xl font-bold text-[#174B35] mt-2">{categories.length}</p>
          <p className="text-[11px] text-[#594A3B] mt-2">Taksonomi Subjek Koleksi</p>
        </div>

        <div 
          onClick={() => onNavigateToTab('ddc')}
          className="p-5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-sm hover:shadow-md transition-all cursor-pointer group"
        >
          <div className="flex items-center justify-between text-[#594A3B]">
            <span className="text-xs font-semibold">Antrean DDC</span>
            <div className="w-7 h-7 rounded-lg bg-[#174B35]/10 flex items-center justify-center text-[#174B35] group-hover:bg-[#174B35] group-hover:text-white transition-all">
              <Binary className="w-4 h-4" />
            </div>
          </div>
          <p className="text-3xl font-bold text-amber-700 mt-2">{ddcStats.unverified}</p>
          <p className="text-[11px] text-emerald-700 mt-2 font-medium">
            {ddcStats.verified} Terverifikasi Otoritatif
          </p>
        </div>
      </div>

      {/* Grid Distribusi Kategori & Status DDC */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Distribusi Koleksi Berdasarkan Kategori */}
        <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm space-y-4">
          <div className="flex items-center justify-between pb-2 border-b border-gray-100">
            <div className="flex items-center space-x-2">
              <FolderTree className="w-4 h-4 text-[#174B35]" />
              <h3 className="font-bold text-sm text-[#211E19]">Distribusi Koleksi per Kategori</h3>
            </div>
            <button
              onClick={() => onNavigateToTab('categories')}
              className="text-xs font-semibold text-[#174B35] hover:underline flex items-center space-x-0.5"
            >
              <span>Kelola</span>
              <ArrowUpRight className="w-3.5 h-3.5" />
            </button>
          </div>

          {categories.length === 0 ? (
            <p className="text-xs text-gray-400 py-6 text-center">Belum ada kategori yang ditambahkan.</p>
          ) : (
            <div className="space-y-3">
              {categories.map((c) => {
                const count = categoryDistribution[c.id] || 0;
                const percentage = activeBooksCount > 0 ? Math.round((count / activeBooksCount) * 100) : 0;
                return (
                  <div key={c.id} className="space-y-1">
                    <div className="flex items-center justify-between text-xs">
                      <span className="font-semibold text-[#211E19]">{c.name}</span>
                      <span className="text-[#594A3B]">{count} buku ({percentage}%)</span>
                    </div>
                    <div className="w-full bg-[#F5F0E6] h-2 rounded-full overflow-hidden">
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

        {/* Status Verifikasi Klasifikasi DDC & Riwayat Audit Terkini */}
        <div className="p-6 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm space-y-4">
          <div className="flex items-center justify-between pb-2 border-b border-gray-100">
            <div className="flex items-center space-x-2">
              <Activity className="w-4 h-4 text-[#174B35]" />
              <h3 className="font-bold text-sm text-[#211E19]">Riwayat Aktivitas Terakhir</h3>
            </div>
            <button
              onClick={() => onNavigateToTab('activity')}
              className="text-xs font-semibold text-[#174B35] hover:underline flex items-center space-x-0.5"
            >
              <span>Selengkapnya</span>
              <ArrowUpRight className="w-3.5 h-3.5" />
            </button>
          </div>

          {recentActivities.length === 0 ? (
            <p className="text-xs text-gray-400 py-6 text-center">Belum ada aktivitas katalog tercatat.</p>
          ) : (
            <div className="space-y-3">
              {recentActivities.map((a) => (
                <div key={a.id} className="p-3 rounded-xl bg-[#F5F0E6]/50 border border-[#D9B76A]/20 flex items-center justify-between text-xs">
                  <div>
                    <span className="font-bold text-[#174B35] uppercase text-[10px] px-1.5 py-0.5 rounded bg-white mr-2 border border-[#D9B76A]/20">
                      {a.action}
                    </span>
                    <span className="font-medium text-[#211E19]">{a.summary}</span>
                  </div>
                  <span className="text-[10px] text-gray-400 shrink-0 ml-2">
                    {new Date(a.created_at).toLocaleDateString('id-ID', { day: 'numeric', month: 'short' })}
                  </span>
                </div>
              ))}
            </div>
          )}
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
