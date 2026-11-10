import React, { useState, useEffect, useMemo } from 'react';
import { 
  Binary, 
  CheckCircle2, 
  AlertCircle, 
  Search, 
  Loader2, 
  Check, 
  X,
  FileCheck,
  History,
  Calendar,
  User,
  ShieldCheck,
  ArrowRight,
  Printer,
  Globe,
  Building2,
  Plus,
  Edit,
  Filter,
  ChevronRight,
  ChevronLeft,
  ChevronDown,
  Info,
  ExternalLink,
  BookOpen,
  BookMarked,
  FolderTree,
  Layers,
  Home,
  FileText,
  Sparkles,
  CornerDownRight
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { 
  Book, 
  DdcStatus, 
  DdcChangeHistory, 
  DdcReference, 
  DdcSource, 
  DdcMainClass,
  DdcAuthorityScope,
  DdcReferenceStatus
} from '../../types/database';
import { validateDdcNumber, compareDdcCodes } from '../../lib/catalog-helpers';
import { LibraryReportModal } from './LibraryReportModal';
import { DdcReferenceSelectorModal } from './DdcReferenceSelectorModal';
import { DdcReaderView } from './DdcReaderView';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';

export function DdcManagement() {
  const { profile } = useAuth();
  const { t } = useLanguage();
  const isLibrarian = profile?.role === 'librarian';

  // Navigation Sub-Tabs
  const [mainNavTab, setMainNavTab] = useState<'buku' | 'master_ref' | 'sources'>('buku');

  // Tab 1: Buku State
  const [books, setBooks] = useState<Book[]>([]);
  const [loadingBooks, setLoadingBooks] = useState(false);
  const [statusTab, setStatusTab] = useState<DdcStatus | 'all' | 'audit_log'>('unverified');
  const [bookSearchQuery, setBookSearchQuery] = useState('');

  // Tab 2: Master Referensi DDC State
  const [mainClasses, setMainClasses] = useState<DdcMainClass[]>([]);
  const [references, setReferences] = useState<DdcReference[]>([]);
  const [loadingRefs, setLoadingRefs] = useState(false);
  const [refSearchQuery, setRefSearchQuery] = useState('');
  const [refAuthorityFilter, setRefAuthorityFilter] = useState<string>('all');
  const [refStatusFilter, setRefStatusFilter] = useState<string>('all');
  const [refEditionFilter, setRefEditionFilter] = useState<string>('all');

  // Mode Tampilan: 10 Kelas Utama (Scrollable) vs Tabel Flat
  const [refViewMode, setRefViewMode] = useState<'hierarchy' | 'flat'>('hierarchy');

  // 10 Kelas Utama & Single Scrollable Page State
  const [selectedMainClassForScroll, setSelectedMainClassForScroll] = useState<DdcMainClass | null>(null);
  const [fullClassReferences, setFullClassReferences] = useState<DdcReference[]>([]);
  const [loadingFullClassReferences, setLoadingFullClassReferences] = useState(false);
  const [fullClassSearchQuery, setFullClassSearchQuery] = useState('');
  const [selectedDetailNode, setSelectedDetailNode] = useState<DdcReference | null>(null);

  // Pencarian Cepat
  const [hierarchySearchQuery, setHierarchySearchQuery] = useState('');
  const [hierarchySearchResults, setHierarchySearchResults] = useState<DdcReference[]>([]);
  const [loadingHierarchySearch, setLoadingHierarchySearch] = useState(false);

  // Tab 3: Sources State
  const [sources, setSources] = useState<DdcSource[]>([]);
  const [loadingSources, setLoadingSources] = useState(false);

  // Common Modals
  const [showReportModal, setShowReportModal] = useState(false);
  const [showMasterDdcSelector, setShowMasterDdcSelector] = useState(false);
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

  // Modal 1: Verifikasi DDC Buku
  const [selectedBook, setSelectedBook] = useState<Book | null>(null);
  const [ddcRefId, setDdcRefId] = useState<string>('');
  const [ddcNumber, setDdcNumber] = useState('');
  const [ddcSubject, setDdcSubject] = useState('');
  const [ddcStatus, setDdcStatus] = useState<DdcStatus>('verified');
  const [sourceName, setSourceName] = useState('');
  const [submittingBookVerify, setSubmittingBookVerify] = useState(false);
  const [verifyModalError, setVerifyModalError] = useState<string | null>(null);

  // Modal 2: Audit History
  const [historyBook, setHistoryBook] = useState<Book | null>(null);
  const [bookHistory, setBookHistory] = useState<DdcChangeHistory[]>([]);
  const [loadingHistory, setLoadingHistory] = useState(false);
  const [globalHistory, setGlobalHistory] = useState<DdcChangeHistory[]>([]);
  const [loadingGlobalHistory, setLoadingGlobalHistory] = useState(false);

  // Modal 3: Detail Referensi Master
  const [detailRef, setDetailRef] = useState<DdcReference | null>(null);

  // Modal 4: Tambah/Edit Master Referensi DDC
  const [editingRef, setEditingRef] = useState<DdcReference | null>(null);
  const [showRefModal, setShowRefModal] = useState(false);
  const [refFormData, setRefFormData] = useState({
    source_id: '',
    authority_scope: 'international_standard' as DdcAuthorityScope,
    edition_version: '23',
    ddc_code: '',
    canonical_heading_id: '',
    canonical_heading_en: '',
    notation_level: 1,
    parent_id: '',
    reference_status: 'verified' as DdcReferenceStatus,
    notes: ''
  });
  const [submittingRef, setSubmittingRef] = useState(false);
  const [refModalError, setRefModalError] = useState<string | null>(null);

  // Modal 5: Tambah/Edit Sumber Otoritas
  const [editingSource, setEditingSource] = useState<DdcSource | null>(null);
  const [showSourceModal, setShowSourceModal] = useState(false);
  const [sourceFormData, setSourceFormData] = useState({
    source_code: '',
    source_name: '',
    document_title: '',
    edition_or_version: '',
    authority_scope: 'international_standard' as DdcAuthorityScope,
    document_url: '',
    location_info: '',
    is_verified: false
  });
  const [submittingSource, setSubmittingSource] = useState(false);
  const [sourceModalError, setSourceModalError] = useState<string | null>(null);

  // Fetchers
  const loadBooks = async () => {
    setLoadingBooks(true);
    try {
      const res = await catalogService.getBooks({
        searchQuery: bookSearchQuery,
        pageSize: 50
      });
      if (res.books) {
        setBooks(res.books);
      }
    } finally {
      setLoadingBooks(false);
    }
  };

  const loadGlobalHistory = async () => {
    setLoadingGlobalHistory(true);
    try {
      const res = await catalogService.getDdcChangeHistory();
      if (res.history) {
        setGlobalHistory(res.history);
      }
    } finally {
      setLoadingGlobalHistory(false);
    }
  };

  const loadDdcReferencesData = async () => {
    setLoadingRefs(true);
    try {
      const [refRes, mcRes] = await Promise.all([
        catalogService.getDdcReferences({
          searchQuery: refSearchQuery,
          authorityScope: refAuthorityFilter !== 'all' ? refAuthorityFilter : undefined,
          referenceStatus: refStatusFilter !== 'all' ? refStatusFilter : undefined,
          editionVersion: refEditionFilter !== 'all' ? refEditionFilter : undefined,
          pageSize: 100
        }),
        catalogService.getDdcMainClasses()
      ]);

      if (refRes.references) {
        const sorted = [...refRes.references].sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
        setReferences(sorted);
      }
      if (mcRes.mainClasses) {
        const sortedMc = [...mcRes.mainClasses].sort((a, b) => compareDdcCodes(a.class_number, b.class_number));
        setMainClasses(sortedMc);
      }
    } finally {
      setLoadingRefs(false);
    }
  };

  const loadDdcSourcesData = async () => {
    setLoadingSources(true);
    try {
      const res = await catalogService.getDdcSources();
      if (res.sources) setSources(res.sources);
    } finally {
      setLoadingSources(false);
    }
  };

  // Helper ekstraksi nomor halaman sumber dari catatan (notes)
  const extractSourcePages = (notes?: string | null): { pdfPage?: string; wordPage?: string } | null => {
    if (!notes) return null;
    const pdfMatch = notes.match(/PDF\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
    const wordMatch = notes.match(/Word\s*(?:Hal(?:aman)?\.?|p\.)\s*(\d+)/i);
    if (!pdfMatch && !wordMatch) return null;
    return {
      pdfPage: pdfMatch ? pdfMatch[1] : undefined,
      wordPage: wordMatch ? wordMatch[1] : undefined
    };
  };

  const handleSelectMainClass = async (mc: DdcMainClass) => {
    setSelectedMainClassForScroll(mc);
    setFullClassSearchQuery('');
    setLoadingFullClassReferences(true);
    try {
      const res = await catalogService.getDdcClassFullReferences(mc.class_number, {
        authorityScope: refAuthorityFilter !== 'all' ? refAuthorityFilter : undefined,
        editionVersion: refEditionFilter !== 'all' ? refEditionFilter : undefined,
        referenceStatus: refStatusFilter !== 'all' ? refStatusFilter : undefined,
      });
      setFullClassReferences(res.references || []);
      const rootRef = mc.reference || (res.references ? res.references[0] : null);
      if (rootRef) setSelectedDetailNode(rootRef);
    } catch {
      setFullClassReferences([]);
    } finally {
      setLoadingFullClassReferences(false);
    }
  };

  const filteredFullClassReferences = useMemo(() => {
    if (!fullClassSearchQuery.trim()) return fullClassReferences;
    const q = fullClassSearchQuery.trim().toLowerCase();
    return fullClassReferences.filter((item: DdcReference) =>
      item.ddc_code?.toLowerCase().includes(q) ||
      item.canonical_heading_id?.toLowerCase().includes(q) ||
      item.canonical_heading_en?.toLowerCase().includes(q) ||
      item.notes?.toLowerCase().includes(q)
    );
  }, [fullClassReferences, fullClassSearchQuery]);

  const handleSearchHierarchy = async (query: string) => {
    setHierarchySearchQuery(query);
    if (!query.trim()) {
      setHierarchySearchResults([]);
      return;
    }

    setLoadingHierarchySearch(true);
    try {
      const res = await catalogService.getDdcReferences({
        searchQuery: query.trim(),
        authorityScope: refAuthorityFilter !== 'all' ? refAuthorityFilter : undefined,
        editionVersion: refEditionFilter !== 'all' ? refEditionFilter : undefined,
        referenceStatus: refStatusFilter !== 'all' ? refStatusFilter : undefined,
        pageSize: 40
      });
      if (res.references) {
        const sorted = [...res.references].sort((a, b) => compareDdcCodes(a.ddc_code, b.ddc_code));
        setHierarchySearchResults(sorted);
      }
    } finally {
      setLoadingHierarchySearch(false);
    }
  };

  const handleOpenInHierarchy = async (ref: DdcReference) => {
    setHierarchySearchQuery('');
    setHierarchySearchResults([]);
    setSelectedDetailNode(ref);

    const firstDigit = ref.ddc_code.charAt(0);
    const targetClassNumber = `${firstDigit}00`;
    const targetMc: DdcMainClass = mainClasses.find(mc => mc.class_number === targetClassNumber) || {
      reference_id: `main-${targetClassNumber}`,
      class_number: targetClassNumber,
      class_range: `${targetClassNumber}–${firstDigit}99`,
      title_id: `Kelas ${targetClassNumber}`,
      title_en: `Class ${targetClassNumber}`,
      description: null,
      display_order: parseInt(firstDigit, 10) || 0,
      created_at: new Date().toISOString(),
      updated_at: new Date().toISOString(),
      reference: ref
    };

    await handleSelectMainClass(targetMc);
    setSelectedDetailNode(ref);
  };

  const handleOpenAddChildRef = (parent: DdcReference) => {
    setEditingRef(null);
    setRefFormData({
      source_id: parent.source_id || '',
      authority_scope: parent.authority_scope,
      edition_version: parent.edition_version,
      ddc_code: parent.ddc_code.endsWith('.') ? parent.ddc_code : `${parent.ddc_code}.`,
      canonical_heading_id: '',
      canonical_heading_en: '',
      notation_level: Math.min(5, (parent.notation_level || 1) + 1),
      parent_id: parent.id,
      reference_status: 'verified',
      notes: ''
    });
    setRefModalError(null);
    setShowRefModal(true);
  };

  useEffect(() => {
    if (mainNavTab === 'buku') {
      if (statusTab === 'audit_log') {
        loadGlobalHistory();
      } else {
        loadBooks();
      }
    } else if (mainNavTab === 'master_ref') {
      loadDdcReferencesData();
    } else if (mainNavTab === 'sources') {
      loadDdcSourcesData();
    }
  }, [mainNavTab, statusTab, bookSearchQuery, refSearchQuery, refAuthorityFilter, refStatusFilter, refEditionFilter]);

  // Efek sinkronisasi filter pada kelas aktif
  useEffect(() => {
    if (selectedMainClassForScroll) {
      handleSelectMainClass(selectedMainClassForScroll);
    }
  }, [refAuthorityFilter, refStatusFilter, refEditionFilter]);

  // Load sources initially for dropdowns
  useEffect(() => {
    loadDdcSourcesData();
  }, []);

  const filteredBooks = books.filter(b => {
    if (statusTab === 'all' || statusTab === 'audit_log') return true;
    return b.ddc_status === statusTab;
  });

  // Handlers Modal Buku
  const handleOpenVerify = (b: Book) => {
    setSelectedBook(b);
    setDdcRefId(b.ddc_reference_id || '');
    setDdcNumber(b.ddc_number || '');
    setDdcSubject(b.ddc_subject_label || '');
    setDdcStatus(b.ddc_status === 'unverified' ? 'verified' : b.ddc_status);
    setSourceName(b.ddc_source_name || 'Perpustakaan Nasional RI (Perpusnas)');
    setVerifyModalError(null);
  };

  const handleOpenHistory = async (b: Book) => {
    setHistoryBook(b);
    setLoadingHistory(true);
    try {
      const res = await catalogService.getDdcChangeHistory(b.id);
      setBookHistory(res.history || []);
    } finally {
      setLoadingHistory(false);
    }
  };

  const handleSelectMasterDdcForBook = (ref: DdcReference) => {
    setDdcRefId(ref.id);
    setDdcNumber(ref.ddc_code);
    if (!ddcSubject.trim()) {
      setDdcSubject(ref.canonical_heading_id);
    }
    const srcName = ref.source?.source_name || (
      ref.authority_scope === 'international_standard'
        ? 'OCLC Online Computer Library Center (WebDewey Ed. 23)'
        : ref.authority_scope === 'national_adaptation'
        ? 'Perpustakaan Nasional RI (Perpusnas 2024)'
        : 'Standar Klasifikasi DDC'
    );
    setSourceName(srcName);
    setShowMasterDdcSelector(false);
  };

  const handleVerifySubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!selectedBook) return;
    setVerifyModalError(null);

    if (ddcStatus === 'verified') {
      if (!validateDdcNumber(ddcNumber)) {
        setVerifyModalError('Nomor DDC tidak valid. Format standar berupa 3 digit angka, misal: 297, 297.1, 813.54');
        return;
      }
      if (!sourceName.trim()) {
        setVerifyModalError('Sumber otoritatif resmi (misal: Perpusnas / WebDewey) wajib dicantumkan untuk status Verified.');
        return;
      }
    }

    setSubmittingBookVerify(true);
    try {
      const res = await catalogService.updateDdcVerification(selectedBook.id, {
        ddc_reference_id: ddcRefId || null,
        ddc_number: ddcNumber,
        ddc_subject_label: ddcSubject,
        ddc_status: ddcStatus,
        ddc_source_name: sourceName
      });

      if (res.success) {
        setNotification({
          type: 'success',
          message: `Klasifikasi DDC untuk "${selectedBook.title}" berhasil diperbarui menjadi ${ddcStatus}.`
        });
        setSelectedBook(null);
        loadBooks();
      } else {
        setVerifyModalError(res.error || 'Gagal menyimpan verifikasi DDC.');
      }
    } finally {
      setSubmittingBookVerify(false);
    }
  };

  // Handlers Modal Master Reference
  const handleOpenAddRef = () => {
    const defaultSource = sources[0];
    setEditingRef(null);
    setRefFormData({
      source_id: defaultSource?.id || '',
      authority_scope: defaultSource?.authority_scope || 'international_standard',
      edition_version: defaultSource?.edition_or_version || '23',
      ddc_code: '',
      canonical_heading_id: '',
      canonical_heading_en: '',
      notation_level: 1,
      parent_id: '',
      reference_status: 'verified',
      notes: ''
    });
    setRefModalError(null);
    setShowRefModal(true);
  };

  const handleOpenEditRef = (ref: DdcReference) => {
    setEditingRef(ref);
    setRefFormData({
      source_id: ref.source_id || '',
      authority_scope: ref.authority_scope,
      edition_version: ref.edition_version,
      ddc_code: ref.ddc_code,
      canonical_heading_id: ref.canonical_heading_id,
      canonical_heading_en: ref.canonical_heading_en || '',
      notation_level: ref.notation_level,
      parent_id: ref.parent_id || '',
      reference_status: ref.reference_status,
      notes: ref.notes || ''
    });
    setRefModalError(null);
    setShowRefModal(true);
  };

  const handleRefFormSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setRefModalError(null);

    if (refFormData.reference_status === 'verified' && !refFormData.source_id) {
      setRefModalError('Sumber rujukan otoritatif wajib dipilih untuk status Verified.');
      return;
    }
    if (!refFormData.ddc_code.trim()) {
      setRefModalError('Nomor notasi DDC wajib diisi.');
      return;
    }
    if (!refFormData.canonical_heading_id.trim()) {
      setRefModalError('Tajuk kanonikal Bahasa Indonesia wajib diisi.');
      return;
    }

    setSubmittingRef(true);
    try {
      if (editingRef) {
        const res = await catalogService.updateDdcReference(editingRef.id, {
          canonical_heading_id: refFormData.canonical_heading_id,
          canonical_heading_en: refFormData.canonical_heading_en,
          reference_status: refFormData.reference_status,
          notes: refFormData.notes,
          parent_id: refFormData.parent_id || null
        });
        if (res.success) {
          setNotification({ type: 'success', message: `Referensi DDC "${refFormData.ddc_code}" berhasil diperbarui.` });
          setShowRefModal(false);
          loadDdcReferencesData();
          if (selectedMainClassForScroll) {
            handleSelectMainClass(selectedMainClassForScroll);
          }
        } else {
          setRefModalError(res.error || 'Gagal memperbarui referensi.');
        }
      } else {
        const res = await catalogService.createDdcReference({
          source_id: refFormData.source_id || null,
          authority_scope: refFormData.authority_scope,
          edition_version: refFormData.edition_version,
          ddc_code: refFormData.ddc_code,
          canonical_heading_id: refFormData.canonical_heading_id,
          canonical_heading_en: refFormData.canonical_heading_en,
          notation_level: refFormData.notation_level,
          parent_id: refFormData.parent_id || null,
          reference_status: refFormData.reference_status,
          notes: refFormData.notes
        });
        if (res.success) {
          setNotification({ type: 'success', message: `Referensi DDC baru "${refFormData.ddc_code}" berhasil ditambahkan.` });
          setShowRefModal(false);
          loadDdcReferencesData();
          if (selectedMainClassForScroll) {
            handleSelectMainClass(selectedMainClassForScroll);
          }
        } else {
          setRefModalError(res.error || 'Gagal menambahkan referensi.');
        }
      }
    } finally {
      setSubmittingRef(false);
    }
  };

  // Handlers Modal Sources
  const handleOpenAddSource = () => {
    setEditingSource(null);
    setSourceFormData({
      source_code: '',
      source_name: '',
      document_title: '',
      edition_or_version: '23',
      authority_scope: 'international_standard',
      document_url: '',
      location_info: '',
      is_verified: false
    });
    setSourceModalError(null);
    setShowSourceModal(true);
  };

  const handleOpenEditSource = (src: DdcSource) => {
    setEditingSource(src);
    setSourceFormData({
      source_code: src.source_code,
      source_name: src.source_name,
      document_title: src.document_title,
      edition_or_version: src.edition_or_version,
      authority_scope: src.authority_scope,
      document_url: src.document_url || '',
      location_info: src.location_info || '',
      is_verified: src.is_verified
    });
    setSourceModalError(null);
    setShowSourceModal(true);
  };

  const handleSourceFormSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setSourceModalError(null);

    if (!sourceFormData.source_code.trim()) {
      setSourceModalError('Kode sumber unik (misal: OCLC_DDC23) wajib diisi.');
      return;
    }
    if (!sourceFormData.source_name.trim()) {
      setSourceModalError('Nama lembaga sumber wajib diisi.');
      return;
    }
    if (!sourceFormData.document_title.trim()) {
      setSourceModalError('Judul dokumen resmi wajib diisi.');
      return;
    }

    setSubmittingSource(true);
    try {
      if (editingSource) {
        const res = await catalogService.updateDdcSource(editingSource.id, {
          source_name: sourceFormData.source_name,
          document_title: sourceFormData.document_title,
          edition_or_version: sourceFormData.edition_or_version,
          authority_scope: sourceFormData.authority_scope,
          document_url: sourceFormData.document_url,
          location_info: sourceFormData.location_info,
          is_verified: sourceFormData.is_verified
        });
        if (res.success) {
          setNotification({ type: 'success', message: `Sumber otoritas "${sourceFormData.source_code}" berhasil diperbarui.` });
          setShowSourceModal(false);
          loadDdcSourcesData();
        } else {
          setSourceModalError(res.error || 'Gagal memperbarui sumber DDC.');
        }
      } else {
        const res = await catalogService.createDdcSource(sourceFormData);
        if (res.success) {
          setNotification({ type: 'success', message: `Sumber otoritas baru "${sourceFormData.source_code}" berhasil ditambahkan.` });
          setShowSourceModal(false);
          loadDdcSourcesData();
        } else {
          setSourceModalError(res.error || 'Gagal menambahkan sumber DDC.');
        }
      }
    } finally {
      setSubmittingSource(false);
    }
  };

  return (
    <div className="h-full min-h-0 flex flex-col justify-between gap-2.5 lg:block lg:h-auto lg:space-y-6 overflow-hidden lg:overflow-visible">
      {/* Header Halaman Utama */}
      <div className="flex items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#174B35] tracking-tight flex items-center space-x-2">
            <Binary className="w-5 h-5 sm:w-6 sm:h-6 text-[#D9B76A] shrink-0" />
            <span className="truncate">{t('librarianDdcTitle')}</span>
          </h2>
          <p className="hidden sm:block text-xs text-[#594A3B] mt-0.5 truncate">
            {t('librarianDdcSubtitle')}
          </p>
        </div>

        {/* Tombol Ekspor Laporan */}
        <div className="flex items-center space-x-2 shrink-0">
          <button
            onClick={() => setShowReportModal(true)}
            className="inline-flex items-center space-x-1.5 py-1.5 sm:py-2 px-2.5 sm:px-3.5 rounded-xl bg-white border border-[#D9B76A]/30 text-[11px] sm:text-xs font-semibold text-[#174B35] hover:bg-gray-50 shadow-2xs transition-all cursor-pointer"
            title="Cetak atau unduh laporan audit klasifikasi DDC"
          >
            <Printer className="w-3.5 h-3.5 text-[#D9B76A]" />
            <span className="hidden sm:inline">{t('ddcExportBtn')}</span>
          </button>
        </div>
      </div>

      {/* Primary Navigation Tabs */}
      <div className="grid grid-cols-3 sm:flex sm:flex-wrap items-center gap-1 sm:gap-2 p-1 sm:p-1.5 bg-white border border-[#D9B76A]/20 rounded-2xl shadow-2xs text-[11px] sm:text-xs font-semibold shrink-0">
        <button
          onClick={() => setMainNavTab('buku')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'buku'
              ? 'bg-[#174B35] text-white shadow-xs font-bold'
              : 'text-[#594A3B] hover:text-[#174B35] hover:bg-stone-50'
          }`}
        >
          <FileCheck className="w-3.5 h-3.5 sm:w-4 sm:h-4 shrink-0" />
          <span className="truncate">{t('ddcTabCatalog')}</span>
        </button>

        <button
          onClick={() => setMainNavTab('master_ref')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'master_ref'
              ? 'bg-[#174B35] text-white shadow-xs font-bold'
              : 'text-[#594A3B] hover:text-[#174B35] hover:bg-stone-50'
          }`}
        >
          <Binary className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#D9B76A] shrink-0" />
          <span className="truncate">{t('ddcTabMaster')}</span>
        </button>

        <button
          onClick={() => setMainNavTab('sources')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'sources'
              ? 'bg-[#174B35] text-white shadow-xs font-bold'
              : 'text-[#594A3B] hover:text-[#174B35] hover:bg-stone-50'
          }`}
        >
          <Globe className="w-3.5 h-3.5 sm:w-4 sm:h-4 shrink-0" />
          <span className="truncate">{t('ddcTabSources')}</span>
        </button>
      </div>

      {/* Notification Toast */}
      {notification && (
        <div className={`p-2.5 sm:p-3 rounded-2xl text-xs flex items-center justify-between border shrink-0 ${
          notification.type === 'success' 
            ? 'bg-emerald-50 border-emerald-200 text-emerald-800' 
            : 'bg-red-50 border-red-200 text-red-800'
        }`}>
          <div className="flex items-center space-x-2 min-w-0">
            <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
            <span className="truncate">{notification.message}</span>
          </div>
          <button onClick={() => setNotification(null)} className="text-xs underline font-semibold ml-2 shrink-0">Tutup</button>
        </div>
      )}

      {/* ======================================================================= */}
      {/* SEKSI TAB 1: VERIFIKASI DDC KATALOG BUKU                                */}
      {/* ======================================================================= */}
      {mainNavTab === 'buku' && (
        <div className="flex-1 min-h-0 flex flex-col gap-2.5 lg:block lg:space-y-4 overflow-hidden lg:overflow-visible">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 bg-white p-2.5 sm:p-3.5 rounded-2xl border border-[#D9B76A]/20 shadow-2xs shrink-0">
            {/* Filter Tab Status Buku */}
            <div className="flex flex-wrap gap-1 text-[11px] sm:text-xs font-semibold">
              <button
                onClick={() => setStatusTab('unverified')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'unverified' ? 'bg-[#174B35] text-white shadow-2xs' : 'text-[#594A3B] hover:text-[#174B35]'
                }`}
              >
                Antrean
              </button>
              <button
                onClick={() => setStatusTab('verified')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'verified' ? 'bg-[#174B35] text-white shadow-2xs' : 'text-[#594A3B] hover:text-[#174B35]'
                }`}
              >
                Terverifikasi
              </button>
              <button
                onClick={() => setStatusTab('rejected')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'rejected' ? 'bg-[#174B35] text-white shadow-2xs' : 'text-[#594A3B] hover:text-[#174B35]'
                }`}
              >
                Ditolak
              </button>
              <button
                onClick={() => setStatusTab('all')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'all' ? 'bg-[#174B35] text-white shadow-2xs' : 'text-[#594A3B] hover:text-[#174B35]'
                }`}
              >
                Semua
              </button>
              <button
                onClick={() => setStatusTab('audit_log')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg flex items-center space-x-1 transition-all ${
                  statusTab === 'audit_log' ? 'bg-[#D9B76A] text-[#174B35] shadow-2xs font-bold' : 'text-[#594A3B] hover:text-[#174B35]'
                }`}
              >
                <History className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
                <span>Audit Log</span>
              </button>
            </div>

            {/* Pencarian Buku */}
            {statusTab !== 'audit_log' && (
              <div className="relative w-full sm:w-64">
                <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                <input
                  type="text"
                  value={bookSearchQuery}
                  onChange={(e) => setBookSearchQuery(e.target.value)}
                  placeholder="Cari judul, pengarang, nomor..."
                  className="w-full pl-8 pr-3 py-1.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35]"
                />
              </div>
            )}
          </div>

          {statusTab !== 'audit_log' ? (
            /* Tabel / Card Buku */
            <div className="flex-1 min-h-0 flex flex-col bg-white rounded-2xl lg:rounded-3xl border border-[#D9B76A]/20 shadow-sm overflow-hidden">
              {/* Responsive Cards for Mobile & Tablet */}
              <div className="xl:hidden flex-1 min-h-0 overflow-y-auto p-2.5 sm:p-3.5">
                {loadingBooks ? (
                  <div className="py-12 px-4 text-center text-gray-500">
                    <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
                    <span>Memeriksa antrean klasifikasi DDC...</span>
                  </div>
                ) : filteredBooks.length === 0 ? (
                  <div className="py-12 px-4 text-center text-[#594A3B]">
                    <Binary className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                    <p className="font-bold text-sm text-[#211E19]">Tidak ada buku dalam kategori status ini.</p>
                  </div>
                ) : (
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                    {filteredBooks.map((b) => (
                      <div key={b.id} className="p-4 rounded-2xl bg-[#FAF7F2]/60 border border-[#D9B76A]/20 space-y-2.5 hover:bg-white hover:border-[#174B35]/30 transition-all flex flex-col justify-between">
                        <div>
                          <div className="flex items-start justify-between gap-2">
                            <div className="min-w-0">
                              <h4 className="font-bold text-xs text-[#211E19] line-clamp-1">{b.title}</h4>
                              <p className="text-[11px] text-[#594A3B] truncate">Oleh: {b.author}</p>
                            </div>
                            <span className={`text-[10px] px-2 py-0.5 rounded-full font-semibold capitalize shrink-0 ${
                              b.ddc_status === 'verified'
                                ? 'bg-emerald-100 text-emerald-800'
                                : b.ddc_status === 'rejected'
                                ? 'bg-red-100 text-red-800'
                                : 'bg-amber-100 text-amber-800'
                            }`}>
                              {b.ddc_status}
                            </span>
                          </div>

                          <div className="mt-2.5 p-2 rounded-xl bg-white border border-gray-100 space-y-1 text-xs">
                            <div className="flex items-center justify-between">
                              <span className="text-[11px] text-gray-400">Nomor DDC:</span>
                              <span className="font-mono font-bold text-[#174B35]">{b.ddc_number || 'Belum ada'}</span>
                            </div>
                            <div className="flex items-center justify-between">
                              <span className="text-[11px] text-gray-400">Subjek:</span>
                              <span className="text-[#594A3B] text-[11px] font-medium truncate max-w-[150px]">{b.ddc_subject_label || '-'}</span>
                            </div>
                            {b.ddc_reference_id && (
                              <div className="flex items-center justify-between text-[10px] text-emerald-700">
                                <span>Master Ref:</span>
                                <span className="font-mono truncate max-w-[120px]">{b.ddc_reference_id}</span>
                              </div>
                            )}
                          </div>
                        </div>

                        <div className="flex items-center justify-end space-x-2 pt-1 border-t border-gray-100">
                          <button
                            onClick={() => handleOpenHistory(b)}
                            className="p-1.5 rounded-lg text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35] transition-all"
                            title="Lihat Riwayat Audit DDC"
                          >
                            <History className="w-4 h-4" />
                          </button>
                          <button
                            onClick={() => handleOpenVerify(b)}
                            className="py-1.5 px-3 rounded-xl bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123d2b] transition-all shadow-2xs"
                          >
                            Verifikasi DDC
                          </button>
                        </div>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              {/* Desktop Table View */}
              <div className="hidden xl:block overflow-x-auto">
                <table className="w-full text-left text-xs">
                  <thead className="bg-[#F5F0E6] text-[#174B35] font-bold border-b border-[#D9B76A]/20">
                    <tr>
                      <th className="py-3 px-4">Judul &amp; Penulis</th>
                      <th className="py-3 px-4">Nomor DDC</th>
                      <th className="py-3 px-4">Label Subjek</th>
                      <th className="py-3 px-4">Sumber Rujukan</th>
                      <th className="py-3 px-4">Status</th>
                      <th className="py-3 px-4 text-right">Tindakan</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-gray-100">
                    {loadingBooks ? (
                      <tr>
                        <td colSpan={6} className="py-12 text-center text-gray-500">
                          <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
                          <span>Memeriksa antrean klasifikasi DDC...</span>
                        </td>
                      </tr>
                    ) : filteredBooks.length === 0 ? (
                      <tr>
                        <td colSpan={6} className="py-12 text-center text-[#594A3B]">
                          <Binary className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                          <p className="font-bold text-sm text-[#211E19]">Tidak ada buku dalam kategori status ini.</p>
                        </td>
                      </tr>
                    ) : (
                      filteredBooks.map((b) => (
                        <tr key={b.id} className="hover:bg-gray-50/70 transition-colors">
                          <td className="py-3 px-4">
                            <div className="font-bold text-[#211E19]">{b.title}</div>
                            <div className="text-[11px] text-[#594A3B]">Oleh: {b.author}</div>
                          </td>
                          <td className="py-3 px-4 font-mono font-bold text-[#174B35]">
                            {b.ddc_number || <span className="text-gray-400 font-normal italic">Belum ditentukan</span>}
                            {b.ddc_reference_id && (
                              <div className="text-[10px] text-emerald-700 font-sans font-normal flex items-center space-x-1">
                                <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                                <span>Master Ref Linked</span>
                              </div>
                            )}
                          </td>
                          <td className="py-3 px-4 text-[#594A3B]">
                            {b.ddc_subject_label || '-'}
                          </td>
                          <td className="py-3 px-4 text-[11px] text-gray-500">
                            {b.ddc_source_name || '-'}
                          </td>
                          <td className="py-3 px-4">
                            <span className={`text-xs font-semibold capitalize ${
                              b.ddc_status === 'verified'
                                ? 'text-emerald-700'
                                : b.ddc_status === 'rejected'
                                ? 'text-red-700'
                                : 'text-amber-700'
                            }`}>
                              {b.ddc_status}
                            </span>
                          </td>
                          <td className="py-3 px-4 text-right">
                            <div className="flex items-center justify-end space-x-2">
                              <button
                                onClick={() => handleOpenHistory(b)}
                                className="p-1.5 rounded-lg text-[#594A3B] hover:bg-[#F5F0E6] hover:text-[#174B35] transition-all"
                                title="Lihat Riwayat Audit DDC Buku Ini"
                              >
                                <History className="w-4 h-4" />
                              </button>
                              <button
                                onClick={() => handleOpenVerify(b)}
                                className="py-1 px-3 rounded-lg bg-[#174B35] text-white text-[11px] font-semibold hover:bg-[#123d2b] transition-all shadow-2xs"
                              >
                                Verifikasi DDC
                              </button>
                            </div>
                          </td>
                        </tr>
                      ))
                    )}
                  </tbody>
                </table>
              </div>
            </div>
          ) : (
            /* Global Audit History Tab */
            <div className="flex-1 min-h-0 overflow-y-auto lg:overflow-visible bg-white rounded-2xl lg:rounded-3xl border border-[#D9B76A]/20 shadow-sm p-4 sm:p-6 space-y-3 lg:space-y-4">
              <div className="flex items-center justify-between pb-3 border-b border-gray-100">
                <div className="flex items-center space-x-2">
                  <ShieldCheck className="w-5 h-5 text-[#174B35]" />
                  <h3 className="font-bold text-sm text-[#174B35]">Log Audit Perubahan DDC (Append-Only)</h3>
                </div>
                <span className="text-[11px] text-gray-500 font-mono">
                  Total {globalHistory.length} Catatan
                </span>
              </div>

              {loadingGlobalHistory ? (
                <div className="py-12 text-center text-gray-500">
                  <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
                  <span>Memuat jejak audit dari tabel ddc_change_history...</span>
                </div>
              ) : globalHistory.length === 0 ? (
                <div className="py-12 text-center text-[#594A3B]">
                  <History className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                  <p className="font-bold text-sm text-[#211E19]">Belum ada riwayat audit DDC tercatat.</p>
                </div>
              ) : (
                <div className="space-y-3">
                  {globalHistory.map((item) => (
                    <div key={item.id} className="p-4 rounded-2xl bg-[#F5F0E6]/50 border border-[#D9B76A]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-[#F5F0E6]/80 transition-all">
                      <div className="space-y-1">
                        <div className="flex items-center space-x-2">
                          <span className="text-xs font-bold text-[#174B35]">{item.action}</span>
                          <span className="text-gray-300">&bull;</span>
                          <span className="text-xs font-mono font-bold text-[#211E19]">
                            {item.new_number || 'Tanpa Nomor'}
                          </span>
                          <span className="text-gray-400 text-xs">({item.new_status})</span>
                        </div>

                        {item.previous_number && (
                          <div className="text-[11px] text-gray-500 flex items-center space-x-1.5 font-mono">
                            <span>Sebelumnya: {item.previous_number}</span>
                            <ArrowRight className="w-3 h-3 text-gray-400" />
                            <span className="text-emerald-700 font-bold">{item.new_number}</span>
                          </div>
                        )}

                        {item.notes && (
                          <p className="text-[11px] text-[#594A3B] italic">
                            {item.notes}
                          </p>
                        )}
                      </div>

                      <div className="text-right text-[11px] text-gray-500 shrink-0 space-y-0.5">
                        <div className="flex items-center sm:justify-end space-x-1 text-[#174B35] font-semibold">
                          <User className="w-3.5 h-3.5" />
                          <span>{item.actor_name || 'Pustakawan'}</span>
                        </div>
                        <div className="flex items-center sm:justify-end space-x-1">
                          <Calendar className="w-3.5 h-3.5 text-gray-400" />
                          <span>
                            {new Date(item.created_at).toLocaleString('id-ID', {
                              day: 'numeric',
                              month: 'short',
                              year: 'numeric',
                              hour: '2-digit',
                              minute: '2-digit'
                            })}
                          </span>
                        </div>
                      </div>
                    </div>
                  ))}
                </div>
              )}
            </div>
          )}
        </div>
      )}

      {/* ======================================================================= */}
      {/* SEKSI TAB 2: MASTER REFERENSI DDC (000-900 & BROWSER HIERARKI)          */}
      {/* ======================================================================= */}
      {mainNavTab === 'master_ref' && (
        <div className="flex-1 min-h-0 overflow-y-auto lg:overflow-visible space-y-3 sm:space-y-6 pr-0.5">
          {/* Header 10 Kelas Utama DDC Summary Grid */}
          <div className="bg-white rounded-3xl p-5 border border-[#D9B76A]/20 shadow-sm space-y-4">
            <div className="flex items-center justify-between border-b border-gray-100 pb-3">
              <div>
                <h3 className="font-bold text-sm text-[#174B35] flex items-center space-x-2">
                  <BookOpen className="w-4 h-4 text-[#D9B76A]" />
                  <span>10 Kelas Utama Dewey Decimal Classification (DDC 23 OCLC)</span>
                </h3>
                <p className="text-xs text-[#594A3B] mt-0.5">
                  Ringkasan 10 divisi utama standar internasional yang menjadi acuan klasifikasi universal
                </p>
              </div>
            </div>

            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-5 gap-3">
              {mainClasses.map((mc) => {
                const isSelectedInHierarchy = selectedMainClassForScroll?.class_number === mc.class_number;
                return (
                  <div 
                    key={mc.class_number}
                    onClick={() => {
                      if (refViewMode === 'hierarchy') {
                        handleSelectMainClass(mc);
                      } else {
                        setRefSearchQuery(mc.class_number);
                      }
                    }}
                    className={`p-3.5 rounded-2xl bg-[#FAF7F2] border transition-all cursor-pointer space-y-1 hover:shadow-2xs ${
                      refViewMode === 'hierarchy' && isSelectedInHierarchy
                        ? 'border-[#174B35] ring-2 ring-[#174B35]/20 bg-emerald-50/60'
                        : 'border-[#D9B76A]/20 hover:border-[#174B35]'
                    }`}
                    title={`Klik untuk melihat seluruh notasi kelas ${mc.class_number}`}
                  >
                    <div className="flex items-center justify-between">
                      <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                        {mc.class_range}
                      </span>
                      <span className="text-[10px] text-gray-400 font-semibold">Kelas {mc.display_order}</span>
                    </div>
                    <h4 className="font-bold text-xs text-[#211E19] leading-snug line-clamp-1">{mc.title_id}</h4>
                    <p className="text-[10px] text-gray-400 italic truncate">{mc.title_en}</p>
                  </div>
                );
              })}
            </div>
          </div>

          {/* Browser Notasi Master Referensi */}
          <div className="bg-white rounded-3xl border border-[#D9B76A]/20 shadow-sm overflow-hidden p-5 space-y-5">
            <div className="flex flex-col md:flex-row md:items-center justify-between gap-3 pb-3 border-b border-gray-100">
              <div>
                <h3 className="font-bold text-sm text-[#174B35] flex items-center space-x-2">
                  <FolderTree className="w-4 h-4 text-[#D9B76A]" />
                  <span>Browser Notasi Referensi DDC</span>
                </h3>
                <p className="text-xs text-[#594A3B]">Eksplorasi 10 kelas utama (daftar scroll penuh) atau penelusuran tabel katalog flat</p>
              </div>

              <div className="flex flex-wrap items-center gap-2 self-start md:self-auto">
                {/* Segmented View Mode Switch */}
                <div className="flex items-center p-1 bg-[#FAF7F2] border border-[#D9B76A]/20 rounded-xl text-xs font-semibold">
                  <button
                    onClick={() => setRefViewMode('hierarchy')}
                    className={`py-1.5 px-3 rounded-lg flex items-center space-x-1.5 transition-all ${
                      refViewMode === 'hierarchy'
                        ? 'bg-[#174B35] text-white shadow-2xs'
                        : 'text-[#594A3B] hover:text-[#174B35]'
                    }`}
                  >
                    <FolderTree className="w-3.5 h-3.5" />
                    <span>10 Kelas Utama</span>
                  </button>
                  <button
                    onClick={() => setRefViewMode('flat')}
                    className={`py-1.5 px-3 rounded-lg flex items-center space-x-1.5 transition-all ${
                      refViewMode === 'flat'
                        ? 'bg-[#174B35] text-white shadow-2xs'
                        : 'text-[#594A3B] hover:text-[#174B35]'
                    }`}
                  >
                    <Layers className="w-3.5 h-3.5" />
                    <span>Tabel Flat</span>
                  </button>
                </div>

                {isLibrarian && (
                  <button
                    onClick={handleOpenAddRef}
                    className="py-1.5 px-3.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-2xs"
                  >
                    <Plus className="w-4 h-4 text-[#D9B76A]" />
                    <span>Tambah Notasi</span>
                  </button>
                )}
              </div>
            </div>

            {/* ============================================================= */}
            {/* TAMPILAN 1: NAVIGASI HIERARKI BERTINGKAT (TREE VIEW)          */}
            {/* ============================================================= */}
            {refViewMode === 'hierarchy' && (
              <div className="space-y-5">
                {/* Filter & Pencarian Hierarki */}
                <div className="p-3 bg-[#FAF7F2] rounded-2xl border border-[#D9B76A]/20 flex flex-wrap items-center gap-3 text-xs">
                  <div className="relative flex-1 min-w-[220px]">
                    <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                    <input
                      type="text"
                      value={hierarchySearchQuery}
                      onChange={(e) => handleSearchHierarchy(e.target.value)}
                      placeholder="Cari nomor (297, 005) atau tajuk dalam hierarki..."
                      className="w-full pl-8 pr-8 py-1.5 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none focus:border-[#174B35]"
                    />
                    {hierarchySearchQuery && (
                      <button 
                        onClick={() => handleSearchHierarchy('')}
                        className="absolute right-2.5 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
                      >
                        <X className="w-3.5 h-3.5" />
                      </button>
                    )}
                  </div>

                  <select
                    value={refAuthorityFilter}
                    onChange={(e) => setRefAuthorityFilter(e.target.value)}
                    className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none font-medium"
                  >
                    <option value="all">Semua Otoritas Scope</option>
                    <option value="international_standard">OCLC Standard (Internasional)</option>
                    <option value="national_adaptation">Perpusnas (Adaptasi Nasional)</option>
                    <option value="local_library">Kebijakan Lokal</option>
                  </select>

                  <select
                    value={refEditionFilter}
                    onChange={(e) => setRefEditionFilter(e.target.value)}
                    className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none font-medium"
                  >
                    <option value="all">Semua Edisi</option>
                    <option value="23">Edisi 23</option>
                    <option value="2024">Edisi 2024</option>
                  </select>

                  <select
                    value={refStatusFilter}
                    onChange={(e) => setRefStatusFilter(e.target.value)}
                    className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none font-medium"
                  >
                    <option value="all">Semua Status</option>
                    <option value="verified">Verified</option>
                    <option value="pending_human_verification">Pending Verification</option>
                    <option value="deprecated">Deprecated</option>
                  </select>
                </div>

                {/* Mode Pencarian Langsung dalam Hierarki */}
                {hierarchySearchQuery.trim() !== '' ? (
                  <div className="space-y-3">
                    <div className="flex items-center justify-between text-xs text-[#594A3B]">
                      <span>
                        Hasil Pencarian untuk <strong>"{hierarchySearchQuery}"</strong>: {hierarchySearchResults.length} notasi ditemukan
                      </span>
                      <button
                        onClick={() => handleSearchHierarchy('')}
                        className="text-[#174B35] font-semibold hover:underline"
                      >
                        Kembali ke Navigasi Pohon
                      </button>
                    </div>

                    {loadingHierarchySearch ? (
                      <div className="py-12 text-center text-gray-500">
                        <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
                        <span>Mencari notasi master DDC...</span>
                      </div>
                    ) : hierarchySearchResults.length === 0 ? (
                      <div className="py-12 text-center text-[#594A3B] bg-[#FAF7F2] rounded-2xl border border-dashed border-[#D9B76A]/40">
                        <Binary className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                        <p className="font-bold text-sm text-[#211E19]">Tidak ada notasi DDC yang cocok.</p>
                        <p className="text-xs text-[#594A3B] mt-1">Coba gunakan kata kunci tajuk lain atau format nomor standar.</p>
                      </div>
                    ) : (
                      <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                        {hierarchySearchResults.map((item) => (
                          <div 
                            key={item.id}
                            className="p-3.5 rounded-2xl bg-white border border-stone-200 hover:border-[#174B35] transition-all space-y-2.5 shadow-2xs"
                          >
                            <div className="flex items-start justify-between gap-2">
                              <div>
                                <div className="flex items-center space-x-2">
                                  <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                                    {item.ddc_code}
                                  </span>
                                  <span className="text-[10px] px-2 py-0.5 rounded bg-stone-100 text-[#594A3B] font-semibold">
                                    Level {item.notation_level}
                                  </span>
                                </div>
                                <h4 className="font-bold text-xs text-[#211E19] mt-1 line-clamp-1">{item.canonical_heading_id}</h4>
                                {item.canonical_heading_en && (
                                  <p className="text-[10px] text-gray-400 italic truncate">{item.canonical_heading_en}</p>
                                )}
                              </div>
                              <span className={`text-[10px] font-semibold px-2 py-0.5 rounded-md capitalize shrink-0 ${
                                item.reference_status === 'verified'
                                  ? 'bg-emerald-50 text-emerald-700 border border-emerald-200'
                                  : 'bg-amber-50 text-amber-800 border border-amber-200'
                              }`}>
                                {item.reference_status}
                              </span>
                            </div>

                            <div className="flex items-center justify-between text-[11px] text-gray-500 pt-2 border-t border-gray-100">
                              <span className="truncate max-w-[180px]">{item.source?.source_name || item.authority_scope}</span>
                              <div className="flex items-center space-x-1.5 shrink-0">
                                <button
                                  onClick={() => setSelectedDetailNode(item)}
                                  className="py-1 px-2.5 rounded-lg border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-stone-50"
                                >
                                  Detail
                                </button>
                                <button
                                  onClick={() => handleOpenInHierarchy(item)}
                                  className="py-1 px-2.5 rounded-lg bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123d2b] flex items-center space-x-1"
                                >
                                  <CornerDownRight className="w-3 h-3 text-[#D9B76A]" />
                                  <span>Buka Jalur</span>
                                </button>
                              </div>
                            </div>
                          </div>
                        ))}
                      </div>
                    )}
                  </div>
                ) : (
                  /* Mode Tampilan 10 Kelas Utama & Satu Halaman Referensi Panjang (Scrollable) */
                  <div className="space-y-4">
                    {/* Layout 2 Kolom: Kiri (Daftar Referensi Scrollable) & Kanan (Panel Detail) */}
                    <div className="grid grid-cols-1 lg:grid-cols-12 gap-5 items-start">
                      {/* Kolom Kiri: Eksplorasi Node (col-span-7) */}
                      <div className="lg:col-span-7 space-y-4">
                        {!selectedMainClassForScroll ? (
                          /* Tingkat 0: 10 Kelas Utama Root */
                          <div className="space-y-3">
                            <div className="flex items-center justify-between">
                              <h4 className="font-bold text-xs text-[#174B35] uppercase tracking-wider flex items-center space-x-1.5">
                                <Sparkles className="w-3.5 h-3.5 text-[#D9B76A]" />
                                <span>Pilih Kelas Utama untuk Menampilkan Daftar Referensi Lengkap</span>
                              </h4>
                              <span className="text-[11px] text-gray-500 font-medium">10 Kelas Standar</span>
                            </div>

                            <div className="space-y-2">
                              {mainClasses.map((mc) => (
                                <div
                                  key={mc.class_number}
                                  onClick={() => handleSelectMainClass(mc)}
                                  className="p-3.5 rounded-2xl bg-white border border-stone-200 hover:border-[#174B35] transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:shadow-2xs cursor-pointer group"
                                >
                                  <div className="space-y-0.5 min-w-0">
                                    <div className="flex items-center space-x-2">
                                      <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                                        {mc.class_range}
                                      </span>
                                      <h5 className="font-bold text-xs text-[#211E19] group-hover:text-[#174B35] transition-colors truncate">
                                        {mc.title_id}
                                      </h5>
                                    </div>
                                    <p className="text-[11px] text-gray-400 italic truncate pl-0.5">{mc.title_en}</p>
                                  </div>

                                  <div className="flex items-center space-x-2 shrink-0 self-end sm:self-center">
                                    <button
                                      type="button"
                                      onClick={(e) => {
                                        e.stopPropagation();
                                        const ref = mc.reference || references.find(r => r.id === mc.reference_id || r.ddc_code === mc.class_number);
                                        if (ref) setSelectedDetailNode(ref);
                                      }}
                                      className="py-1 px-2.5 rounded-lg border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-stone-50"
                                    >
                                      Detail
                                    </button>
                                    <button
                                      type="button"
                                      onClick={() => handleSelectMainClass(mc)}
                                      className="py-1.5 px-3 rounded-xl bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123d2b] flex items-center space-x-1 shadow-2xs"
                                    >
                                      <span>Buka Notasi Lengkap</span>
                                      <ChevronRight className="w-3.5 h-3.5 text-[#D9B76A]" />
                                    </button>
                                  </div>
                                </div>
                              ))}
                            </div>
                          </div>
                        ) : (
                          /* Tampilan Satu Halaman Referensi Panjang yang Dapat Di-scroll */
                          <div className="space-y-3">
                            {/* Card Header Kelas Terpilih & Tombol Kembali */}
                            <div className="p-4 rounded-2xl bg-[#F5F0E6] border border-[#D9B76A]/30 space-y-2">
                              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                                <div>
                                  <div className="flex items-center space-x-2">
                                    <button
                                      type="button"
                                      onClick={() => setSelectedMainClassForScroll(null)}
                                      className="py-1 px-2.5 rounded-xl border border-stone-300 bg-white text-xs font-semibold text-[#174B35] hover:bg-stone-50 transition-colors flex items-center space-x-1 shadow-2xs"
                                    >
                                      <ChevronLeft className="w-3.5 h-3.5" />
                                      <span>10 Kelas Utama</span>
                                    </button>
                                    <span className="font-mono font-bold text-sm text-[#174B35] px-2.5 py-0.5 rounded-md bg-white border border-[#D9B76A]/20">
                                      {selectedMainClassForScroll.class_range}
                                    </span>
                                  </div>
                                  <h4 className="font-bold text-sm text-[#211E19] mt-2">
                                    {selectedMainClassForScroll.title_id}
                                  </h4>
                                  <p className="text-xs text-gray-500 italic">
                                    {selectedMainClassForScroll.title_en}
                                  </p>
                                </div>

                                {isLibrarian && (
                                  <button
                                    type="button"
                                    onClick={handleOpenAddRef}
                                    className="py-1.5 px-3 rounded-xl bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123d2b] flex items-center space-x-1 shrink-0 self-start sm:self-auto shadow-2xs"
                                  >
                                    <Plus className="w-3.5 h-3.5 text-[#D9B76A]" />
                                    <span>Tambah Notasi</span>
                                  </button>
                                )}
                              </div>
                            </div>

                            {/* Filter Cepat di dalam Kelas */}
                            <div className="relative">
                              <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                              <input
                                type="text"
                                value={fullClassSearchQuery}
                                onChange={(e) => setFullClassSearchQuery(e.target.value)}
                                placeholder={`Cari notasi atau tajuk dalam Kelas ${selectedMainClassForScroll.class_range}...`}
                                className="w-full pl-9 pr-8 py-2 rounded-xl border border-gray-200 bg-white text-xs text-[#211E19] placeholder:text-gray-400 focus:outline-none focus:border-[#174B35]"
                              />
                              {fullClassSearchQuery && (
                                <button
                                  type="button"
                                  onClick={() => setFullClassSearchQuery('')}
                                  className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
                                >
                                  <X className="w-3.5 h-3.5" />
                                </button>
                              )}
                            </div>

                            {/* Single Scrollable List of All References in This Class */}
                            <div className="space-y-2">
                              <div className="flex items-center justify-between text-xs text-[#594A3B] px-1">
                                <span className="font-bold text-[#174B35] uppercase tracking-wider text-[11px]">
                                  Daftar Referensi ({filteredFullClassReferences.length})
                                </span>
                                <span className="text-gray-400 italic">Scroll penuh tanpa paginasi parsial</span>
                              </div>

                              {loadingFullClassReferences ? (
                                <div className="py-16 text-center text-gray-500 bg-white rounded-2xl border border-gray-100 space-y-2">
                                  <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35]" />
                                  <span className="text-xs">Memuat seluruh referensi Kelas {selectedMainClassForScroll.class_range}...</span>
                                </div>
                              ) : filteredFullClassReferences.length === 0 ? (
                                <div className="p-8 text-center bg-[#FAF7F2] rounded-2xl border border-dashed border-[#D9B76A]/40 space-y-2">
                                  <Binary className="w-8 h-8 text-[#D9B76A] mx-auto" />
                                  <h5 className="font-bold text-xs text-[#211E19]">
                                    Tidak Ada Notasi yang Cocok
                                  </h5>
                                  <p className="text-xs text-[#594A3B]">
                                    Tidak ada referensi yang cocok dengan kata kunci "{fullClassSearchQuery}".
                                  </p>
                                </div>
                              ) : (
                                <div className="space-y-2 max-h-[600px] overflow-y-auto pr-1">
                                  {filteredFullClassReferences.map((item) => {
                                    const sourcePages = extractSourcePages(item.notes);
                                    const isSelected = selectedDetailNode?.id === item.id;
                                    return (
                                      <div
                                        key={item.id}
                                        onClick={() => setSelectedDetailNode(item)}
                                        className={`p-3 rounded-2xl bg-white border transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:shadow-2xs cursor-pointer ${
                                          isSelected ? 'border-[#174B35] ring-2 ring-[#174B35]/20 bg-emerald-50/40' : 'border-stone-200 hover:border-[#174B35]'
                                        }`}
                                      >
                                        <div className="space-y-1 min-w-0 flex-1">
                                          <div className="flex items-center space-x-2">
                                            <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                                              {item.ddc_code}
                                            </span>
                                            <span className="text-[10px] px-2 py-0.5 rounded bg-stone-100 text-[#594A3B] font-semibold">
                                              Level {item.notation_level}
                                            </span>
                                            <span className={`text-[10px] font-semibold px-2 py-0.5 rounded-md capitalize ${
                                              item.reference_status === 'verified'
                                                ? 'bg-emerald-50 text-emerald-700'
                                                : 'bg-amber-50 text-amber-800'
                                            }`}>
                                              {item.reference_status}
                                            </span>
                                          </div>

                                          <h5 className="font-bold text-xs text-[#211E19] truncate">{item.canonical_heading_id}</h5>
                                          {item.canonical_heading_en && (
                                            <p className="text-[11px] text-gray-400 italic truncate">{item.canonical_heading_en}</p>
                                          )}

                                          {sourcePages && (
                                            <div className="text-[10px] text-emerald-800 font-medium pt-0.5">
                                              📖 Sumber: {sourcePages.pdfPage ? `PDF Hal. ${sourcePages.pdfPage}` : ''}{sourcePages.wordPage ? ` (Cetak Hal. ${sourcePages.wordPage})` : ''}
                                            </div>
                                          )}
                                        </div>

                                        <div className="flex items-center space-x-1.5 shrink-0 self-end sm:self-center">
                                          <button
                                            type="button"
                                            onClick={(e) => {
                                              e.stopPropagation();
                                              setSelectedDetailNode(item);
                                            }}
                                            className="py-1 px-2.5 rounded-lg border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-stone-50"
                                          >
                                            Detail
                                          </button>
                                          {isLibrarian && (
                                            <button
                                              type="button"
                                              onClick={(e) => {
                                                e.stopPropagation();
                                                handleOpenEditRef(item);
                                              }}
                                              className="p-1.5 rounded-lg text-blue-600 hover:bg-blue-50"
                                              title="Edit Notasi"
                                            >
                                              <Edit className="w-3.5 h-3.5" />
                                            </button>
                                          )}
                                        </div>
                                      </div>
                                    );
                                  })}
                                </div>
                              )}
                            </div>
                          </div>
                        )}
                      </div>

                      {/* Kolom Kanan: Panel Detail Nomor (col-span-5) (Requirement 6) */}
                      <div className="lg:col-span-5">
                        <div className="bg-[#FAF7F2] rounded-3xl p-5 border border-[#D9B76A]/20 space-y-4 sticky top-4">
                          <div className="flex items-center justify-between border-b border-gray-200/80 pb-3">
                            <h4 className="font-bold text-xs text-[#174B35] uppercase tracking-wider flex items-center space-x-1.5">
                              <Info className="w-4 h-4 text-[#D9B76A]" />
                              <span>Panel Detail Notasi DDC</span>
                            </h4>
                            {selectedDetailNode && (
                              <button
                                onClick={() => setSelectedDetailNode(null)}
                                className="text-gray-400 hover:text-gray-600 text-xs"
                              >
                                Bersihkan
                              </button>
                            )}
                          </div>

                          {selectedDetailNode ? (
                            <div className="space-y-3.5 text-xs">
                              {/* Header Kode & Status */}
                              <div className="flex items-center justify-between bg-white p-3 rounded-2xl border border-gray-100">
                                <div>
                                  <span className="text-[10px] text-gray-400 uppercase tracking-wider font-semibold">Nomor Notasi</span>
                                  <div className="font-mono font-bold text-lg text-[#174B35]">{selectedDetailNode.ddc_code}</div>
                                </div>
                                <span className={`text-[11px] font-semibold px-2.5 py-1 rounded-xl capitalize ${
                                  selectedDetailNode.reference_status === 'verified'
                                    ? 'bg-emerald-100 text-emerald-800'
                                    : 'bg-amber-100 text-amber-800'
                                }`}>
                                  {selectedDetailNode.reference_status}
                                </span>
                              </div>

                              {/* Tajuk Kanonikal */}
                              <div className="space-y-1">
                                <label className="text-[10px] text-gray-400 uppercase tracking-wider font-semibold">Tajuk Kanonikal</label>
                                <div className="font-bold text-sm text-[#211E19]">{selectedDetailNode.canonical_heading_id}</div>
                                {selectedDetailNode.canonical_heading_en && (
                                  <p className="text-xs text-gray-500 italic">{selectedDetailNode.canonical_heading_en}</p>
                                )}
                              </div>

                              {/* Grid Metadata */}
                              <div className="grid grid-cols-2 gap-2 text-stone-700 bg-white p-3 rounded-2xl border border-gray-100">
                                <div>
                                  <span className="text-[10px] text-gray-400 block">Tingkat Notasi</span>
                                  <strong className="text-xs">
                                    {selectedDetailNode.notation_level === 1 ? 'Level 1 (Kelas Utama)' :
                                     selectedDetailNode.notation_level === 2 ? 'Level 2 (Divisi)' :
                                     selectedDetailNode.notation_level === 3 ? 'Level 3 (Seksi)' :
                                     `Level ${selectedDetailNode.notation_level} (Subdivisi)`}
                                  </strong>
                                </div>
                                <div>
                                  <span className="text-[10px] text-gray-400 block">Edisi Pedoman</span>
                                  <strong className="text-xs">Edisi {selectedDetailNode.edition_version}</strong>
                                </div>
                                <div>
                                  <span className="text-[10px] text-gray-400 block">Scope Otoritas</span>
                                  <strong className="text-xs capitalize">{selectedDetailNode.authority_scope.replace('_', ' ')}</strong>
                                </div>
                                <div>
                                  <span className="text-[10px] text-gray-400 block">Status Arsip</span>
                                  <strong className="text-xs">{selectedDetailNode.is_active ? 'Aktif' : 'Diarsipkan'}</strong>
                                </div>
                              </div>

                              {/* Sumber Otoritatif & Halaman */}
                              <div className="bg-white p-3 rounded-2xl border border-gray-100 space-y-1.5">
                                <label className="text-[10px] text-gray-400 uppercase tracking-wider font-semibold block">Dokumen Sumber Acuan</label>
                                <div className="font-bold text-xs text-[#174B35]">
                                  {selectedDetailNode.source?.source_name || (
                                    selectedDetailNode.authority_scope === 'international_standard'
                                      ? 'OCLC Online Computer Library Center'
                                      : selectedDetailNode.authority_scope === 'national_adaptation'
                                      ? 'Perpustakaan Nasional RI (Perpusnas)'
                                      : 'Sumber Otoritas Belum Ditentukan / Naskah Kompilasi'
                                  )}
                                </div>
                                {selectedDetailNode.source?.document_title && (
                                  <p className="text-[11px] text-[#594A3B]">
                                    {selectedDetailNode.source.document_title}
                                  </p>
                                )}
                                {selectedDetailNode.source?.location_info && (
                                  <p className="text-[10px] text-gray-400">
                                    Lokasi: {selectedDetailNode.source.location_info}
                                  </p>
                                )}
                                {selectedDetailNode.source?.document_url && (
                                  <a
                                    href={selectedDetailNode.source.document_url}
                                    target="_blank"
                                    rel="noreferrer"
                                    className="text-[11px] text-blue-600 hover:underline flex items-center space-x-1 pt-0.5"
                                  >
                                    <span>Buka Tautan Otoritas</span>
                                    <ExternalLink className="w-3 h-3" />
                                  </a>
                                )}

                                {/* Halaman Dokumen Sumber jika tersedia */}
                                {(() => {
                                  const pages = extractSourcePages(selectedDetailNode.notes);
                                  if (!pages) return null;
                                  return (
                                    <div className="mt-2 pt-2 border-t border-gray-100 flex items-center space-x-2 text-[11px] text-emerald-800 font-semibold">
                                      <FileText className="w-3.5 h-3.5" />
                                      <span>
                                        {pages.pdfPage ? `Halaman PDF: ${pages.pdfPage}` : ''}
                                        {pages.wordPage ? ` • Halaman Naskah: ${pages.wordPage}` : ''}
                                      </span>
                                    </div>
                                  );
                                })()}
                              </div>

                              {/* Catatan Bibliografi */}
                              {selectedDetailNode.notes && (
                                <div className="p-2.5 rounded-xl bg-white border border-gray-100 space-y-0.5">
                                  <label className="text-[10px] text-gray-400 uppercase tracking-wider font-semibold block">Catatan Tambahan</label>
                                  <p className="text-[11px] text-[#594A3B] italic">
                                    {selectedDetailNode.notes}
                                  </p>
                                </div>
                              )}

                              {/* Verifikasi Audit jika ada */}
                              {selectedDetailNode.verified_at && (
                                <div className="text-[10px] text-gray-400 pt-1">
                                  Diverifikasi sistem pada {new Date(selectedDetailNode.verified_at).toLocaleDateString('id-ID')}
                                </div>
                              )}

                              {/* Aksi Cepat Panel */}
                              <div className="pt-2 flex flex-wrap gap-2">
                                <button
                                  type="button"
                                  onClick={() => {
                                    if (selectedDetailNode.ddc_code) {
                                      navigator.clipboard?.writeText(selectedDetailNode.ddc_code);
                                      setNotification({ type: 'success', message: `Kode DDC ${selectedDetailNode.ddc_code} disalin ke clipboard!` });
                                    }
                                  }}
                                  className="py-1.5 px-3 rounded-xl bg-[#174B35] text-white text-xs font-semibold hover:bg-[#123d2b] flex items-center space-x-1 shadow-2xs"
                                >
                                  <FileCheck className="w-3.5 h-3.5 text-[#D9B76A]" />
                                  <span>Salin Kode DDC</span>
                                </button>
                                {isLibrarian && (
                                  <button
                                    onClick={() => handleOpenEditRef(selectedDetailNode)}
                                    className="py-1.5 px-3 rounded-xl border border-stone-300 bg-white text-xs font-semibold text-[#594A3B] hover:bg-stone-50"
                                  >
                                    Edit Master
                                  </button>
                                )}
                              </div>
                            </div>
                          ) : (
                            <div className="py-12 text-center text-[#594A3B] space-y-2">
                              <Binary className="w-8 h-8 text-[#D9B76A] mx-auto opacity-70" />
                              <p className="font-semibold text-xs text-[#211E19]">Belum ada notasi yang dipilih</p>
                              <p className="text-[11px] text-[#594A3B]">
                                Klik notasi di kolom kiri atau gunakan pencarian untuk melihat rincian bibliografi, dokumen sumber, dan halaman acuan.
                              </p>
                            </div>
                          )}
                        </div>
                      </div>
                    </div>
                  </div>
                )}
              </div>
            )}

            {/* ============================================================= */}
            {/* TAMPILAN 2: TABEL FLAT REFERENSI (DAFTAR PENUH ASLI)          */}
            {/* ============================================================= */}
            {refViewMode === 'flat' && (
              <div className="space-y-4">
                {/* Filter controls flat yang dipertahankan */}
                <div className="p-3 bg-[#FAF7F2] rounded-2xl border border-[#D9B76A]/20 flex flex-wrap items-center gap-3 text-xs">
                  <div className="relative flex-1 min-w-[200px]">
                    <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                    <input
                      type="text"
                      value={refSearchQuery}
                      onChange={(e) => setRefSearchQuery(e.target.value)}
                      placeholder="Cari notasi (080, 297) atau tajuk..."
                      className="w-full pl-8 pr-3 py-1.5 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none focus:border-[#174B35]"
                    />
                  </div>

                  <select
                    value={refAuthorityFilter}
                    onChange={(e) => setRefAuthorityFilter(e.target.value)}
                    className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none font-medium"
                  >
                    <option value="all">Semua Otoritas Scope</option>
                    <option value="international_standard">OCLC Standard (Internasional)</option>
                    <option value="national_adaptation">Perpusnas (Adaptasi Nasional)</option>
                    <option value="local_library">Kebijakan Lokal</option>
                  </select>

                  <select
                    value={refStatusFilter}
                    onChange={(e) => setRefStatusFilter(e.target.value)}
                    className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white text-xs focus:outline-none font-medium"
                  >
                    <option value="all">Semua Status</option>
                    <option value="verified">Verified</option>
                    <option value="pending_human_verification">Pending Verification</option>
                    <option value="deprecated">Deprecated</option>
                  </select>
                </div>

                {/* Table / List View yang dipertahankan */}
                {loadingRefs ? (
                  <div className="py-12 text-center text-gray-500">
                    <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
                    <span>Memuat master referensi DDC...</span>
                  </div>
                ) : references.length === 0 ? (
                  <div className="py-12 text-center text-[#594A3B]">
                    <Binary className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
                    <p className="font-bold text-sm text-[#211E19]">Tidak ada referensi yang sesuai dengan filter.</p>
                  </div>
                ) : (
                  <div className="space-y-2">
                    {references.map((ref) => {
                      const isOclc = ref.authority_scope === 'international_standard';
                      const isVerified = ref.reference_status === 'verified';

                      return (
                        <div
                          key={ref.id}
                          className="p-3.5 rounded-2xl bg-white border border-stone-200 hover:border-[#174B35] transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:shadow-2xs"
                        >
                          <div className="space-y-1">
                            <div className="flex items-center space-x-2">
                              <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                                {ref.ddc_code}
                              </span>
                              <span className="font-bold text-xs text-[#211E19]">
                                {ref.canonical_heading_id}
                              </span>
                              {ref.canonical_heading_en && (
                                <span className="text-[11px] text-gray-400 italic hidden sm:inline">
                                  ({ref.canonical_heading_en})
                                </span>
                              )}
                            </div>

                            <div className="flex flex-wrap items-center gap-2 text-[11px] text-gray-500">
                              <span className="flex items-center space-x-1">
                                {isOclc ? <Globe className="w-3 h-3 text-blue-600" /> : <Building2 className="w-3 h-3 text-emerald-600" />}
                                <span>
                                  {ref.source?.source_name || (
                                    ref.authority_scope === 'international_standard'
                                      ? 'OCLC Standard'
                                      : ref.authority_scope === 'national_adaptation'
                                      ? 'Perpusnas'
                                      : 'Kompilasi Naskah'
                                  )} (Ed. {ref.edition_version})
                                </span>
                              </span>
                              <span>&bull;</span>
                              <span>Level Notation {ref.notation_level}</span>
                              {ref.notes && (
                                <>
                                  <span>&bull;</span>
                                  <span className="text-stone-600 italic truncate max-w-[200px]">{ref.notes}</span>
                                </>
                              )}
                            </div>
                          </div>

                          <div className="flex items-center space-x-2 shrink-0 self-end sm:self-center">
                            <span className={`text-[10px] font-semibold px-2 py-0.5 rounded-md capitalize ${
                              isVerified ? 'bg-emerald-50 text-emerald-700 border border-emerald-200' : 'bg-amber-50 text-amber-800 border border-amber-200'
                            }`}>
                              {ref.reference_status}
                            </span>

                            <button
                              onClick={() => setDetailRef(ref)}
                              className="py-1 px-2.5 rounded-lg border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-stone-50"
                            >
                              Detail
                            </button>

                            {isLibrarian && (
                              <button
                                onClick={() => handleOpenEditRef(ref)}
                                className="p-1 rounded-lg text-blue-600 hover:bg-blue-50"
                                title="Edit Master Referensi"
                              >
                                <Edit className="w-4 h-4" />
                              </button>
                            )}
                          </div>
                        </div>
                      );
                    })}
                  </div>
                )}
              </div>
            )}
          </div>
        </div>
      )}

      {/* ======================================================================= */}
      {/* SEKSI TAB 3: PENGELOLAAN SUMBER OTORITAS (ddc_sources)                   */}
      {/* ======================================================================= */}
      {mainNavTab === 'sources' && (
        <div className="flex-1 min-h-0 overflow-y-auto lg:overflow-visible bg-white rounded-2xl lg:rounded-3xl border border-[#D9B76A]/20 shadow-sm p-4 sm:p-6 space-y-3 lg:space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pb-3 border-b border-gray-100">
            <div>
              <h3 className="font-bold text-sm text-[#174B35] flex items-center space-x-2">
                <Globe className="w-4 h-4 text-[#D9B76A]" />
                <span>Master Sumber Otoritas Bibliografi (`public.ddc_sources`)</span>
              </h3>
              <p className="text-xs text-[#594A3B] mt-0.5">
                Pencatatan resmi keabsahan dokumen sumber acuan (OCLC DDC 23 &amp; Perpusnas 2024)
              </p>
            </div>

            {isLibrarian && (
              <button
                onClick={handleOpenAddSource}
                className="py-2 px-3.5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-2xs self-start sm:self-auto"
              >
                <Plus className="w-4 h-4 text-[#D9B76A]" />
                <span>Tambah Sumber DDC</span>
              </button>
            )}
          </div>

          {loadingSources ? (
            <div className="py-12 text-center text-gray-500">
              <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#174B35] mb-2" />
              <span>Memuat data sumber otoritas DDC...</span>
            </div>
          ) : sources.length === 0 ? (
            <div className="py-12 text-center text-[#594A3B]">
              <Globe className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
              <p className="font-bold text-sm text-[#211E19]">Belum ada sumber otoritas tercatat.</p>
            </div>
          ) : (
            <div className="space-y-3">
              {sources.map((src) => (
                <div key={src.id} className="p-4 rounded-2xl bg-[#FAF7F2] border border-[#D9B76A]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex items-center space-x-2">
                      <span className="font-mono font-bold text-xs text-[#174B35] px-2 py-0.5 rounded-md bg-[#F5F0E6]">
                        {src.source_code}
                      </span>
                      <h4 className="font-bold text-xs text-[#211E19]">{src.source_name}</h4>
                      <span className={`text-[10px] px-2 py-0.5 rounded font-semibold ${
                        src.is_verified ? 'bg-emerald-100 text-emerald-800' : 'bg-amber-100 text-amber-800'
                      }`}>
                        {src.is_verified ? 'Dokumen Terverifikasi Fisik' : 'Belum Verifikasi Fisik'}
                      </span>
                    </div>

                    <p className="text-xs text-[#594A3B]">
                      Dokumen Resmi: <strong>{src.document_title}</strong> (Edisi: {src.edition_or_version})
                    </p>

                    <div className="flex flex-wrap items-center gap-3 text-[11px] text-gray-500 pt-1">
                      <span>Scope: <strong className="capitalize">{src.authority_scope}</strong></span>
                      {src.location_info && <span>&bull; Lokasi: {src.location_info}</span>}
                      {src.document_url && (
                        <a href={src.document_url} target="_blank" rel="noopener noreferrer" className="text-blue-600 hover:underline flex items-center space-x-0.5">
                          <span>Link Rujukan</span>
                          <ExternalLink className="w-3 h-3" />
                        </a>
                      )}
                    </div>
                  </div>

                  {isLibrarian && (
                    <button
                      onClick={() => handleOpenEditSource(src)}
                      className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white hover:bg-stone-50 text-xs font-semibold text-[#174B35] self-end sm:self-center"
                    >
                      Edit Sumber
                    </button>
                  )}
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {/* ======================================================================= */}
      {/* MODAL VERIFIKASI DDC BUKU (Dengan Tombol Cari Master DDC)               */}
      {/* ======================================================================= */}
      {selectedBook && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <FileCheck className="w-5 h-5 text-[#174B35]" />
                <h3 className="font-bold text-sm text-[#174B35]">Verifikasi Klasifikasi DDC Buku</h3>
              </div>
              <button onClick={() => setSelectedBook(null)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-3 rounded-xl bg-[#F5F0E6] text-xs space-y-0.5">
              <p className="font-bold text-[#211E19]">{selectedBook.title}</p>
              <p className="text-[#594A3B]">Penulis: {selectedBook.author}</p>
            </div>

            {verifyModalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-center space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 text-red-600" />
                <span>{verifyModalError}</span>
              </div>
            )}

            <form onSubmit={handleVerifySubmit} className="space-y-3">
              <div>
                <div className="flex items-center justify-between mb-1">
                  <label className="text-xs font-semibold text-[#211E19]">Nomor Notasi DDC</label>
                  <button
                    type="button"
                    onClick={() => setShowMasterDdcSelector(true)}
                    className="text-[11px] text-[#174B35] font-bold hover:underline flex items-center space-x-1"
                  >
                    <Search className="w-3 h-3 text-[#D9B76A]" />
                    <span>Cari dari Master DDC</span>
                  </button>
                </div>
                <input
                  type="text"
                  required={ddcStatus === 'verified'}
                  value={ddcNumber}
                  onChange={(e) => setDdcNumber(e.target.value)}
                  placeholder="813.54"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs font-mono focus:outline-none focus:border-[#174B35]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Label Subjek DDC</label>
                <input
                  type="text"
                  value={ddcSubject}
                  onChange={(e) => setDdcSubject(e.target.value)}
                  placeholder="Contoh: Kesusastraan Amerika"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#174B35]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Keputusan Status DDC</label>
                <select
                  value={ddcStatus}
                  onChange={(e) => setDdcStatus(e.target.value as DdcStatus)}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none capitalize font-semibold"
                >
                  <option value="verified">Verified (Terverifikasi Otoritatif)</option>
                  <option value="unverified">Unverified (Perlu Pemeriksaan Ulang)</option>
                  <option value="rejected">Rejected (Ditolak / Tidak Sesuai)</option>
                </select>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">
                  Sumber Rujukan Otoritatif Resmi
                </label>
                <input
                  type="text"
                  required={ddcStatus === 'verified'}
                  value={sourceName}
                  onChange={(e) => setSourceName(e.target.value)}
                  placeholder="Perpustakaan Nasional RI (Perpusnas) / WebDewey"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#174B35]"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setSelectedBook(null)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B]"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={submittingBookVerify}
                  className="py-2 px-4 rounded-xl bg-[#174B35] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingBookVerify ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>Simpan Verifikasi DDC</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal Master DDC Selector */}
      <DdcReferenceSelectorModal
        isOpen={showMasterDdcSelector}
        onClose={() => setShowMasterDdcSelector(false)}
        onSelectReference={handleSelectMasterDdcForBook}
        initialSearchQuery={ddcNumber || selectedBook?.title || ''}
      />

      {/* Modal Detail Referensi Master */}
      {detailRef && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Binary className="w-5 h-5 text-[#174B35]" />
                <h3 className="font-bold text-sm text-[#174B35]">Detail Master Referensi DDC</h3>
              </div>
              <button onClick={() => setDetailRef(null)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-4 rounded-2xl bg-[#FAF7F2] border border-[#D9B76A]/20 space-y-2 text-xs">
              <div className="flex items-center justify-between">
                <span className="font-mono font-bold text-base text-[#174B35]">{detailRef.ddc_code}</span>
                <span className="capitalize px-2 py-0.5 rounded font-semibold bg-emerald-100 text-emerald-800">
                  {detailRef.reference_status}
                </span>
              </div>
              <h4 className="font-bold text-sm text-[#211E19]">{detailRef.canonical_heading_id}</h4>
              {detailRef.canonical_heading_en && (
                <p className="text-gray-500 italic">{detailRef.canonical_heading_en}</p>
              )}
              <hr className="my-2 border-stone-200" />
              <div className="grid grid-cols-2 gap-2 text-stone-600">
                <div>Scope: <strong className="capitalize">{detailRef.authority_scope}</strong></div>
                <div>Edisi: <strong>{detailRef.edition_version}</strong></div>
                <div>Level Notasi: <strong>{detailRef.notation_level}</strong></div>
                <div>Aktif: <strong>{detailRef.is_active ? 'Ya' : 'Arsip'}</strong></div>
              </div>
              {detailRef.notes && (
                <div className="pt-2 text-stone-700 italic border-t border-stone-200">
                  Catatan: {detailRef.notes}
                </div>
              )}
            </div>

            <div className="flex justify-end pt-2">
              <button
                onClick={() => setDetailRef(null)}
                className="py-1.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B]"
              >
                Tutup
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Tambah / Edit Master Referensi DDC */}
      {showRefModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Binary className="w-5 h-5 text-[#174B35]" />
                <h3 className="font-bold text-sm text-[#174B35]">
                  {editingRef ? 'Edit Master Referensi DDC' : 'Tambah Master Referensi DDC Baru'}
                </h3>
              </div>
              <button onClick={() => setShowRefModal(false)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            {refModalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs">
                {refModalError}
              </div>
            )}

            <form onSubmit={handleRefFormSubmit} className="space-y-3">
              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Sumber Otoritas</label>
                <select
                  value={refFormData.source_id}
                  disabled={Boolean(editingRef)}
                  onChange={(e) => {
                    const src = sources.find(s => s.id === e.target.value);
                    setRefFormData({
                      ...refFormData,
                      source_id: e.target.value,
                      authority_scope: src?.authority_scope || 'international_standard',
                      edition_version: src?.edition_or_version || '23'
                    });
                  }}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none"
                >
                  <option value="">-- Tanpa Sumber Otoritas / Belum Ditentukan --</option>
                  {sources.map((s) => (
                    <option key={s.id} value={s.id}>{s.source_code} - {s.source_name}</option>
                  ))}
                </select>
              </div>

              <div className="grid grid-cols-2 gap-2">
                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Nomor Notasi DDC</label>
                  <input
                    type="text"
                    required
                    disabled={Boolean(editingRef)}
                    value={refFormData.ddc_code}
                    onChange={(e) => setRefFormData({ ...refFormData, ddc_code: e.target.value })}
                    placeholder="297.1"
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs font-mono focus:outline-none"
                  />
                </div>
                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Level Notasi (1-5)</label>
                  <input
                    type="number"
                    min={1}
                    max={5}
                    required
                    disabled={Boolean(editingRef)}
                    value={refFormData.notation_level}
                    onChange={(e) => setRefFormData({ ...refFormData, notation_level: Number(e.target.value) })}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                  />
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Tajuk Kanonikal Indonesia</label>
                <input
                  type="text"
                  required
                  value={refFormData.canonical_heading_id}
                  onChange={(e) => setRefFormData({ ...refFormData, canonical_heading_id: e.target.value })}
                  placeholder="Contoh: Sumber-sumber Agama Islam"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Tajuk Kanonikal Inggris (Opsional)</label>
                <input
                  type="text"
                  value={refFormData.canonical_heading_en}
                  onChange={(e) => setRefFormData({ ...refFormData, canonical_heading_en: e.target.value })}
                  placeholder="Sources of Islam"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Status Verifikasi Referensi</label>
                <select
                  value={refFormData.reference_status}
                  onChange={(e) => setRefFormData({ ...refFormData, reference_status: e.target.value as DdcReferenceStatus })}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none font-semibold"
                >
                  <option value="verified">Verified (Terverifikasi Otoritatif)</option>
                  <option value="pending_human_verification">Pending Human Verification</option>
                  <option value="deprecated">Deprecated</option>
                </select>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Catatan Rujukan</label>
                <textarea
                  rows={2}
                  value={refFormData.notes}
                  onChange={(e) => setRefFormData({ ...refFormData, notes: e.target.value })}
                  placeholder="Catatan rujukan dokumen atau batasan penggunaan..."
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowRefModal(false)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B]"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={submittingRef}
                  className="py-2 px-4 rounded-xl bg-[#174B35] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingRef ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>Simpan Referensi DDC</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal Tambah / Edit Sumber Otoritas */}
      {showSourceModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Globe className="w-5 h-5 text-[#174B35]" />
                <h3 className="font-bold text-sm text-[#174B35]">
                  {editingSource ? 'Edit Sumber Otoritas DDC' : 'Tambah Sumber Otoritas DDC Baru'}
                </h3>
              </div>
              <button onClick={() => setShowSourceModal(false)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            {sourceModalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs">
                {sourceModalError}
              </div>
            )}

            <form onSubmit={handleSourceFormSubmit} className="space-y-3">
              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Kode Unik Sumber</label>
                <input
                  type="text"
                  required
                  disabled={Boolean(editingSource)}
                  value={sourceFormData.source_code}
                  onChange={(e) => setSourceFormData({ ...sourceFormData, source_code: e.target.value })}
                  placeholder="OCLC_DDC23 / PERPUSNAS_2024"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs font-mono focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Nama Lembaga Otoritas</label>
                <input
                  type="text"
                  required
                  value={sourceFormData.source_name}
                  onChange={(e) => setSourceFormData({ ...sourceFormData, source_name: e.target.value })}
                  placeholder="OCLC Online Computer Library Center"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Judul Dokumen Resmi</label>
                <input
                  type="text"
                  required
                  value={sourceFormData.document_title}
                  onChange={(e) => setSourceFormData({ ...sourceFormData, document_title: e.target.value })}
                  placeholder="Dewey Decimal Classification Edition 23"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div className="grid grid-cols-2 gap-2">
                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Edisi / Versi</label>
                  <input
                    type="text"
                    required
                    value={sourceFormData.edition_or_version}
                    onChange={(e) => setSourceFormData({ ...sourceFormData, edition_or_version: e.target.value })}
                    placeholder="23 / 2024"
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                  />
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Scope Otoritas</label>
                  <select
                    value={sourceFormData.authority_scope}
                    onChange={(e) => setSourceFormData({ ...sourceFormData, authority_scope: e.target.value as DdcAuthorityScope })}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none"
                  >
                    <option value="international_standard">International Standard</option>
                    <option value="national_adaptation">National Adaptation</option>
                    <option value="local_library">Local Library</option>
                  </select>
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">URL Rujukan Resmi (Opsional)</label>
                <input
                  type="url"
                  value={sourceFormData.document_url}
                  onChange={(e) => setSourceFormData({ ...sourceFormData, document_url: e.target.value })}
                  placeholder="https://www.oclc.org/en/dewey.html"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div className="flex items-center space-x-2 pt-2">
                <input
                  type="checkbox"
                  id="is_verified_doc"
                  checked={sourceFormData.is_verified}
                  onChange={(e) => setSourceFormData({ ...sourceFormData, is_verified: e.target.checked })}
                  className="rounded text-[#174B35] focus:ring-[#174B35]"
                />
                <label htmlFor="is_verified_doc" className="text-xs font-semibold text-[#211E19] cursor-pointer">
                  Dokumen fisik/elektronik resmi telah diverifikasi keabsahannya
                </label>
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowSourceModal(false)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B]"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={submittingSource}
                  className="py-2 px-4 rounded-xl bg-[#174B35] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingSource ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>Simpan Sumber Otoritas</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal Laporan Resmi & Ekspor DDC */}
      <LibraryReportModal
        isOpen={showReportModal}
        onClose={() => setShowReportModal(false)}
        defaultTab="ddc"
        librarianProfile={profile}
        initialBooks={books}
      />
    </div>
  );
}
