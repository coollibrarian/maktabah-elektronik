import React, { useState, useEffect } from 'react';
import { 
  History, 
  Activity, 
  Calendar, 
  Loader2, 
  Filter, 
  ChevronLeft, 
  ChevronRight,
  BookMarked,
  User,
  AlertCircle,
  RefreshCw,
  CheckCircle2,
  Tag,
  Printer,
  Download
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { BookActivity } from '../../types/database';
import { BookCoverImage } from '../common/BookCoverImage';
import { LibraryReportModal } from './LibraryReportModal';
import { useAuth } from '../../contexts/AuthContext';

export function ActivityManagement() {
  const { profile } = useAuth();
  const [activities, setActivities] = useState<BookActivity[]>([]);
  const [loading, setLoading] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);
  const [syncing, setSyncing] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [totalCount, setTotalCount] = useState(0);
  const [page, setPage] = useState(1);
  const [actionFilter, setActionFilter] = useState('all');
  const pageSize = 10;

  const loadActivities = async () => {
    setLoading(true);
    setErrorMessage(null);
    try {
      // 1. Cek dan sinkronkan aktivitas jika masih kosong
      await catalogService.syncExistingBooksToActivity();

      // 2. Ambil aktivitas terkini
      const res = await catalogService.getActivities({
        page,
        pageSize,
        action: actionFilter
      });

      if (res.error) {
        setErrorMessage(res.error);
        setActivities([]);
        setTotalCount(0);
      } else {
        setActivities(res.activities || []);
        setTotalCount(res.count || 0);
      }
    } catch (err) {
      setErrorMessage(err instanceof Error ? err.message : 'Gagal memuat jejak aktivitas');
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadActivities();
  }, [page, actionFilter]);

  const handleManualSync = async () => {
    setSyncing(true);
    try {
      const res = await catalogService.syncExistingBooksToActivity();
      await loadActivities();
    } finally {
      setSyncing(false);
    }
  };

  const totalPages = Math.ceil(totalCount / pageSize) || 1;

  const getActionBadge = (action: string) => {
    const act = action.toLowerCase();
    if (act.includes('create') || act === 'created' || act === 'book_created') {
      return {
        label: 'Buku Ditambahkan',
        color: 'text-emerald-700 bg-emerald-50 border-emerald-200'
      };
    }
    if (act.includes('update') || act === 'metadata_updated' || act === 'book_updated') {
      return {
        label: 'Metadata Diperbarui',
        color: 'text-blue-700 bg-blue-50 border-blue-200'
      };
    }
    if (act.includes('archive') || act === 'archived' || act === 'book_archived') {
      return {
        label: 'Buku Diarsipkan',
        color: 'text-amber-700 bg-amber-50 border-amber-200'
      };
    }
    if (act.includes('restore') || act === 'restored' || act === 'book_restored') {
      return {
        label: 'Buku Dipulihkan',
        color: 'text-teal-700 bg-teal-50 border-teal-200'
      };
    }
    if (act.includes('ddc')) {
      return {
        label: 'Audit DDC',
        color: 'text-purple-700 bg-purple-50 border-purple-200'
      };
    }
    if (act === 'published' || act === 'book_published') {
      return {
        label: 'Buku Diterbitkan',
        color: 'text-emerald-700 bg-emerald-50 border-emerald-200'
      };
    }
    if (act.includes('delete') || act === 'deleted' || act === 'book_deleted') {
      return {
        label: 'Buku Dihapus Permanen',
        color: 'text-red-700 bg-red-50 border-red-200'
      };
    }
    return {
      label: action,
      color: 'text-stone-700 bg-stone-100 border-stone-200'
    };
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-[#174B35] tracking-tight">Riwayat Aktivitas &amp; Audit Katalog</h2>
          <p className="text-xs text-[#594A3B] mt-1">
            Catatan peristiwa append-only dari penambahan naskah, pembaruan metadata, dan status katalog.
          </p>
        </div>

        {/* Toolbar & Filter */}
        <div className="flex flex-wrap items-center gap-2">
          <button
            onClick={() => setShowReportModal(true)}
            className="p-2 sm:px-3 sm:py-1.5 rounded-xl border border-[#D9B76A]/30 bg-white text-[#174B35] text-xs font-semibold hover:bg-gray-50 flex items-center space-x-1.5 transition-colors shadow-sm"
            title="Cetak atau unduh jurnal log aktivitas katalog"
          >
            <Printer className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span>Ekspor / Cetak Log</span>
          </button>

          <button
            onClick={handleManualSync}
            disabled={syncing || loading}
            className="p-2 sm:px-3 sm:py-1.5 rounded-xl border border-[#D9B76A]/30 bg-white text-[#174B35] text-xs font-semibold hover:bg-[#F5F0E6] flex items-center space-x-1.5 disabled:opacity-50 transition-colors shadow-sm"
            title="Muat ulang dan sinkronkan riwayat"
          >
            <RefreshCw className={`w-3.5 h-3.5 ${syncing || loading ? 'animate-spin' : ''}`} />
            <span className="hidden sm:inline">Sinkronkan</span>
          </button>

          <div className="flex items-center space-x-2 bg-white border border-[#D9B76A]/30 p-1.5 rounded-xl text-xs font-semibold shadow-sm">
            <Filter className="w-3.5 h-3.5 text-gray-400 ml-1.5" />
            <select
              value={actionFilter}
              onChange={(e) => {
                setActionFilter(e.target.value);
                setPage(1);
              }}
              className="bg-transparent text-[#174B35] font-semibold text-xs focus:outline-none pr-2 cursor-pointer"
            >
              <option value="all">Semua Jenis Aksi</option>
              <option value="book_created">Buku Ditambahkan</option>
              <option value="book_updated">Metadata Diperbarui</option>
              <option value="book_archived">Buku Diarsipkan</option>
              <option value="book_restored">Buku Dipulihkan</option>
              <option value="ddc_verified">Klasifikasi DDC</option>
            </select>
          </div>
        </div>
      </div>

      {errorMessage && (
        <div className="p-4 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-3">
          <AlertCircle className="w-5 h-5 shrink-0 mt-0.5 text-red-600" />
          <div className="space-y-1">
            <p className="font-bold">Gagal memuat riwayat aktivitas:</p>
            <p>{errorMessage}</p>
            <p className="text-[11px] text-red-600">
              Jika tabel <code className="font-mono">book_activity</code> belum terkonfigurasi RLS, pastikan policy SELECT &amp; INSERT untuk role pustakawan telah terpasang.
            </p>
            <button
              onClick={loadActivities}
              className="mt-2 px-3 py-1 bg-red-600 text-white rounded-lg font-semibold hover:bg-red-700"
            >
              Coba Lagi
            </button>
          </div>
        </div>
      )}

      <div className="bg-white rounded-3xl border border-[#D9B76A]/20 shadow-sm overflow-hidden p-6 space-y-4">
        <div className="flex items-center justify-between pb-3 border-b border-gray-100">
          <span className="text-xs font-bold text-[#174B35] flex items-center space-x-2">
            <Activity className="w-4 h-4 text-[#D9B76A]" />
            <span>Jejak Peristiwa ({totalCount} Catatan)</span>
          </span>
          <span className="text-xs text-gray-500 font-mono">
            Halaman {page} dari {totalPages}
          </span>
        </div>

        {loading ? (
          <div className="py-12 text-center text-gray-500">
            <Loader2 className="w-7 h-7 animate-spin mx-auto text-[#174B35] mb-2" />
            <span className="text-xs">Memuat jejak audit dari tabel book_activity...</span>
          </div>
        ) : activities.length === 0 ? (
          <div className="py-12 text-center text-[#594A3B]">
            <History className="w-12 h-12 text-[#D9B76A] mx-auto mb-2 opacity-80" />
            <p className="font-bold text-sm text-[#211E19]">Belum ada aktivitas katalog tercatat untuk filter ini.</p>
            <p className="text-xs text-gray-400 mt-1 max-w-md mx-auto">
              Setiap kali buku ditambahkan, diedit, diarsipkan, atau dipulihkan, log peristiwa akan otomatis tercatat di sini.
            </p>
            <button
              onClick={handleManualSync}
              className="mt-4 px-4 py-2 rounded-xl bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123828] transition-colors"
            >
              Sinkronkan Data Buku Terdaftar Sekarang
            </button>
          </div>
        ) : (
          <div className="space-y-3">
            {activities.map((a) => {
              const badge = getActionBadge(a.action);
              return (
                <div 
                  key={a.id} 
                  className="p-4 rounded-2xl bg-[#F5F0E6]/30 border border-[#D9B76A]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-[#F5F0E6]/60 transition-all"
                >
                  <div className="flex items-start space-x-3.5">
                    {/* Thumbnail Buku atau Icon */}
                    {a.book?.cover_path ? (
                      <div className="w-10 h-14 shrink-0 shadow-sm rounded-md overflow-hidden border border-[#D9B76A]/30">
                        <BookCoverImage
                          coverPath={a.book.cover_path}
                          alt={a.book.title || 'Sampul'}
                          containerClassName="w-full h-full bg-[#FAF7F2] flex items-center justify-center"
                          fallbackIconClassName="w-4 h-4 text-[#D9B76A]"
                        />
                      </div>
                    ) : (
                      <div className="w-9 h-9 rounded-xl bg-[#174B35] text-[#D9B76A] flex items-center justify-center shrink-0 mt-0.5 shadow-sm">
                        <Activity className="w-4 h-4" />
                      </div>
                    )}

                    <div className="space-y-1">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className={`px-2.5 py-0.5 rounded-full text-[10px] font-bold uppercase border tracking-wide ${badge.color}`}>
                          {badge.label}
                        </span>
                        <span className="text-xs font-bold text-[#211E19]">
                          {a.summary || 'Aktivitas pada katalog buku'}
                        </span>
                      </div>

                      {/* Info Buku & Aktor */}
                      <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-[11px] text-[#594A3B]">
                        {a.book && (
                          <span className="flex items-center space-x-1 font-medium">
                            <BookMarked className="w-3 h-3 text-[#D9B76A]" />
                            <span>Buku: <strong className="text-[#174B35]">{a.book.title}</strong></span>
                            {a.book.author && <span className="text-gray-400">oleh {a.book.author}</span>}
                          </span>
                        )}

                        {a.actor && (
                          <span className="flex items-center space-x-1 text-gray-500">
                            <User className="w-3 h-3 text-gray-400" />
                            <span>Oleh: {a.actor.display_name || a.actor.email || 'Pustakawan'}</span>
                          </span>
                        )}
                      </div>

                      {/* Changed Fields */}
                      {a.changed_fields && Object.keys(a.changed_fields).length > 0 && (
                        <div className="text-[10px] text-stone-500 font-mono bg-white/70 px-2 py-0.5 rounded border border-gray-200 inline-block">
                          Kolom terdampak: {Object.keys(a.changed_fields).slice(0, 5).join(', ')}
                        </div>
                      )}
                    </div>
                  </div>

                  <div className="flex items-center space-x-1.5 text-[11px] text-[#594A3B] shrink-0 font-medium self-end sm:self-center bg-white/60 px-2.5 py-1 rounded-lg border border-gray-100">
                    <Calendar className="w-3.5 h-3.5 text-gray-400" />
                    <span>
                      {new Date(a.created_at).toLocaleString('id-ID', { 
                        day: 'numeric', 
                        month: 'short', 
                        year: 'numeric', 
                        hour: '2-digit', 
                        minute: '2-digit' 
                      })}
                    </span>
                  </div>
                </div>
              );
            })}
          </div>
        )}

        {/* Pagination Toolbar */}
        {totalCount > pageSize && (
          <div className="flex items-center justify-between pt-4 border-t border-gray-100 text-xs">
            <span className="text-gray-500">
              Menampilkan {activities.length} dari {totalCount} aktivitas
            </span>
            <div className="flex items-center space-x-2">
              <button
                disabled={page <= 1 || loading}
                onClick={() => setPage(prev => Math.max(1, prev - 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 text-[#594A3B] disabled:opacity-40 hover:bg-gray-50 flex items-center space-x-1"
              >
                <ChevronLeft className="w-4 h-4" />
                <span>Sebelumnya</span>
              </button>
              <span className="font-semibold px-2">{page}</span>
              <button
                disabled={page >= totalPages || loading}
                onClick={() => setPage(prev => Math.min(totalPages, prev + 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 text-[#594A3B] disabled:opacity-40 hover:bg-gray-50 flex items-center space-x-1"
              >
                <span>Berikutnya</span>
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          </div>
        )}
      </div>

      {/* Modal Laporan Resmi & Ekspor Aktivitas */}
      <LibraryReportModal
        isOpen={showReportModal}
        onClose={() => setShowReportModal(false)}
        defaultTab="activities"
        librarianProfile={profile}
      />
    </div>
  );
}
