import React, { useState, useEffect, useRef } from 'react';
import { 
  Users, 
  Search, 
  Clock,
  Loader2, 
  Calendar, 
  ChevronLeft, 
  ChevronRight, 
  Plus, 
  Edit, 
  Trash2, 
  X, 
  AlertCircle, 
  CheckCircle2, 
  Mail, 
  Lock, 
  UserPlus, 
  ShieldCheck,
  CreditCard
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { Profile } from '../../types/database';
import { UserAvatar } from '../common/UserAvatar';
import { validateEmail, validatePassword } from '../../lib/auth-validation';
import { MemberCardModal } from '../common/MemberCardModal';
import { formatMemberNumber } from '../../services/memberCardService';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { getSupabaseClient } from '../../lib/supabase';
import { batchResolveAvatarUrls, invalidateAvatarUrl } from '../../lib/mediaPreloadCache';
import {
  getLibrarianMembersWarmupSnapshot,
  invalidateMembersPrefetchCache,
  waitForActiveWarmup
} from '../../services/sessionWarmupService';
import {
  getPresenceSnapshot,
  PresenceSnapshot,
  resolveMemberActivityStatus,
  subscribeToOnlinePresence
} from '../../services/memberPresenceService';
import {
  MAKTABAH_MASTERY_TIERS,
  MasteryTier,
  readingStreakService
} from '../../services/readingStreakService';

export function MemberManagement() {
  const { user } = useAuth();
  const { t, isIndonesian } = useLanguage();
  const initialWarmup = getLibrarianMembersWarmupSnapshot(user?.id);
  const [members, setMembers] = useState<Profile[]>(() => initialWarmup?.members || []);
  const [loading, setLoading] = useState(() => !(initialWarmup && initialWarmup.members.length > 0));
  const [searchQuery, setSearchQuery] = useState('');
  const [debouncedSearchQuery, setDebouncedSearchQuery] = useState('');
  const [page, setPage] = useState(1);
  const [totalCount, setTotalCount] = useState(() => initialWarmup?.totalCount || 0);
  const pageSize = 12;
  const hasConsumedWarmupRef = useRef(false);
  const loadSeqRef = useRef(0);

  useEffect(() => {
    const trimmed = searchQuery.trim();
    if (!trimmed) {
      setDebouncedSearchQuery('');
      return;
    }
    const timer = window.setTimeout(() => {
      setDebouncedSearchQuery(searchQuery);
    }, 250);
    return () => window.clearTimeout(timer);
  }, [searchQuery]);

  // Notifikasi status
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

  // Modal State: Tambah Pemustaka Baru
  const [showAddModal, setShowAddModal] = useState(false);
  const [addFormData, setAddFormData] = useState({
    fullName: '',
    email: '',
    password: '',
    confirmPassword: ''
  });
  const [addSubmitting, setAddSubmitting] = useState(false);
  const [addError, setAddError] = useState<string | null>(null);

  // Modal State: Edit Pemustaka
  const [editingMember, setEditingMember] = useState<Profile | null>(null);
  const [editDisplayName, setEditDisplayName] = useState('');
  const [editSubmitting, setEditSubmitting] = useState(false);
  const [editError, setEditError] = useState<string | null>(null);

  // Modal State: Detail Pemustaka & Rank Peringkat Aktual
  const [viewingMember, setViewingMember] = useState<Profile | null>(null);
  const [viewingMemberRank, setViewingMemberRank] = useState<{
    loading: boolean;
    tier: MasteryTier;
    currentStreak: number;
  }>({
    loading: false,
    tier: MAKTABAH_MASTERY_TIERS[0],
    currentStreak: 0
  });

  // Modal State: Konfirmasi Hapus Pemustaka
  const [deletingMember, setDeletingMember] = useState<Profile | null>(null);
  const [deleteSubmitting, setDeleteSubmitting] = useState(false);

  // Modal State: Cetak Kartu Anggota
  const [cardModalMember, setCardModalMember] = useState<Profile | null>(null);

  // State Kehadiran Real-Time (Online Presence & Last Seen Tick)
  const [presenceSnapshot, setPresenceSnapshot] = useState<PresenceSnapshot>(() => getPresenceSnapshot());
  const [nowTick, setNowTick] = useState<Date>(() => new Date());

  const loadMembers = async (forceFresh = false) => {
    const requestSeq = ++loadSeqRef.current;
    const isDefaultQuery = page === 1 && !debouncedSearchQuery.trim();
    if (isDefaultQuery && !forceFresh && !hasConsumedWarmupRef.current && user?.id) {
      if (members.length === 0) {
        setLoading(true);
      }
      await waitForActiveWarmup(user.id, 'librarian');
      if (requestSeq !== loadSeqRef.current) return;
      const warmSnap = getLibrarianMembersWarmupSnapshot(user.id);
      if (warmSnap && warmSnap.members.length > 0) {
        hasConsumedWarmupRef.current = true;
        setMembers(warmSnap.members);
        setTotalCount(warmSnap.totalCount);
        setLoading(false);
        return;
      }
    }

    setLoading(true);
    try {
      const res = await catalogService.getMembers({
        page,
        pageSize,
        searchQuery: debouncedSearchQuery
      });
      if (requestSeq !== loadSeqRef.current) return;
      if (res.members) {
        setMembers(res.members);
        setTotalCount(res.count);
        void batchResolveAvatarUrls(
          res.members.map((m) => m.avatar_path),
          { waitForPixels: false }
        );
      } else if (res.error) {
        setNotification({ type: 'error', message: res.error });
      }
    } finally {
      if (requestSeq === loadSeqRef.current) {
        setLoading(false);
      }
    }
  };

  useEffect(() => {
    loadMembers();
  }, [page, debouncedSearchQuery]);

  // Ambil peringkat Maratib Al-Qurra' anggota saat modal Detail Profil dibuka
  useEffect(() => {
    if (!viewingMember?.id) {
      setViewingMemberRank({
        loading: false,
        tier: MAKTABAH_MASTERY_TIERS[0],
        currentStreak: 0
      });
      return;
    }

    let isCancelled = false;
    setViewingMemberRank({
      loading: true,
      tier: MAKTABAH_MASTERY_TIERS[0],
      currentStreak: 0
    });

    readingStreakService
      .fetchMemberRankFromSupabase(viewingMember.id)
      .then((res) => {
        if (!isCancelled) {
          setViewingMemberRank({
            loading: false,
            tier: res.tier,
            currentStreak: res.currentStreak
          });
        }
      })
      .catch(() => {
        if (!isCancelled) {
          setViewingMemberRank({
            loading: false,
            tier: MAKTABAH_MASTERY_TIERS[0],
            currentStreak: 0
          });
        }
      });

    return () => {
      isCancelled = true;
    };
  }, [viewingMember?.id]);

  // Berlangganan status Realtime Presence + sinkronisasi perubahan kolom last_seen_at pada profiles
  useEffect(() => {
    const unsubscribePresence = subscribeToOnlinePresence((snapshot) => {
      setPresenceSnapshot(snapshot);
      setNowTick(new Date());
    });

    const relativeTickTimer = setInterval(() => {
      setNowTick(new Date());
    }, 30_000);

    const supabase = getSupabaseClient();
    const profileChannel = supabase
      ? supabase
          .channel('maktabah:directory_profiles_updates')
          .on(
            'postgres_changes',
            { event: 'UPDATE', schema: 'public', table: 'profiles' },
            (payload) => {
              const updated = payload.new as Partial<Profile> | undefined;
              if (!updated?.id) return;

              setMembers((prev) =>
                prev.map((member) => (member.id === updated.id ? { ...member, ...updated } : member))
              );
              setViewingMember((prev) =>
                prev && prev.id === updated.id ? { ...prev, ...updated } : prev
              );
              setNowTick(new Date());
            }
          )
          .subscribe()
      : null;

    return () => {
      unsubscribePresence();
      clearInterval(relativeTickTimer);
      if (supabase && profileChannel) {
        void supabase.removeChannel(profileChannel);
      }
    };
  }, []);

  const renderMemberPresenceStatus = (member: Profile, variant: 'card' | 'table' | 'modal') => {
    const status = resolveMemberActivityStatus({
      memberId: member.id,
      lastSeenAt: member.last_seen_at,
      onlineUserIds: presenceSnapshot.onlineUserIds,
      recentlyDisconnectedAt: presenceSnapshot.recentlyDisconnectedAt,
      now: nowTick,
      isIndonesian
    });

    if (status.kind === 'online') {
      return (
        <span
          className={`inline-flex items-center space-x-1.5 font-semibold text-emerald-700 ${
            variant === 'card' ? 'text-[10px]' : 'text-xs'
          }`}
          title={status.exactTimestampLabel ?? undefined}
        >
          <span className="relative flex h-2 w-2 shrink-0" aria-hidden="true">
            <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75" />
            <span className="relative inline-flex rounded-full h-2 w-2 bg-emerald-500" />
          </span>
          <span>{status.label}</span>
        </span>
      );
    }

    const isNever = status.kind === 'never';
    return (
      <span
        className={`inline-flex items-center space-x-1.5 min-w-0 tabular-nums ${
          variant === 'card' ? 'text-[10px]' : 'text-[11px]'
        } ${isNever ? 'text-gray-400 font-medium' : 'text-[#2E5244] font-medium'}`}
        title={status.exactTimestampLabel ?? status.label}
      >
        <Clock className={`w-3.5 h-3.5 shrink-0 ${isNever ? 'text-gray-300' : 'text-slate-400'}`} />
        <span className="truncate">
          {variant === 'card' ? status.shortLabel : status.label}
        </span>
      </span>
    );
  };

  const totalPages = Math.ceil(totalCount / pageSize) || 1;

  // 1. Tambah Pemustaka Baru (CREATE)
  const handleOpenAdd = () => {
    setAddFormData({ fullName: '', email: '', password: '', confirmPassword: '' });
    setAddError(null);
    setShowAddModal(true);
  };

  const handleAddSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setAddError(null);

    if (!addFormData.fullName.trim()) {
      setAddError(isIndonesian ? 'Nama lengkap pemustaka wajib diisi.' : 'Member full name is required.');
      return;
    }

    const emailCheck = validateEmail(addFormData.email);
    if (!emailCheck.isValid) {
      setAddError(emailCheck.error || (isIndonesian ? 'Format email tidak valid.' : 'Invalid email format.'));
      return;
    }

    const passCheck = validatePassword(addFormData.password);
    if (!passCheck.isValid) {
      setAddError(passCheck.error || (isIndonesian ? 'Kata sandi minimal 8 karakter.' : 'Password must be at least 8 characters.'));
      return;
    }

    if (addFormData.password !== addFormData.confirmPassword) {
      setAddError(isIndonesian ? 'Konfirmasi kata sandi tidak cocok.' : 'Password confirmation does not match.');
      return;
    }

    setAddSubmitting(true);
    try {
      const res = await catalogService.createMemberByLibrarian({
        fullName: addFormData.fullName,
        email: addFormData.email,
        password: addFormData.password
      });

      if (!res.success) {
        setAddError(res.error || (isIndonesian ? 'Gagal mendaftarkan pemustaka baru.' : 'Failed to register new member.'));
      } else {
        invalidateMembersPrefetchCache();
        setNotification({ 
          type: 'success', 
          message: isIndonesian
            ? `Pemustaka baru "${addFormData.fullName.trim()}" berhasil ditambahkan!`
            : `New member "${addFormData.fullName.trim()}" added successfully!`
        });
        setShowAddModal(false);
        loadMembers(true);
      }
    } finally {
      setAddSubmitting(false);
    }
  };

  // 2. Edit Profil Pemustaka (UPDATE)
  const handleOpenEdit = (m: Profile) => {
    setEditingMember(m);
    setEditDisplayName(m.display_name || '');
    setEditError(null);
  };

  const handleEditSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingMember) return;
    setEditError(null);

    if (!editDisplayName.trim()) {
      setEditError(isIndonesian ? 'Nama tampilan tidak boleh kosong.' : 'Display name cannot be empty.');
      return;
    }

    setEditSubmitting(true);
    try {
      const res = await catalogService.updateMemberProfile(
        editingMember.id, 
        editDisplayName, 
        editingMember.email
      );
      if (!res.success) {
        setEditError(res.error || (isIndonesian ? 'Gagal memperbarui data pemustaka.' : 'Failed to update member data.'));
      } else {
        invalidateMembersPrefetchCache();
        setNotification({
          type: 'success',
          message: isIndonesian
            ? `Profil pemustaka "${editDisplayName.trim()}" berhasil diperbarui!`
            : `Member profile "${editDisplayName.trim()}" updated successfully!`
        });
        setEditingMember(null);
        loadMembers(true);
      }
    } finally {
      setEditSubmitting(false);
    }
  };

  // 3. Hapus Pemustaka (DELETE)
  const handleDeleteConfirm = async () => {
    if (!deletingMember) return;
    setDeleteSubmitting(true);
    try {
      const res = await catalogService.deleteMemberProfile(deletingMember.id);
      if (!res.success) {
        setNotification({ type: 'error', message: res.error || (isIndonesian ? 'Gagal menghapus data pemustaka.' : 'Failed to delete member data.') });
      } else {
        if (deletingMember.avatar_path) {
          invalidateAvatarUrl(deletingMember.avatar_path);
        }
        invalidateMembersPrefetchCache();
        setNotification({ 
          type: 'success', 
          message: isIndonesian
            ? `Profil pemustaka "${deletingMember.display_name || deletingMember.email}" berhasil dihapus.`
            : `Member profile "${deletingMember.display_name || deletingMember.email}" deleted successfully.`
        });
        setDeletingMember(null);
        loadMembers(true);
      }
    } finally {
      setDeleteSubmitting(false);
    }
  };

  return (
    <div className="w-full space-y-4 lg:space-y-6">
      {/* Header Halaman + Search Bar Terpadu */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 shrink-0">
        <div className="flex items-center justify-between gap-2">
          <div className="min-w-0">
            <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight truncate">{t('librarianMembersTitle')}</h2>
            <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
              {t('librarianMembersSubtitle')}
            </p>
          </div>

          <button
            onClick={handleOpenAdd}
            className="group sm:hidden py-1.5 px-3 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] border border-[#2EAF90]/40 text-white text-[11px] font-semibold flex items-center space-x-1 shrink-0 cursor-pointer shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 hover:shadow-[0_4px_0_0_#0A281B,0_8px_16px_-3px_rgba(13,50,34,0.32)] active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B] transition-all duration-150 motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
          >
            <Plus className="w-3.5 h-3.5 text-[#2EAF90] transition-transform duration-200 group-hover:rotate-90 motion-reduce:transform-none" />
            <span>{t('addNewMemberBtn')}</span>
          </button>
        </div>

        <div className="flex items-center gap-2">
          <div className="group relative flex-1 sm:w-64">
            <Search className="w-3.5 h-3.5 text-gray-400 group-focus-within:text-[#166554] transition-colors duration-150 absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => {
                setSearchQuery(e.target.value);
                setPage(1);
              }}
              placeholder={t('searchMemberPlaceholder')}
              className="w-full pl-9 pr-3 py-1.5 sm:py-2 rounded-xl bg-white border border-[#2EAF90]/25 text-xs text-[#0D3222] shadow-[inset_0_2px_4px_rgba(13,50,34,0.06),0_1px_2px_rgba(13,50,34,0.04)] focus:outline-none focus:border-[#166554] focus:shadow-[0_8px_18px_-6px_rgba(22,101,84,0.22),0_0_0_3px_rgba(46,175,144,0.14)] transition-all duration-200 motion-reduce:transition-none"
            />
          </div>

          <button
            onClick={handleOpenAdd}
            className="group hidden sm:flex py-2 px-3.5 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] hover:from-[#166554] hover:to-[#0D3222] border border-[#2EAF90]/40 text-white text-xs font-semibold items-center space-x-1.5 shadow-[0_3px_0_0_#0A281B,0_8px_16px_-4px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 hover:shadow-[0_5px_0_0_#0A281B,0_12px_20px_-4px_rgba(13,50,34,0.34)] active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B,0_3px_6px_-2px_rgba(13,50,34,0.24)] transition-all duration-150 cursor-pointer shrink-0 motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
          >
            <Plus className="w-4 h-4 text-[#2EAF90] transition-transform duration-200 group-hover:rotate-90 motion-reduce:transform-none" />
            <span>{t('addNewMemberBtn')}</span>
          </button>
        </div>
      </div>

      {/* Banner Notifikasi Sukses / Error */}
      {notification && (
        <div className={`p-2.5 sm:p-3.5 rounded-2xl text-xs flex items-center justify-between border shrink-0 transition-all duration-200 ${
          notification.type === 'success' 
            ? 'bg-emerald-50 border-emerald-200 text-emerald-900 shadow-[0_6px_16px_-6px_rgba(16,185,129,0.20),0_2px_0_0_rgba(16,185,129,0.14)]' 
            : 'bg-red-50 border-red-200 text-red-900 shadow-[0_6px_16px_-6px_rgba(239,68,68,0.20),0_2px_0_0_rgba(239,68,68,0.14)]'
        }`}>
          <div className="flex items-center space-x-2 min-w-0">
            {notification.type === 'success' ? (
              <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
            ) : (
              <AlertCircle className="w-4 h-4 text-red-600 shrink-0" />
            )}
            <span className="font-medium truncate">{notification.message}</span>
          </div>
          <button 
            onClick={() => setNotification(null)} 
            className="text-xs underline font-semibold hover:opacity-80 cursor-pointer shrink-0 ml-2 active:scale-95 transition-transform duration-150"
          >
            {t('close')}
          </button>
        </div>
      )}

      {/* Daftar Pemustaka: Mobile & Tablet Cards (xl:hidden) & Desktop Table (hidden xl:block) */}
      <div className="bg-white rounded-2xl border border-[#2EAF90]/25 shadow-[0_14px_32px_-12px_rgba(13,50,34,0.12),0_4px_12px_-4px_rgba(13,50,34,0.06)] overflow-hidden">
        {/* 1. Mobile & Tablet Card View */}
        <div className="xl:hidden p-2.5 sm:p-3.5">
          {loading ? (
            <div className="py-12 px-4 text-center text-gray-500">
              <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
              <span>{t('loadingMembers')}</span>
            </div>
          ) : members.length === 0 ? (
            <div className="py-12 px-4 text-center text-[#2E5244]">
              <Users className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
              <p className="font-bold text-sm text-[#0D3222]">{t('noMatchingMembers')}</p>
            </div>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {members.map((m) => (
                <div
                  key={m.id}
                  role="button"
                  tabIndex={0}
                  onClick={() => setViewingMember(m)}
                  onKeyDown={(e) => {
                    if (e.target !== e.currentTarget) return;
                    if (e.key === 'Enter' || e.key === ' ') {
                      e.preventDefault();
                      setViewingMember(m);
                    }
                  }}
                  aria-label={`${isIndonesian ? 'Lihat detail profil' : 'View profile details'}: ${m.display_name || m.email || m.id}`}
                  className="group p-4 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25 flex flex-col justify-between space-y-3 cursor-pointer shadow-[0_4px_0_0_rgba(22,101,84,0.10),0_8px_18px_-6px_rgba(13,50,34,0.08)] hover:border-[#166554]/45 hover:[transform:perspective(900px)_rotateX(1.5deg)_rotateY(-1.5deg)_translateY(-3px)] hover:shadow-[0_7px_0_0_rgba(22,101,84,0.14),0_16px_28px_-8px_rgba(13,50,34,0.16)] active:[transform:translateY(0px)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90] transition-[transform,box-shadow,border-color] duration-200 ease-out motion-reduce:transition-none motion-reduce:hover:transform-none"
                >
                  <div className="flex items-start space-x-3 min-w-0">
                    <div className="shrink-0 rounded-full shadow-[0_3px_8px_-2px_rgba(13,50,34,0.18)] transition-transform duration-200 ease-out group-hover:-translate-y-0.5 group-hover:scale-105 motion-reduce:transform-none">
                      <UserAvatar
                        avatarPath={m.avatar_path}
                        name={m.display_name || m.email}
                        size="md"
                        borderClassName="border-[#166554]/20"
                      />
                    </div>
                    <div className="min-w-0 flex-1 space-y-0.5">
                      <div className="flex items-center justify-between gap-2">
                        <span className="font-bold text-xs text-[#0D3222] truncate">{m.display_name || (isIndonesian ? 'Tanpa Nama' : 'Unnamed')}</span>
                        <span className="text-[10px] px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-800 border border-emerald-200 font-semibold capitalize shrink-0 shadow-[0_1px_0_0_rgba(16,185,129,0.14)]">
                          {m.role}
                        </span>
                      </div>
                      <div className="text-[11px] text-[#2E5244] truncate font-mono">{m.email || '-'}</div>
                      <div className="text-[10px] font-mono tabular-nums font-bold text-[#166554] bg-[#166554]/10 border border-[#166554]/15 px-1.5 py-0.5 rounded-md inline-block shadow-[0_1px_0_0_rgba(22,101,84,0.10)]">
                        {formatMemberNumber({ role: m.role, createdAt: m.created_at, id: m.id })}
                      </div>
                      <div className="text-[10px] text-gray-400 flex items-center space-x-1 pt-0.5 tabular-nums">
                        <Calendar className="w-3 h-3 text-gray-400" />
                        <span>
                          {isIndonesian ? 'Bergabung:' : 'Joined:'} {new Date(m.created_at).toLocaleDateString(isIndonesian ? 'id-ID' : 'en-US', {
                            day: 'numeric',
                            month: 'short',
                            year: 'numeric'
                          })}
                        </span>
                      </div>
                    </div>
                  </div>

                  {/* Tombol Aksi Touch-Friendly */}
                  <div className="flex items-center justify-between gap-2 pt-2.5 border-t border-gray-100">
                    <div className="min-w-0 flex-1">
                      {renderMemberPresenceStatus(m, 'card')}
                    </div>

                    <div className="flex items-center space-x-1.5 shrink-0">
                      <button
                        type="button"
                        onClick={(e) => {
                          e.stopPropagation();
                          setCardModalMember(m);
                        }}
                        className="p-2 rounded-lg text-[#166554] bg-[#166554]/10 hover:bg-[#166554]/20 border border-[#166554]/15 shadow-[0_2px_0_0_rgba(22,101,84,0.16)] hover:-translate-y-0.5 hover:shadow-[0_4px_8px_-2px_rgba(22,101,84,0.22)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                        title={isIndonesian ? 'Cetak Kartu Anggota Digital' : 'Print Digital Member Card'}
                      >
                        <CreditCard className="w-4 h-4 text-[#2EAF90]" />
                      </button>
                      <button
                        type="button"
                        onClick={(e) => {
                          e.stopPropagation();
                          handleOpenEdit(m);
                        }}
                        className="p-2 rounded-lg text-blue-700 bg-blue-50 hover:bg-blue-100 border border-blue-200/80 shadow-[0_2px_0_0_rgba(37,99,235,0.18)] hover:-translate-y-0.5 hover:shadow-[0_4px_8px_-2px_rgba(37,99,235,0.24)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                        title={isIndonesian ? 'Edit Profil Pemustaka' : 'Edit Member Profile'}
                      >
                        <Edit className="w-4 h-4" />
                      </button>
                      <button
                        type="button"
                        onClick={(e) => {
                          e.stopPropagation();
                          setDeletingMember(m);
                        }}
                        className="p-2 rounded-lg text-red-700 bg-red-50 hover:bg-red-100 border border-red-200/80 shadow-[0_2px_0_0_rgba(220,38,38,0.18)] hover:-translate-y-0.5 hover:shadow-[0_4px_8px_-2px_rgba(220,38,38,0.24)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                        title={isIndonesian ? 'Hapus Pemustaka' : 'Delete Member'}
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </div>
                  </div>

                </div>
              ))}
            </div>
          )}
        </div>

        {/* 2. Desktop Table View */}
        <div className="hidden xl:block overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-[#FAF7F0] text-[#166554] font-bold border-b border-[#2EAF90]/25 shadow-[0_3px_10px_-4px_rgba(13,50,34,0.08)]">
              <tr>
                <th className="py-3 px-4">{t('memberNameColTitle')}</th>
                <th className="py-3 px-4">{t('memberEmailColTitle')}</th>
                <th className="py-3 px-4">{t('memberRoleColTitle')}</th>
                <th className="py-3 px-4">{t('joinedDateColTitle')}</th>
                <th className="py-3 px-4">{t('statusColTitle')}</th>
                <th className="py-3 px-4 text-right">{t('actionsColTitle')}</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-gray-500">
                    <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                    <span>{t('loadingMembers')}</span>
                  </td>
                </tr>
              ) : members.length === 0 ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-[#2E5244]">
                    <Users className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
                    <p className="font-bold text-sm text-[#0D3222]">{t('noMembersFound')}</p>
                  </td>
                </tr>
              ) : (
                members.map((m) => (
                  <tr
                    key={m.id}
                    tabIndex={0}
                    onClick={() => setViewingMember(m)}
                    onKeyDown={(e) => {
                      if (e.target !== e.currentTarget) return;
                      if (e.key === 'Enter' || e.key === ' ') {
                        e.preventDefault();
                        setViewingMember(m);
                      }
                    }}
                    aria-label={`${isIndonesian ? 'Lihat detail profil' : 'View profile details'}: ${m.display_name || m.email || m.id}`}
                    className="group cursor-pointer transition-[background-color,box-shadow] duration-200 ease-out hover:bg-[#FAF7F0]/80 hover:shadow-[inset_0_1px_0_rgba(46,175,144,0.20),inset_0_-1px_0_rgba(46,175,144,0.20),0_6px_14px_-6px_rgba(13,50,34,0.09)] focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-inset focus-visible:ring-[#2EAF90]"
                  >
                    <td className="py-3 px-4">
                      <div className="flex items-center space-x-2.5">
                        <div className="shrink-0 rounded-full shadow-[0_3px_8px_-2px_rgba(13,50,34,0.16)] transition-transform duration-200 ease-out group-hover:-translate-y-0.5 group-hover:scale-105 motion-reduce:transform-none">
                          <UserAvatar
                            avatarPath={m.avatar_path}
                            name={m.display_name || m.email}
                            size="sm"
                            borderClassName="border-[#166554]/20"
                          />
                        </div>
                        <div className="transition-transform duration-200 ease-out group-hover:translate-x-0.5 motion-reduce:transform-none">
                          <div className="font-bold text-[#0D3222]">{m.display_name || (isIndonesian ? 'Tanpa Nama' : 'Unnamed')}</div>
                          <div className="text-[10px] text-[#166554] font-mono tabular-nums font-bold">
                            {formatMemberNumber({ role: m.role, createdAt: m.created_at, id: m.id })}
                          </div>
                        </div>
                      </div>
                    </td>
                    <td className="py-3 px-4 font-mono text-[#2E5244]">
                      {m.email || '-'}
                    </td>
                    <td className="py-3 px-4">
                      <span className="px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-800 border border-emerald-200 text-[11px] font-semibold capitalize shadow-[0_1px_0_0_rgba(16,185,129,0.14)]">
                        {m.role}
                      </span>
                    </td>
                    <td className="py-3 px-4 text-gray-500 tabular-nums">
                      <div className="flex items-center space-x-1.5 text-[11px]">
                        <Calendar className="w-3.5 h-3.5 text-gray-400" />
                        <span>
                          {new Date(m.created_at).toLocaleDateString(isIndonesian ? 'id-ID' : 'en-US', {
                            day: 'numeric',
                            month: 'short',
                            year: 'numeric'
                          })}
                        </span>
                      </div>
                    </td>
                    <td className="py-3 px-4 max-w-[220px]">
                      {renderMemberPresenceStatus(m, 'table')}
                    </td>
                    <td className="py-3 px-4 text-right">
                      <div className="flex items-center justify-end space-x-1.5">
                        <button
                          type="button"
                          onClick={(e) => {
                            e.stopPropagation();
                            setCardModalMember(m);
                          }}
                          className="p-1.5 rounded-lg text-[#166554] bg-white hover:bg-[#166554]/10 border border-gray-200 hover:border-[#2EAF90]/40 shadow-[0_2px_0_0_rgba(13,50,34,0.08),0_2px_4px_-1px_rgba(13,50,34,0.06)] hover:-translate-y-0.5 hover:shadow-[0_4px_10px_-2px_rgba(22,101,84,0.20)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                          title={isIndonesian ? 'Cetak Kartu Anggota Digital' : 'Print Digital Member Card'}
                        >
                          <CreditCard className="w-4 h-4 text-[#2EAF90]" />
                        </button>
                        <button
                          type="button"
                          onClick={(e) => {
                            e.stopPropagation();
                            handleOpenEdit(m);
                          }}
                          className="p-1.5 rounded-lg text-blue-600 bg-white hover:bg-blue-50 border border-gray-200 hover:border-blue-300 shadow-[0_2px_0_0_rgba(13,50,34,0.08),0_2px_4px_-1px_rgba(13,50,34,0.06)] hover:-translate-y-0.5 hover:shadow-[0_4px_10px_-2px_rgba(37,99,235,0.22)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                          title={isIndonesian ? 'Edit Profil Pemustaka' : 'Edit Member Profile'}
                        >
                          <Edit className="w-4 h-4" />
                        </button>
                        <button
                          type="button"
                          onClick={(e) => {
                            e.stopPropagation();
                            setDeletingMember(m);
                          }}
                          className="p-1.5 rounded-lg text-red-600 bg-white hover:bg-red-50 border border-gray-200 hover:border-red-300 shadow-[0_2px_0_0_rgba(13,50,34,0.08),0_2px_4px_-1px_rgba(13,50,34,0.06)] hover:-translate-y-0.5 hover:shadow-[0_4px_10px_-2px_rgba(220,38,38,0.22)] active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[#2EAF90]"
                          title={isIndonesian ? 'Hapus Pemustaka' : 'Delete Member'}
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        {/* Paginasi Toolbar */}
        {totalCount > pageSize && (
          <div className="flex items-center justify-between p-4 border-t border-gray-100 text-xs text-[#2E5244] tabular-nums">
            <span>{t('showingRecords')} {members.length} {t('ofRecords')} {totalCount} {t('memberRole').toLowerCase()}</span>
            <div className="flex items-center space-x-2">
              <button
                disabled={page <= 1 || loading}
                onClick={() => setPage(prev => Math.max(1, prev - 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 bg-white text-[#2E5244] disabled:opacity-40 disabled:hover:translate-y-0 disabled:shadow-none hover:bg-gray-50 shadow-[0_2px_0_0_rgba(13,50,34,0.08)] hover:-translate-y-0.5 hover:shadow-[0_4px_10px_-3px_rgba(13,50,34,0.14)] active:translate-y-0.5 active:shadow-none transition-all duration-150 flex items-center space-x-1 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none"
              >
                <ChevronLeft className="w-4 h-4" />
                <span>{t('previousPage')}</span>
              </button>
              <span className="font-semibold px-2 font-mono">{t('pageOf')} {page}</span>
              <button
                disabled={page >= totalPages || loading}
                onClick={() => setPage(prev => Math.min(totalPages, prev + 1))}
                className="px-3 py-1.5 rounded-xl border border-gray-200 bg-white text-[#2E5244] disabled:opacity-40 disabled:hover:translate-y-0 disabled:shadow-none hover:bg-gray-50 shadow-[0_2px_0_0_rgba(13,50,34,0.08)] hover:-translate-y-0.5 hover:shadow-[0_4px_10px_-3px_rgba(13,50,34,0.14)] active:translate-y-0.5 active:shadow-none transition-all duration-150 flex items-center space-x-1 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none"
              >
                <span>{t('nextPage')}</span>
                <ChevronRight className="w-4 h-4" />
              </button>
            </div>
          </div>
        )}
      </div>

      {/* ======================================================== */}
      {/* MODAL 1: TAMBAH PEMUSTAKA BARU (CREATE)                   */}
      {/* ======================================================== */}
      {showAddModal && (
        <div className="fixed inset-0 bg-black/55 backdrop-blur-[2px] z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-md w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-[0_24px_50px_-12px_rgba(7,27,18,0.38),0_8px_20px_-6px_rgba(13,50,34,0.18)] border border-[#2EAF90]/25 space-y-5">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2.5">
                <div className="w-9 h-9 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] flex items-center justify-center text-[#2EAF90] shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)]">
                  <UserPlus className="w-5 h-5" />
                </div>
                <h3 className="font-bold text-base text-[#166554]">
                  {isIndonesian ? 'Tambah Pemustaka Baru' : 'Add New Member'}
                </h3>
              </div>
              <button 
                onClick={() => setShowAddModal(false)}
                className="p-1.5 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 active:scale-95 transition-all duration-150 cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {addError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
                <span>{addError}</span>
              </div>
            )}

            <form onSubmit={handleAddSubmit} className="space-y-4">
              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="add-member-fullname">
                  {isIndonesian ? 'Nama Lengkap Pemustaka' : 'Member Full Name'} <span className="text-red-500">*</span>
                </label>
                <input
                  id="add-member-fullname"
                  name="member-full-name"
                  type="text"
                  required
                  autoComplete="off"
                  enterKeyHint="next"
                  value={addFormData.fullName}
                  onChange={(e) => setAddFormData({ ...addFormData, fullName: e.target.value })}
                  placeholder={isIndonesian ? 'Contoh: Muhammad Dimas' : 'e.g., Muhammad Dimas'}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="add-member-email">
                  {isIndonesian ? 'Alamat Email Akun' : 'Account Email Address'} <span className="text-red-500">*</span>
                </label>
                <div className="relative">
                  <Mail className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    id="add-member-email"
                    name="member-email"
                    type="email"
                    required
                    autoComplete="off"
                    spellCheck={false}
                    enterKeyHint="next"
                    value={addFormData.email}
                    onChange={(e) => setAddFormData({ ...addFormData, email: e.target.value })}
                    placeholder="nama@email.com"
                    className="w-full pl-9 pr-3.5 py-2.5 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="add-member-password">
                  {isIndonesian ? 'Kata Sandi' : 'Password'} <span className="text-red-500">*</span>
                </label>
                <div className="relative">
                  <Lock className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    id="add-member-password"
                    name="new-password"
                    type="password"
                    required
                    minLength={8}
                    autoComplete="new-password"
                    enterKeyHint="next"
                    value={addFormData.password}
                    onChange={(e) => setAddFormData({ ...addFormData, password: e.target.value })}
                    placeholder={isIndonesian ? 'Minimal 8 karakter' : 'At least 8 characters'}
                    className="w-full pl-9 pr-3.5 py-2.5 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1" htmlFor="add-member-confirm-password">
                  {isIndonesian ? 'Konfirmasi Kata Sandi' : 'Confirm Password'} <span className="text-red-500">*</span>
                </label>
                <div className="relative">
                  <Lock className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                  <input
                    id="add-member-confirm-password"
                    name="confirm-password"
                    type="password"
                    required
                    minLength={8}
                    autoComplete="new-password"
                    enterKeyHint="done"
                    value={addFormData.confirmPassword}
                    onChange={(e) => setAddFormData({ ...addFormData, confirmPassword: e.target.value })}
                    placeholder={isIndonesian ? 'Ulangi kata sandi' : 'Repeat password'}
                    className="w-full pl-9 pr-3.5 py-2.5 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                  />
                </div>
              </div>

              <div className="p-3 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/20 text-[11px] text-[#2E5244] flex items-center space-x-2">
                <ShieldCheck className="w-4 h-4 text-[#166554] shrink-0" />
                <span>
                  {isIndonesian ? (
                    <>Akun baru akan otomatis mendapatkan peran sebagai <strong>Pemustaka (member)</strong>.</>
                  ) : (
                    <>New accounts are automatically assigned the <strong>Member</strong> role.</>
                  )}
                </span>
              </div>

              <div className="flex justify-end space-x-2 pt-2 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowAddModal(false)}
                  className="px-4 py-2 rounded-xl border border-gray-200 bg-white text-xs font-semibold text-gray-600 hover:bg-gray-50 shadow-[0_2px_0_0_rgba(13,50,34,0.06)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer"
                >
                  {isIndonesian ? 'Batal' : 'Cancel'}
                </button>
                <button
                  type="submit"
                  disabled={addSubmitting}
                  className="px-4 py-2 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] hover:from-[#166554] hover:to-[#0D3222] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B] transition-all duration-150 disabled:opacity-50 cursor-pointer"
                >
                  {addSubmitting ? <Loader2 className="w-4 h-4 animate-spin" /> : <span>{isIndonesian ? 'Daftarkan Pemustaka' : 'Register Member'}</span>}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ======================================================== */}
      {/* MODAL 2: EDIT NAMA PEMUSTAKA (UPDATE)                    */}
      {/* ======================================================== */}
      {editingMember && (
        <div className="fixed inset-0 bg-black/55 backdrop-blur-[2px] z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-md w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-[0_24px_50px_-12px_rgba(7,27,18,0.38),0_8px_20px_-6px_rgba(13,50,34,0.18)] border border-[#2EAF90]/25 space-y-5">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2.5">
                <div className="w-9 h-9 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] flex items-center justify-center text-[#2EAF90] shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)]">
                  <Edit className="w-5 h-5" />
                </div>
                <h3 className="font-bold text-base text-[#166554]">
                  {isIndonesian ? 'Edit Identitas Pemustaka' : 'Edit Member Identity'}
                </h3>
              </div>
              <button 
                onClick={() => setEditingMember(null)}
                className="p-1.5 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 active:scale-95 transition-all duration-150 cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {editError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 mt-0.5 text-red-600" />
                <span>{editError}</span>
              </div>
            )}

            <form onSubmit={handleEditSubmit} className="space-y-4">
              <div>
                <label className="block text-xs font-semibold text-gray-400 mb-1">
                  {isIndonesian ? 'Email Akun (Terkunci)' : 'Account Email (Locked)'}
                </label>
                <input
                  type="email"
                  disabled
                  value={editingMember.email || '-'}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 bg-gray-100 text-xs text-gray-500 font-mono cursor-not-allowed"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Nama Tampilan Pemustaka' : 'Member Display Name'} <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  required
                  value={editDisplayName}
                  onChange={(e) => setEditDisplayName(e.target.value)}
                  placeholder={isIndonesian ? 'Masukkan nama tampilan' : 'Enter display name'}
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div className="flex justify-end space-x-2 pt-2 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setEditingMember(null)}
                  className="px-4 py-2 rounded-xl border border-gray-200 bg-white text-xs font-semibold text-gray-600 hover:bg-gray-50 shadow-[0_2px_0_0_rgba(13,50,34,0.06)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer"
                >
                  {isIndonesian ? 'Batal' : 'Cancel'}
                </button>
                <button
                  type="submit"
                  disabled={editSubmitting}
                  className="px-4 py-2 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] hover:from-[#166554] hover:to-[#0D3222] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-[0_3px_0_0_#0A281B,0_6px_12px_-3px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B] transition-all duration-150 disabled:opacity-50 cursor-pointer"
                >
                  {editSubmitting ? <Loader2 className="w-4 h-4 animate-spin" /> : <span>{isIndonesian ? 'Simpan Perubahan' : 'Save Changes'}</span>}
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ======================================================== */}
      {/* MODAL 3: DETAIL PROFIL PEMUSTAKA (READ DETAIL)            */}
      {/* ======================================================== */}
      {viewingMember && (
        <div className="fixed inset-0 bg-black/55 backdrop-blur-[2px] z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-sm w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-[0_24px_50px_-12px_rgba(7,27,18,0.38),0_8px_20px_-6px_rgba(13,50,34,0.18)] border border-[#2EAF90]/25 space-y-5 text-center">
            <div className="flex justify-end">
              <button 
                onClick={() => setViewingMember(null)}
                className="p-1 rounded-xl text-gray-400 hover:text-gray-700 hover:bg-gray-100 active:scale-95 transition-all duration-150 cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="flex flex-col items-center space-y-3">
              <div className="rounded-full shadow-[0_10px_22px_-6px_rgba(22,101,84,0.32)] transition-transform duration-200 ease-out hover:-translate-y-1 hover:scale-105 motion-reduce:transform-none">
                <UserAvatar
                  avatarPath={viewingMember.avatar_path}
                  name={viewingMember.display_name || viewingMember.email}
                  size="lg"
                  borderClassName="border-2 border-[#2EAF90]"
                />
              </div>
              <div>
                <h3 className="font-bold text-base text-[#0D3222]">
                  {viewingMember.display_name || (isIndonesian ? 'Tanpa Nama' : 'Unnamed')}
                </h3>
                <p className="text-xs text-[#2E5244] font-mono mt-0.5">{viewingMember.email}</p>
              </div>
              <span className="px-3 py-1 rounded-full bg-emerald-50 text-emerald-800 border border-emerald-200 text-xs font-bold capitalize">
                Role: {viewingMember.role}
              </span>

              {/* Rank / Maratib Al-Qurra' di bawah Role */}
              <div
                className="inline-flex items-center gap-2 px-3 py-1.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/25 shadow-[0_2px_6px_-2px_rgba(13,50,34,0.10)]"
                title={isIndonesian ? viewingMemberRank.tier.meaning : viewingMemberRank.tier.titleEn}
              >
                {viewingMemberRank.loading ? (
                  <Loader2 className="w-5 h-5 animate-spin text-[#166554] shrink-0" />
                ) : (
                  <img
                    src={viewingMemberRank.tier.logoUrl}
                    alt={`Rank Lv.${viewingMemberRank.tier.level} ${viewingMemberRank.tier.title}`}
                    className="w-8 h-8 object-contain shrink-0 drop-shadow-[0_2px_4px_rgba(13,50,34,0.22)]"
                  />
                )}
                <div className="text-left leading-tight">
                  <div className="text-[11px] font-bold text-[#0D3222] flex items-center gap-1">
                    <span>Lv.{viewingMemberRank.tier.level}</span>
                    <span className="text-[#2EAF90]">·</span>
                    <span>{viewingMemberRank.tier.title}</span>
                  </div>
                  <div className="text-[10px] text-[#2E5244]">
                    {isIndonesian ? viewingMemberRank.tier.meaning : viewingMemberRank.tier.titleEn}
                  </div>
                </div>
              </div>
            </div>

            <div className="p-3.5 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 text-xs text-[#2E5244] space-y-2 text-left">
              <div className="flex items-center justify-between">
                <span className="text-gray-400">{isIndonesian ? 'ID Anggota:' : 'Member ID:'}</span>
                <span className="font-mono text-[11px] font-semibold text-[#0D3222]">{viewingMember.id.substring(0, 12)}...</span>
              </div>
              <div className="flex items-center justify-between">
                <span className="text-gray-400">{isIndonesian ? 'Tanggal Bergabung:' : 'Date Joined:'}</span>
                <span className="font-semibold text-[#0D3222]">
                  {new Date(viewingMember.created_at).toLocaleDateString(isIndonesian ? 'id-ID' : 'en-US', {
                    day: 'numeric',
                    month: 'long',
                    year: 'numeric'
                  })}
                </span>
              </div>
              <div className="flex items-center justify-between gap-2">
                <span className="text-gray-400 shrink-0">{t('memberPresenceStatusLabel')}</span>
                <div className="min-w-0 flex justify-end">
                  {renderMemberPresenceStatus(viewingMember, 'modal')}
                </div>
              </div>
              {(() => {
                const detailStatus = resolveMemberActivityStatus({
                  memberId: viewingMember.id,
                  lastSeenAt: viewingMember.last_seen_at,
                  onlineUserIds: presenceSnapshot.onlineUserIds,
                  recentlyDisconnectedAt: presenceSnapshot.recentlyDisconnectedAt,
                  now: nowTick,
                  isIndonesian
                });
                if (detailStatus.kind !== 'offline' || !detailStatus.exactTimestampLabel) return null;
                return (
                  <div className="flex items-center justify-between gap-2">
                    <span className="text-gray-400 shrink-0">{t('lastSeenTimeLabel')}</span>
                    <span className="font-semibold text-[#0D3222] tabular-nums text-[11px]">
                      {detailStatus.exactTimestampLabel}
                    </span>
                  </div>
                );
              })()}
            </div>

            <button
              onClick={() => setViewingMember(null)}
              className="w-full py-2.5 rounded-xl bg-gradient-to-b from-[#1A7460] to-[#135446] hover:from-[#166554] hover:to-[#0D3222] text-white text-xs font-semibold shadow-[0_3px_0_0_#0A281B,0_6px_14px_-4px_rgba(13,50,34,0.28)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-[0_1px_0_0_#0A281B] transition-all duration-150 cursor-pointer motion-reduce:transition-none motion-reduce:transform-none"
            >
              {isIndonesian ? 'Tutup' : 'Close'}
            </button>
          </div>
        </div>
      )}

      {/* ======================================================== */}
      {/* MODAL 4: KONFIRMASI HAPUS PEMUSTAKA (DELETE)             */}
      {/* ======================================================== */}
      {deletingMember && (
        <div className="fixed inset-0 bg-black/55 backdrop-blur-[2px] z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-sm w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-[0_24px_50px_-12px_rgba(7,27,18,0.38),0_8px_20px_-6px_rgba(185,28,28,0.16)] border border-red-200 text-center space-y-4">
            <div className="w-12 h-12 rounded-2xl bg-red-100 flex items-center justify-center mx-auto text-red-600 shadow-[0_3px_0_0_rgba(220,38,38,0.18),0_6px_12px_-3px_rgba(220,38,38,0.20)]">
              <Trash2 className="w-6 h-6" />
            </div>
            <h3 className="font-bold text-base text-gray-900">
              {isIndonesian ? 'Hapus Profil Pemustaka?' : 'Delete Member Profile?'}
            </h3>
            <p className="text-xs text-gray-500 leading-relaxed">
              {isIndonesian ? (
                <>Apakah Anda yakin ingin menghapus data profil pemustaka <strong>"{deletingMember.display_name || deletingMember.email}"</strong>?</>
              ) : (
                <>Are you sure you want to delete the member profile <strong>"{deletingMember.display_name || deletingMember.email}"</strong>?</>
              )}
            </p>
            <div className="p-3 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/30 text-left text-[11px] text-[#2E5244] space-y-1">
              <span className="font-bold text-[#166554] block">
                {isIndonesian ? 'Catatan Keamanan & Akun:' : 'Security & Account Note:'}
              </span>
              <p className="leading-snug">
                {isIndonesian ? (
                  <>Tindakan ini menghapus profil keanggotaan dan riwayat perpustakaan dari aplikasi secara permanen. Kredensial akun Supabase Auth dapat dikelola atau dihapus oleh pemilik proyek melalui <strong>Supabase Dashboard &rarr; Authentication</strong>.</>
                ) : (
                  <>This action permanently deletes the membership profile and library records from the application. Supabase Auth credentials can be managed or removed by the project owner via <strong>Supabase Dashboard &rarr; Authentication</strong>.</>
                )}
              </p>
            </div>
            <div className="flex justify-center space-x-2 pt-2">
              <button
                type="button"
                onClick={() => setDeletingMember(null)}
                className="px-4 py-2 rounded-xl border border-gray-200 bg-white text-xs font-semibold text-gray-600 hover:bg-gray-50 shadow-[0_2px_0_0_rgba(13,50,34,0.06)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-none transition-all duration-150 cursor-pointer"
              >
                {isIndonesian ? 'Batal' : 'Cancel'}
              </button>
              <button
                type="button"
                disabled={deleteSubmitting}
                onClick={handleDeleteConfirm}
                className="px-4 py-2 rounded-xl bg-gradient-to-b from-red-500 to-red-600 hover:from-red-600 hover:to-red-700 text-white text-xs font-semibold flex items-center space-x-1.5 shadow-[0_3px_0_0_#991B1B,0_6px_12px_-3px_rgba(220,38,38,0.28)] hover:-translate-y-0.5 active:translate-y-0.5 active:shadow-[0_1px_0_0_#991B1B] transition-all duration-150 disabled:opacity-50 cursor-pointer"
              >
                {deleteSubmitting ? <Loader2 className="w-4 h-4 animate-spin" /> : <span>{isIndonesian ? 'Hapus Sekarang' : 'Delete Now'}</span>}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Cetak Kartu Anggota Digital untuk Pustakawan */}
      <MemberCardModal
        isOpen={Boolean(cardModalMember)}
        onClose={() => setCardModalMember(null)}
        profile={cardModalMember}
      />
    </div>
  );
}

