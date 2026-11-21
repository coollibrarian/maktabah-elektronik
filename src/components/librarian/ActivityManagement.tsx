import React, { useState, useEffect, useRef } from 'react';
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
  Printer
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { BookActivity } from '../../types/database';
import { BookCoverImage } from '../common/BookCoverImage';
import { LibraryReportModal } from './LibraryReportModal';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { batchResolveBookCoverUrls } from '../../lib/mediaPreloadCache';

export function ActivityManagement() {
  const { profile } = useAuth();
  const { t, language } = useLanguage();
  const [activities, setActivities] = useState<BookActivity[]>([]);
  const [loading, setLoading] = useState(false);
  const [showReportModal, setShowReportModal] = useState(false);
  const [syncing, setSyncing] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [totalCount, setTotalCount] = useState(0);
  const [page, setPage] = useState(1);
  const [actionFilter, setActionFilter] = useState('all');
  const pageSize = 10;
  const hasInitialSyncedRef = useRef(false);
  const loadSeqRef = useRef(0);

  const loadActivities = async () => {
    const requestSeq = ++loadSeqRef.current;
    setLoading(true);
    setErrorMessage(null);
    try {
      // 1. Cek dan sinkronkan aktivitas hanya sekali saat kunjungan pertama (hindari sync berulang tiap ganti halaman/filter)
      if (!hasInitialSyncedRef.current) {
        hasInitialSyncedRef.current = true;
        await catalogService.syncExistingBooksToActivity();
        if (requestSeq !== loadSeqRef.current) return;
      }

      // 2. Ambil aktivitas terkini
      const res = await catalogService.getActivities({
        page,
        pageSize,
        action: actionFilter
      });

      if (requestSeq !== loadSeqRef.current) return;

      if (res.error) {
        setErrorMessage(res.error);
        setActivities([]);
        setTotalCount(0);
      } else {
        const loadedActivities = res.activities || [];
        setActivities(loadedActivities);
        setTotalCount(res.count || 0);
        void batchResolveBookCoverUrls(
          loadedActivities.map((a) => a.book?.cover_path),
          { waitForPixels: false }
        );
      }
    } catch (err) {
      if (requestSeq !== loadSeqRef.current) return;
      setErrorMessage(err instanceof Error ? err.message : (language === 'en' ? 'Failed to load activity logs' : 'Gagal memuat jejak aktivitas'));
    } finally {
      if (requestSeq === loadSeqRef.current) {
        setLoading(false);
      }
    }
  };

  useEffect(() => {
    loadActivities();
  }, [page, actionFilter]);

  const handleManualSync = async () => {
    setSyncing(true);
    setErrorMessage(null);
    try {
      const res = await catalogService.syncExistingBooksToActivity();
      if (res.error) {
        setErrorMessage(res.error);
      }
      await loadActivities();
    } finally {
      setSyncing(false);
    }
  };

  const totalPages = Math.ceil(totalCount / pageSize) || 1;

  const getActionBadge = (action: string) => {
    const act = action.toLowerCase();
    const isEn = language === 'en';
    if (act.includes('create') || act === 'created' || act === 'book_created') {
      return {
        label: isEn ? 'Book Added' : 'Buku Ditambahkan',
        color: 'text-emerald-700 bg-emerald-50 border-emerald-200'
      };
    }
    if (act.includes('update') || act === 'metadata_updated' || act === 'book_updated') {
      return {
        label: isEn ? 'Metadata Updated' : 'Metadata Diperbarui',
        color: 'text-blue-700 bg-blue-50 border-blue-200'
      };
    }
    if (act.includes('archive') || act === 'archived' || act === 'book_archived') {
      return {
        label: isEn ? 'Book Archived' : 'Buku Diarsipkan',
        color: 'text-amber-700 bg-amber-50 border-amber-200'
      };
    }
    if (act.includes('restore') || act === 'restored' || act === 'book_restored') {
      return {
        label: isEn ? 'Book Restored' : 'Buku Dipulihkan',
        color: 'text-teal-700 bg-teal-50 border-teal-200'
      };
    }
    if (act.includes('ddc')) {
      return {
        label: isEn ? 'DDC Audit' : 'Audit DDC',
        color: 'text-purple-700 bg-purple-50 border-purple-200'
      };
    }
    if (act === 'published' || act === 'book_published') {
      return {
        label: isEn ? 'Book Published' : 'Buku Diterbitkan',
        color: 'text-emerald-700 bg-emerald-50 border-emerald-200'
      };
    }
    if (act.includes('delete') || act === 'deleted' || act === 'book_deleted') {
      return {
        label: isEn ? 'Permanently Deleted' : 'Buku Dihapus Permanen',
        color: 'text-red-700 bg-red-50 border-red-200'
      };
    }
    return {
      label: action,
      color: 'text-gray-700 bg-gray-100 border-gray-200'
    };
  };

  return (
    <div className="w-full space-y-4 lg:space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight truncate">{t('librarianActivityTitle')}</h2>
          <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
            {t('librarianActivitySubtitle')}
          </p>
        </div>

        {/* Toolbar & Filter */}
        <div className="flex flex-wrap items-center gap-1.5 sm:gap-2">
          <button
            onClick={() => setShowReportModal(true)}
            className="p-1.5 sm:px-3 sm:py-1.5 rounded-xl border border-[#2EAF90]/25 bg-white text-[#166554] text-[11px] sm:text-xs font-semibold hover:bg-gray-50 flex items-center space-x-1.5 transition-colors cursor-pointer"
            title={language === 'en' ? 'Print or download catalog activity log journal' : 'Cetak atau unduh jurnal log aktivitas katalog'}
          >
            <Printer className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>{t('exportActivityLogBtn')}</span>
          </button>

          <button
            onClick={handleManualSync}
            disabled={syncing || loading}
            className="p-1.5 sm:px-3 sm:py-1.5 rounded-xl border border-[#2EAF90]/25 bg-white text-[#166554] text-[11px] sm:text-xs font-semibold hover:bg-[#FAF7F0] flex items-center space-x-1.5 disabled:opacity-50 transition-colors cursor-pointer"
            title={language === 'en' ? 'Reload and synchronize history' : 'Muat ulang dan sinkronkan riwayat'}
          >
            <RefreshCw className={`w-3.5 h-3.5 ${syncing || loading ? 'animate-spin' : ''}`} />
            <span className="hidden sm:inline">{t('syncBtn')}</span>
          </button>

          <div className="flex items-center space-x-1.5 bg-white border border-[#2EAF90]/25 p-1 sm:p-1.5 rounded-xl text-[11px] sm:text-xs font-semibold">
            <Filter className="w-3.5 h-3.5 text-gray-400 ml-1" />
            <select
              value={actionFilter}
              onChange={(e) => {
                setActionFilter(e.target.value);
                setPage(1);
              }}
              className="bg-transparent text-[#166554] font-semibold text-[11px] sm:text-xs focus:outline-none pr-1 cursor-pointer"
            >
              <option value="all">{t('allActionTypes')}</option>
              <option value="book_created">{language === 'en' ? 'Book Added (book_created)' : 'Buku Ditambahkan (book_created)'}</option>
              <option value="book_updated">{language === 'en' ? 'Metadata Updated (book_updated)' : 'Metadata Diperbarui (book_updated)'}</option>
              <option value="book_archived">{language === 'en' ? 'Book Archived (book_archived)' : 'Buku Diarsipkan (book_archived)'}</option>
              <option value="book_restored">{language === 'en' ? 'Book Restored (book_restored)' : 'Buku Dipulihkan (book_restored)'}</option>
              <option value="ddc_verified">{language === 'en' ? 'DDC Verified (ddc_verified)' : 'Audit DDC (ddc_verified)'}</option>
            </select>
          </div>
        </div>
      </div>

      {errorMessage && (
        <div className="p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-3 shrink-0">
          <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
          <div className="space-y-1">
            <p className="font-bold">{t('error')}: {errorMessage}</p>
          </div>
        </div>
      )}

      <div className="bg-white rounded-2xl border border-[#2EAF90]/20 overflow-hidden p-3 sm:p-5 lg:p-6 space-y-4">
        <div className="flex items-center justify-between pb-2.5 lg:pb-3 border-b border-gray-100 shrink-0">
          <span className="text-xs font-bold text-[#166554] flex items-center space-x-2 tabular-nums">
            <Activity className="w-4 h-4 text-[#2EAF90]" />
            <span>{t('eventLogsTitle')} ({totalCount} {t('eventRecords')})</span>
          </span>
          <span className="text-[11px] sm:text-xs text-gray-500 font-mono tabular-nums">
            {t('pageOf')} {page} {t('ofPage')} {totalPages}
          </span>
        </div>

        {loading ? (
          <div className="flex-1 flex flex-col items-center justify-center py-8 text-center text-gray-500">
            <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
            <span className="text-xs">
              {language === 'en' ? 'Loading audit trail from book_activity table...' : 'Memuat jejak audit dari tabel book_activity...'}
            </span>
          </div>
        ) : activities.length === 0 ? (
          <div className="flex-1 flex flex-col items-center justify-center py-8 text-center text-[#2E5244]">
            <History className="w-10 h-10 text-[#2EAF90] mx-auto mb-2 opacity-80" />
            <p className="font-bold text-sm text-[#0D3222]">{t('noActivitiesFound')}</p>
            <button
              onClick={handleManualSync}
              className="mt-3 px-4 py-1.5 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-colors cursor-pointer"
            >
              {t('syncBtn')}
            </button>
          </div>
        ) : (
          <div className="space-y-2.5 pr-0.5">
            {activities.map((a) => {
              const badge = getActionBadge(a.action);
              return (
                <div 
                  key={a.id} 
                  className="p-3 sm:p-4 rounded-xl bg-[#FAF7F0]/40 border border-[#2EAF90]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-2 sm:gap-3 hover:bg-[#FAF7F0]/70 transition-colors"
                >
                  <div className="flex items-start space-x-3.5">
                    {/* Thumbnail Buku atau Icon */}
                    {a.book?.cover_path ? (
                      <div className="w-10 h-14 shrink-0 rounded-md overflow-hidden border border-[#2EAF90]/25">
                        <BookCoverImage
                          coverPath={a.book.cover_path}
                          alt={a.book.title || 'Cover'}
                          containerClassName="w-full h-full bg-[#FAF7F0] flex items-center justify-center"
                          fallbackIconClassName="w-4 h-4 text-[#2EAF90]"
                        />
                      </div>
                    ) : (
                      <div className="w-9 h-9 rounded-xl bg-[#166554] text-[#2EAF90] flex items-center justify-center shrink-0 mt-0.5">
                        <Activity className="w-4 h-4" />
                      </div>
                    )}

                    <div className="space-y-1">
                      <div className="flex flex-wrap items-center gap-2">
                        <span className={`px-2 py-0.5 rounded-md text-[10px] font-bold uppercase border tracking-wide ${badge.color}`}>
                          {badge.label}
                        </span>
                        <span className="text-xs font-bold text-[#0D3222]">
                          {a.summary || '-'}
                        </span>
                      </div>

                      {/* Info Buku & Aktor */}
                      <div className="flex flex-wrap items-center gap-x-3 gap-y-1 text-[11px] text-[#2E5244]">
                        {a.book && (
                          <span className="flex items-center space-x-1 font-medium">
                            <BookMarked className="w-3 h-3 text-[#2EAF90]" />
                            <span>{t('bookColTitle')}: <strong className="text-[#166554]">{a.book.title}</strong></span>
                            {a.book.author && <span className="text-gray-400">({a.book.author})</span>}
                          </span>
                        )}

                        {a.actor && (
                          <span className="flex items-center space-x-1 text-gray-500">
                            <User className="w-3 h-3 text-gray-400" />
                            <span>{t('actorLabel')}: {a.actor.display_name || a.actor.email || t('librarianRole')}</span>
                          </span>
                        )}
                      </div>
                    </div>
                  </div>

                  <div className="flex items-center space-x-1.5 text-[11px] text-[#2E5244] shrink-0 font-medium tabular-nums self-end sm:self-center bg-white px-2.5 py-1 rounded-lg border border-gray-100">
                    <Calendar className="w-3.5 h-3.5 text-gray-400" />
                    <span>
                      {new Date(a.created_at).toLocaleString(language === 'en' ? 'en-US' : 'id-ID', { 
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
              {t('showingRecords')} {activities.length} {t('ofRecords')} {totalCount} {t('activityRecords')}
            </span>
            <div className="flex items-center space-x-2">
              <button
                disabled={page <= 1 || loading}
                onClick={() => setPage(prev => Math.max(1, prev - 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 text-[#2E5244] disabled:opacity-40 hover:bg-gray-50 flex items-center space-x-1 cursor-pointer"
              >
                <ChevronLeft className="w-4 h-4" />
                <span>{t('previousPage')}</span>
              </button>
              <span className="font-semibold px-2">{page}</span>
              <button
                disabled={page >= totalPages || loading}
                onClick={() => setPage(prev => Math.min(totalPages, prev + 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 text-[#2E5244] disabled:opacity-40 hover:bg-gray-50 flex items-center space-x-1 cursor-pointer"
              >
                <span>{t('nextPage')}</span>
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
