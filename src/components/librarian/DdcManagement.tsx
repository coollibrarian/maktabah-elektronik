import React, { useState, useEffect, useMemo, useCallback, useDeferredValue } from 'react';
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
import { catalogService, FastDdcReference, extractDdcSourcePagesFast } from '../../services/catalogService';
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
import { Ddc3DCardCatalogCabinet } from './Ddc3DCardCatalogCabinet';
import { useAuth } from '../../contexts/AuthContext';
import { useLanguage } from '../../contexts/LanguageContext';

export function DdcManagement() {
  const { profile } = useAuth();
  const { t, isIndonesian } = useLanguage();
  const isLibrarian = profile?.role === 'librarian';

  // Navigation Sub-Tabs
  const [mainNavTab, setMainNavTab] = useState<'buku' | 'master_ref' | 'sources'>('buku');

  // Tab 1: Buku State
  const [books, setBooks] = useState<Book[]>([]);
  const [allCatalogBooks, setAllCatalogBooks] = useState<Book[]>([]);
  const [loadingBooks, setLoadingBooks] = useState(false);
  const [statusTab, setStatusTab] = useState<DdcStatus | 'all' | 'audit_log'>('unverified');
  const [bookSearchQuery, setBookSearchQuery] = useState('');

  // Tab 2: Master Referensi DDC State (Diinisialisasi sinkron 0ms dari cache/static)
  const [mainClasses, setMainClasses] = useState<DdcMainClass[]>(() =>
    catalogService.getInitialDdcMainClasses()
  );
  const [references, setReferences] = useState<DdcReference[]>([]);
  const [loadingRefs, setLoadingRefs] = useState(false);
  const [refSearchQuery, setRefSearchQuery] = useState('');
  const [refAuthorityFilter, setRefAuthorityFilter] = useState<string>('all');
  const [refStatusFilter, setRefStatusFilter] = useState<string>('all');
  const [refEditionFilter, setRefEditionFilter] = useState<string>('all');

  // Mode Tampilan: 10 Kelas Utama (Scrollable) vs Tabel Flat
  const [refViewMode, setRefViewMode] = useState<'hierarchy' | 'flat'>('hierarchy');

  // 10 Kelas Utama & Single Scrollable Page State
  const [selectedMainClassForScroll, setSelectedMainClassForScroll] = useState<DdcMainClass | null>(
    () => catalogService.getInitialDdcMainClasses()[0] || null
  );
  const [fullClassReferences, setFullClassReferences] = useState<DdcReference[]>(
    () => catalogService.getInstantDdcClassReferences('000') || []
  );
  const [loadingFullClassReferences, setLoadingFullClassReferences] = useState(false);
  const [fullClassSearchQuery, setFullClassSearchQuery] = useState('');
  const deferredFullClassSearchQuery = useDeferredValue(fullClassSearchQuery);
  const [selectedDetailNode, setSelectedDetailNode] = useState<DdcReference | null>(() => {
    const initialRefs = catalogService.getInstantDdcClassReferences('000');
    const initialMc = catalogService.getInitialDdcMainClasses()[0];
    return initialMc?.reference || (initialRefs && initialRefs[0]) || null;
  });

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
        if (!bookSearchQuery.trim()) {
          setAllCatalogBooks(res.books);
        }
      }
    } finally {
      setLoadingBooks(false);
    }
  };

  const loadAllCatalogBooksForCabinet = async () => {
    try {
      const res = await catalogService.getBooks({ pageSize: 200 });
      if (res.books) {
        setAllCatalogBooks(res.books);
      }
    } catch {
      // ignore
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
        if (!selectedMainClassForScroll && sortedMc.length > 0) {
          handleSelectMainClass(sortedMc[0]);
        }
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
  const extractSourcePages = useCallback(
    (notes?: string | null): { pdfPage?: string; wordPage?: string } | null => {
      return extractDdcSourcePagesFast(notes);
    },
    []
  );

  const handlePreloadMainClass = useCallback(
    (mc: DdcMainClass) => {
      const filterOpts = {
        authorityScope: refAuthorityFilter !== 'all' ? refAuthorityFilter : undefined,
        editionVersion: refEditionFilter !== 'all' ? refEditionFilter : undefined,
        referenceStatus: refStatusFilter !== 'all' ? refStatusFilter : undefined
      };
      const instant = catalogService.getInstantDdcClassReferences(mc.class_number, filterOpts);
      if (!instant) {
        void catalogService.getDdcClassFullReferences(mc.class_number, filterOpts);
      }
    },
    [refAuthorityFilter, refEditionFilter, refStatusFilter]
  );

  const handleSelectMainClass = useCallback(
    async (mc: DdcMainClass) => {
      setSelectedMainClassForScroll(mc);
      setFullClassSearchQuery('');

      const filterOpts = {
        authorityScope: refAuthorityFilter !== 'all' ? refAuthorityFilter : undefined,
        editionVersion: refEditionFilter !== 'all' ? refEditionFilter : undefined,
        referenceStatus: refStatusFilter !== 'all' ? refStatusFilter : undefined
      };

      // 1. Jalur SINKRON 0ms (Apabila kelas sudah ada di L1 RAM Cache)
      const instantHit = catalogService.getInstantDdcClassReferences(mc.class_number, filterOpts);
      if (instantHit && instantHit.length > 0) {
        setFullClassReferences(instantHit);
        setLoadingFullClassReferences(false);
        const rootRef = mc.reference || instantHit[0] || null;
        if (rootRef) setSelectedDetailNode(rootRef);
        return;
      }

      // 2. Jalur Asinkron (L2 IndexedDB ~2ms atau Parallel Fetch Supabase)
      setLoadingFullClassReferences(true);
      try {
        const res = await catalogService.getDdcClassFullReferences(mc.class_number, filterOpts);
        setFullClassReferences(res.references || []);
        const rootRef = mc.reference || (res.references ? res.references[0] : null);
        if (rootRef) setSelectedDetailNode(rootRef);
      } catch {
        setFullClassReferences([]);
      } finally {
        setLoadingFullClassReferences(false);
      }
    },
    [refAuthorityFilter, refEditionFilter, refStatusFilter]
  );

  const filteredFullClassReferences = useMemo(() => {
    const q = deferredFullClassSearchQuery.trim().toLowerCase();
    if (!q) return fullClassReferences;
    return fullClassReferences.filter((item: FastDdcReference) => {
      if (item._searchKey) {
        return item._searchKey.includes(q);
      }
      return (
        item.ddc_code?.toLowerCase().includes(q) ||
        item.canonical_heading_id?.toLowerCase().includes(q) ||
        item.canonical_heading_en?.toLowerCase().includes(q) ||
        item.notes?.toLowerCase().includes(q)
      );
    });
  }, [fullClassReferences, deferredFullClassSearchQuery]);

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

  // Load sources, full catalog book counts, and pre-warm 10 DDC classes (000-900) immediately on mount
  useEffect(() => {
    loadDdcSourcesData();
    loadAllCatalogBooksForCabinet();
    catalogService.prewarmDdcMasterCache();
    if (selectedMainClassForScroll && fullClassReferences.length === 0) {
      void handleSelectMainClass(selectedMainClassForScroll);
    }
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
        setVerifyModalError(
          isIndonesian
            ? 'Nomor DDC tidak valid. Format standar berupa 3 digit angka, misal: 297, 297.1, 813.54'
            : 'Invalid DDC number. Standard format is 3 digits, e.g., 297, 297.1, 813.54'
        );
        return;
      }
      if (!sourceName.trim()) {
        setVerifyModalError(
          isIndonesian
            ? 'Sumber otoritatif resmi (misal: Perpusnas / WebDewey) wajib dicantumkan untuk status Verified.'
            : 'Official authoritative source (e.g., National Library / WebDewey) is required for Verified status.'
        );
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
          message: isIndonesian
            ? `Klasifikasi DDC untuk "${selectedBook.title}" berhasil diperbarui menjadi ${ddcStatus}.`
            : `DDC classification for "${selectedBook.title}" updated to ${ddcStatus}.`
        });
        setSelectedBook(null);
        loadBooks();
      } else {
        setVerifyModalError(res.error || (isIndonesian ? 'Gagal menyimpan verifikasi DDC.' : 'Failed to save DDC verification.'));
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
      setRefModalError(
        isIndonesian
          ? 'Sumber rujukan otoritatif wajib dipilih untuk status Verified.'
          : 'Authoritative reference source is required for Verified status.'
      );
      return;
    }
    if (!refFormData.ddc_code.trim()) {
      setRefModalError(isIndonesian ? 'Nomor notasi DDC wajib diisi.' : 'DDC notation code is required.');
      return;
    }
    if (!refFormData.canonical_heading_id.trim()) {
      setRefModalError(isIndonesian ? 'Tajuk kanonikal Bahasa Indonesia wajib diisi.' : 'Indonesian canonical heading is required.');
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
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Referensi DDC "${refFormData.ddc_code}" berhasil diperbarui.`
              : `DDC reference "${refFormData.ddc_code}" updated successfully.`
          });
          setShowRefModal(false);
          loadDdcReferencesData();
          if (selectedMainClassForScroll) {
            handleSelectMainClass(selectedMainClassForScroll);
          }
        } else {
          setRefModalError(res.error || (isIndonesian ? 'Gagal memperbarui referensi.' : 'Failed to update reference.'));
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
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Referensi DDC baru "${refFormData.ddc_code}" berhasil ditambahkan.`
              : `New DDC reference "${refFormData.ddc_code}" added successfully.`
          });
          setShowRefModal(false);
          loadDdcReferencesData();
          if (selectedMainClassForScroll) {
            handleSelectMainClass(selectedMainClassForScroll);
          }
        } else {
          setRefModalError(res.error || (isIndonesian ? 'Gagal menambahkan referensi.' : 'Failed to add reference.'));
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
      setSourceModalError(isIndonesian ? 'Kode sumber unik (misal: OCLC_DDC23) wajib diisi.' : 'Unique source code (e.g., OCLC_DDC23) is required.');
      return;
    }
    if (!sourceFormData.source_name.trim()) {
      setSourceModalError(isIndonesian ? 'Nama lembaga sumber wajib diisi.' : 'Authority institution name is required.');
      return;
    }
    if (!sourceFormData.document_title.trim()) {
      setSourceModalError(isIndonesian ? 'Judul dokumen resmi wajib diisi.' : 'Official document title is required.');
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
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Sumber otoritas "${sourceFormData.source_code}" berhasil diperbarui.`
              : `Authority source "${sourceFormData.source_code}" updated successfully.`
          });
          setShowSourceModal(false);
          loadDdcSourcesData();
        } else {
          setSourceModalError(res.error || (isIndonesian ? 'Gagal memperbarui sumber DDC.' : 'Failed to update DDC source.'));
        }
      } else {
        const res = await catalogService.createDdcSource(sourceFormData);
        if (res.success) {
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Sumber otoritas baru "${sourceFormData.source_code}" berhasil ditambahkan.`
              : `New authority source "${sourceFormData.source_code}" added successfully.`
          });
          setShowSourceModal(false);
          loadDdcSourcesData();
        } else {
          setSourceModalError(res.error || (isIndonesian ? 'Gagal menambahkan sumber DDC.' : 'Failed to add DDC source.'));
        }
      }
    } finally {
      setSubmittingSource(false);
    }
  };

  return (
    <div className="w-full flex-1 flex flex-col justify-between gap-3 sm:gap-4 lg:gap-6 min-h-0">
      {/* Header Halaman Utama */}
      <div className="flex items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight flex items-center space-x-2">
            <Binary className="w-5 h-5 sm:w-6 sm:h-6 text-[#2EAF90] shrink-0" />
            <span className="truncate">{t('librarianDdcTitle')}</span>
          </h2>
          <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
            {t('librarianDdcSubtitle')}
          </p>
        </div>

        {/* Tombol Ekspor Laporan */}
        <div className="flex items-center space-x-2 shrink-0">
          <button
            onClick={() => setShowReportModal(true)}
            className="inline-flex items-center space-x-1.5 py-1.5 sm:py-2 px-2.5 sm:px-3.5 rounded-xl bg-white border border-[#2EAF90]/30 text-[11px] sm:text-xs font-semibold text-[#166554] hover:bg-gray-50 shadow-2xs transition-all cursor-pointer"
            title={isIndonesian ? 'Cetak atau unduh laporan audit klasifikasi DDC' : 'Print or download DDC classification audit report'}
          >
            <Printer className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span className="hidden sm:inline">{t('ddcExportBtn')}</span>
          </button>
        </div>
      </div>

      {/* Primary Navigation Tabs */}
      <div className="grid grid-cols-3 sm:flex sm:flex-wrap items-center gap-1 sm:gap-2 p-1 sm:p-1.5 bg-white border border-[#2EAF90]/20 rounded-2xl shadow-2xs text-[11px] sm:text-xs font-semibold shrink-0">
        <button
          onClick={() => setMainNavTab('buku')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'buku'
              ? 'bg-[#166554] text-white shadow-xs font-bold'
              : 'text-[#2E5244] hover:text-[#166554] hover:bg-stone-50'
          }`}
        >
          <FileCheck className="w-3.5 h-3.5 sm:w-4 sm:h-4 shrink-0" />
          <span className="truncate">{t('ddcTabCatalog')}</span>
        </button>

        <button
          onClick={() => setMainNavTab('master_ref')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'master_ref'
              ? 'bg-[#166554] text-white shadow-xs font-bold'
              : 'text-[#2E5244] hover:text-[#166554] hover:bg-stone-50'
          }`}
        >
          <Binary className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#2EAF90] shrink-0" />
          <span className="truncate">{t('ddcTabMaster')}</span>
        </button>

        <button
          onClick={() => setMainNavTab('sources')}
          className={`py-1.5 sm:py-2 px-2 sm:px-4 rounded-xl flex items-center justify-center space-x-1.5 transition-all cursor-pointer ${
            mainNavTab === 'sources'
              ? 'bg-[#166554] text-white shadow-xs font-bold'
              : 'text-[#2E5244] hover:text-[#166554] hover:bg-stone-50'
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
          <button onClick={() => setNotification(null)} className="text-xs underline font-semibold ml-2 shrink-0">
            {isIndonesian ? 'Tutup' : 'Close'}
          </button>
        </div>
      )}

      {/* ======================================================================= */}
      {/* SEKSI TAB 1: VERIFIKASI DDC KATALOG BUKU                                */}
      {/* ======================================================================= */}
      {mainNavTab === 'buku' && (
        <div className="flex flex-col gap-2.5 lg:block lg:space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 bg-white p-2.5 sm:p-3.5 rounded-2xl border border-[#2EAF90]/20 shadow-2xs shrink-0">
            {/* Filter Tab Status Buku */}
            <div className="flex flex-wrap gap-1 text-[11px] sm:text-xs font-semibold">
              <button
                onClick={() => setStatusTab('unverified')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'unverified' ? 'bg-[#166554] text-white shadow-2xs' : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                {isIndonesian ? 'Antrean' : 'Queue'}
              </button>
              <button
                onClick={() => setStatusTab('verified')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'verified' ? 'bg-[#166554] text-white shadow-2xs' : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                {isIndonesian ? 'Terverifikasi' : 'Verified'}
              </button>
              <button
                onClick={() => setStatusTab('rejected')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'rejected' ? 'bg-[#166554] text-white shadow-2xs' : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                {isIndonesian ? 'Ditolak' : 'Rejected'}
              </button>
              <button
                onClick={() => setStatusTab('all')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg transition-all ${
                  statusTab === 'all' ? 'bg-[#166554] text-white shadow-2xs' : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                {isIndonesian ? 'Semua' : 'All'}
              </button>
              <button
                onClick={() => setStatusTab('audit_log')}
                className={`py-1 sm:py-1.5 px-2.5 rounded-lg flex items-center space-x-1 transition-all ${
                  statusTab === 'audit_log' ? 'bg-[#2EAF90] text-[#166554] shadow-2xs font-bold' : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                <History className="w-3 h-3 sm:w-3.5 sm:h-3.5" />
                <span>{isIndonesian ? 'Log Audit' : 'Audit Log'}</span>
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
                  placeholder={isIndonesian ? 'Cari judul, pengarang, nomor...' : 'Search title, author, number...'}
                  className="w-full pl-8 pr-3 py-1.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
                />
              </div>
            )}
          </div>

          {statusTab !== 'audit_log' ? (
            /* Tabel / Card Buku */
            <div className="flex flex-col bg-white rounded-2xl lg:rounded-3xl border border-[#2EAF90]/20 shadow-sm overflow-hidden">
              {/* Responsive Cards for Mobile & Tablet */}
              <div className="xl:hidden p-2.5 sm:p-3.5">
                {loadingBooks ? (
                  <div className="py-12 px-4 text-center text-gray-500">
                    <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                    <span>{isIndonesian ? 'Memeriksa antrean klasifikasi DDC...' : 'Checking DDC classification queue...'}</span>
                  </div>
                ) : filteredBooks.length === 0 ? (
                  <div className="py-12 px-4 text-center text-[#2E5244]">
                    <Binary className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
                    <p className="font-bold text-sm text-[#0D3222]">
                      {isIndonesian ? 'Tidak ada buku dalam kategori status ini.' : 'No books in this status category.'}
                    </p>
                  </div>
                ) : (
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
                    {filteredBooks.map((b) => (
                      <div key={b.id} className="p-4 rounded-2xl bg-[#FAF7F0]/60 border border-[#2EAF90]/20 space-y-2.5 hover:bg-white hover:border-[#166554]/30 transition-all flex flex-col justify-between">
                        <div>
                          <div className="flex items-start justify-between gap-2">
                            <div className="min-w-0">
                              <h4 className="font-bold text-xs text-[#0D3222] line-clamp-1">{b.title}</h4>
                              <p className="text-[11px] text-[#2E5244] truncate">{isIndonesian ? 'Oleh:' : 'By:'} {b.author}</p>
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
                              <span className="text-[11px] text-gray-400">{isIndonesian ? 'Nomor DDC:' : 'DDC Number:'}</span>
                              <span className="font-mono font-bold text-[#166554]">{b.ddc_number || (isIndonesian ? 'Belum ada' : 'Not set')}</span>
                            </div>
                            <div className="flex items-center justify-between">
                              <span className="text-[11px] text-gray-400">{isIndonesian ? 'Subjek:' : 'Subject:'}</span>
                              <span className="text-[#2E5244] text-[11px] font-medium truncate max-w-[150px]">{b.ddc_subject_label || '-'}</span>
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
                            className="p-1.5 rounded-lg text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554] transition-all"
                            title={isIndonesian ? 'Lihat Riwayat Audit DDC' : 'View DDC Audit History'}
                          >
                            <History className="w-4 h-4" />
                          </button>
                          <button
                            onClick={() => handleOpenVerify(b)}
                            className="py-1.5 px-3 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-all shadow-2xs"
                          >
                            {isIndonesian ? 'Verifikasi DDC' : 'Verify DDC'}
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
                  <thead className="bg-[#FAF7F0] text-[#166554] font-bold border-b border-[#2EAF90]/20">
                    <tr>
                      <th className="py-3 px-4">{isIndonesian ? 'Judul & Penulis' : 'Title & Author'}</th>
                      <th className="py-3 px-4">{isIndonesian ? 'Nomor DDC' : 'DDC Number'}</th>
                      <th className="py-3 px-4">{isIndonesian ? 'Label Subjek' : 'Subject Label'}</th>
                      <th className="py-3 px-4">{isIndonesian ? 'Sumber Rujukan' : 'Reference Source'}</th>
                      <th className="py-3 px-4">{isIndonesian ? 'Status' : 'Status'}</th>
                      <th className="py-3 px-4 text-right">{isIndonesian ? 'Tindakan' : 'Actions'}</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-gray-100">
                    {loadingBooks ? (
                      <tr>
                        <td colSpan={6} className="py-12 text-center text-gray-500">
                          <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                          <span>{isIndonesian ? 'Memeriksa antrean klasifikasi DDC...' : 'Checking DDC classification queue...'}</span>
                        </td>
                      </tr>
                    ) : filteredBooks.length === 0 ? (
                      <tr>
                        <td colSpan={6} className="py-12 text-center text-[#2E5244]">
                          <Binary className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
                          <p className="font-bold text-sm text-[#0D3222]">
                            {isIndonesian ? 'Tidak ada buku dalam kategori status ini.' : 'No books in this status category.'}
                          </p>
                        </td>
                      </tr>
                    ) : (
                      filteredBooks.map((b) => (
                        <tr key={b.id} className="hover:bg-gray-50/70 transition-colors">
                          <td className="py-3 px-4">
                            <div className="font-bold text-[#0D3222]">{b.title}</div>
                            <div className="text-[11px] text-[#2E5244]">{isIndonesian ? 'Oleh:' : 'By:'} {b.author}</div>
                          </td>
                          <td className="py-3 px-4 font-mono font-bold text-[#166554]">
                            {b.ddc_number || <span className="text-gray-400 font-normal italic">{isIndonesian ? 'Belum ditentukan' : 'Not set'}</span>}
                            {b.ddc_reference_id && (
                              <div className="text-[10px] text-emerald-700 font-sans font-normal flex items-center space-x-1">
                                <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                                <span>Master Ref Linked</span>
                              </div>
                            )}
                          </td>
                          <td className="py-3 px-4 text-[#2E5244]">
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
                                className="p-1.5 rounded-lg text-[#2E5244] hover:bg-[#FAF7F0] hover:text-[#166554] transition-all"
                                title={isIndonesian ? 'Lihat Riwayat Audit DDC Buku Ini' : 'View DDC Audit History for This Book'}
                              >
                                <History className="w-4 h-4" />
                              </button>
                              <button
                                onClick={() => handleOpenVerify(b)}
                                className="py-1 px-3 rounded-lg bg-[#166554] text-white text-[11px] font-semibold hover:bg-[#0D3222] transition-all shadow-2xs"
                              >
                                {isIndonesian ? 'Verifikasi DDC' : 'Verify DDC'}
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
            <div className="bg-white rounded-2xl lg:rounded-3xl border border-[#2EAF90]/20 shadow-sm p-4 sm:p-6 space-y-3 lg:space-y-4">
              <div className="flex items-center justify-between pb-3 border-b border-gray-100">
                <div className="flex items-center space-x-2">
                  <ShieldCheck className="w-5 h-5 text-[#166554]" />
                  <h3 className="font-bold text-sm text-[#166554]">
                    {isIndonesian ? 'Log Audit Perubahan DDC (Append-Only)' : 'DDC Change Audit Log (Append-Only)'}
                  </h3>
                </div>
                <span className="text-[11px] text-gray-500 font-mono">
                  {isIndonesian ? `Total ${globalHistory.length} Catatan` : `Total ${globalHistory.length} Records`}
                </span>
              </div>

              {loadingGlobalHistory ? (
                <div className="py-12 text-center text-gray-500">
                  <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
                  <span>{isIndonesian ? 'Memuat jejak audit dari tabel ddc_change_history...' : 'Loading audit trail from ddc_change_history table...'}</span>
                </div>
              ) : globalHistory.length === 0 ? (
                <div className="py-12 text-center text-[#2E5244]">
                  <History className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
                  <p className="font-bold text-sm text-[#0D3222]">
                    {isIndonesian ? 'Belum ada riwayat audit DDC tercatat.' : 'No DDC audit history recorded yet.'}
                  </p>
                </div>
              ) : (
                <div className="space-y-3">
                  {globalHistory.map((item) => (
                    <div key={item.id} className="p-4 rounded-2xl bg-[#FAF7F0]/50 border border-[#2EAF90]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-[#FAF7F0]/80 transition-all">
                      <div className="space-y-1">
                        <div className="flex items-center space-x-2">
                          <span className="text-xs font-bold text-[#166554]">{item.action}</span>
                          <span className="text-gray-300">&bull;</span>
                          <span className="text-xs font-mono font-bold text-[#0D3222]">
                            {item.new_number || (isIndonesian ? 'Tanpa Nomor' : 'No Number')}
                          </span>
                          <span className="text-gray-400 text-xs">({item.new_status})</span>
                        </div>

                        {item.previous_number && (
                          <div className="text-[11px] text-gray-500 flex items-center space-x-1.5 font-mono">
                            <span>{isIndonesian ? 'Sebelumnya:' : 'Previous:'} {item.previous_number}</span>
                            <ArrowRight className="w-3 h-3 text-gray-400" />
                            <span className="text-emerald-700 font-bold">{item.new_number}</span>
                          </div>
                        )}

                        {item.notes && (
                          <p className="text-[11px] text-[#2E5244] italic">
                            {item.notes}
                          </p>
                        )}
                      </div>

                      <div className="text-right text-[11px] text-gray-500 shrink-0 space-y-0.5">
                        <div className="flex items-center sm:justify-end space-x-1 text-[#166554] font-semibold">
                          <User className="w-3.5 h-3.5" />
                          <span>{item.actor_name || (isIndonesian ? 'Pustakawan' : 'Librarian')}</span>
                        </div>
                        <div className="flex items-center sm:justify-end space-x-1">
                          <Calendar className="w-3.5 h-3.5 text-gray-400" />
                          <span>
                            {new Date(item.created_at).toLocaleString(isIndonesian ? 'id-ID' : 'en-US', {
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
        <div className="space-y-4 sm:space-y-6 pr-0.5">
          {/* 3D Dewey Card Catalog Cabinet (10 Kelas Utama DDC) */}
          <Ddc3DCardCatalogCabinet
            mainClasses={mainClasses}
            books={allCatalogBooks.length > 0 ? allCatalogBooks : books}
            selectedMainClass={selectedMainClassForScroll}
            onSelectMainClass={handleSelectMainClass}
            onPreloadMainClass={handlePreloadMainClass}
            onCloseDrawer={() => setSelectedMainClassForScroll(null)}
            fullClassReferences={filteredFullClassReferences}
            loadingFullClassReferences={loadingFullClassReferences}
            fullClassSearchQuery={fullClassSearchQuery}
            onFullClassSearchChange={setFullClassSearchQuery}
            selectedDetailNode={selectedDetailNode}
            onSelectDetailNode={setSelectedDetailNode}
            isLibrarian={isLibrarian}
            onOpenEditRef={handleOpenEditRef}
            onOpenAddChildRef={handleOpenAddChildRef}
            onOpenDetailModal={(ref) => setDetailRef(ref)}
            onOpenVerifyBook={handleOpenVerify}
            onOpenHistoryBook={handleOpenHistory}
            extractSourcePages={extractSourcePages}
          />
        </div>
      )}

      {/* ======================================================================= */}
      {/* SEKSI TAB 3: PENGELOLAAN SUMBER OTORITAS (ddc_sources)                   */}
      {/* ======================================================================= */}
      {mainNavTab === 'sources' && (
        <div className="bg-white rounded-2xl lg:rounded-3xl border border-[#2EAF90]/20 shadow-sm p-4 sm:p-6 space-y-3 lg:space-y-4">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pb-3 border-b border-gray-100">
            <div>
              <h3 className="font-bold text-sm text-[#166554] flex items-center space-x-2">
                <Globe className="w-4 h-4 text-[#2EAF90]" />
                <span>{isIndonesian ? 'Master Sumber Otoritas Bibliografi (`public.ddc_sources`)' : 'Master Bibliographic Authority Sources (`public.ddc_sources`)'}</span>
              </h3>
              <p className="text-xs text-[#2E5244] mt-0.5">
                {isIndonesian
                  ? 'Pencatatan resmi keabsahan dokumen sumber acuan (OCLC DDC 23 & Perpusnas 2024)'
                  : 'Official record of reference document validity (OCLC DDC 23 & Perpusnas 2024)'}
              </p>
            </div>

            {isLibrarian && (
              <button
                onClick={handleOpenAddSource}
                className="py-2 px-3.5 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-2xs self-start sm:self-auto"
              >
                <Plus className="w-4 h-4 text-[#2EAF90]" />
                <span>{isIndonesian ? 'Tambah Sumber DDC' : 'Add DDC Source'}</span>
              </button>
            )}
          </div>

          {loadingSources ? (
            <div className="py-12 text-center text-gray-500">
              <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#166554] mb-2" />
              <span>{isIndonesian ? 'Memuat data sumber otoritas DDC...' : 'Loading DDC authority sources...'}</span>
            </div>
          ) : sources.length === 0 ? (
            <div className="py-12 text-center text-[#2E5244]">
              <Globe className="w-10 h-10 text-[#2EAF90] mx-auto mb-2" />
              <p className="font-bold text-sm text-[#0D3222]">
                {isIndonesian ? 'Belum ada sumber otoritas tercatat.' : 'No authority sources recorded yet.'}
              </p>
            </div>
          ) : (
            <div className="space-y-3">
              {sources.map((src) => (
                <div key={src.id} className="p-4 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex items-center space-x-2">
                      <span className="font-mono font-bold text-xs text-[#166554] px-2 py-0.5 rounded-md bg-[#FAF7F0]">
                        {src.source_code}
                      </span>
                      <h4 className="font-bold text-xs text-[#0D3222]">{src.source_name}</h4>
                      <span className={`text-[10px] px-2 py-0.5 rounded font-semibold ${
                        src.is_verified ? 'bg-emerald-100 text-emerald-800' : 'bg-amber-100 text-amber-800'
                      }`}>
                        {src.is_verified
                          ? (isIndonesian ? 'Dokumen Terverifikasi Fisik' : 'Verified Physical Document')
                          : (isIndonesian ? 'Belum Verifikasi Fisik' : 'Unverified Physical Document')}
                      </span>
                    </div>

                    <p className="text-xs text-[#2E5244]">
                      {isIndonesian ? 'Dokumen Resmi:' : 'Official Document:'} <strong>{src.document_title}</strong> ({isIndonesian ? 'Edisi:' : 'Edition:'} {src.edition_or_version})
                    </p>

                    <div className="flex flex-wrap items-center gap-3 text-[11px] text-gray-500 pt-1">
                      <span>Scope: <strong className="capitalize">{src.authority_scope}</strong></span>
                      {src.location_info && <span>&bull; {isIndonesian ? 'Lokasi:' : 'Location:'} {src.location_info}</span>}
                      {src.document_url && (
                        <a href={src.document_url} target="_blank" rel="noopener noreferrer" className="text-blue-600 hover:underline flex items-center space-x-0.5">
                          <span>{isIndonesian ? 'Link Rujukan' : 'Reference Link'}</span>
                          <ExternalLink className="w-3 h-3" />
                        </a>
                      )}
                    </div>
                  </div>

                  {isLibrarian && (
                    <button
                      onClick={() => handleOpenEditSource(src)}
                      className="py-1.5 px-3 rounded-xl border border-gray-200 bg-white hover:bg-stone-50 text-xs font-semibold text-[#166554] self-end sm:self-center"
                    >
                      {isIndonesian ? 'Edit Sumber' : 'Edit Source'}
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
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-lg w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-[#2EAF90]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <FileCheck className="w-5 h-5 text-[#166554]" />
                <h3 className="font-bold text-sm text-[#166554]">
                  {isIndonesian ? 'Verifikasi Klasifikasi DDC Buku' : 'Verify Book DDC Classification'}
                </h3>
              </div>
              <button onClick={() => setSelectedBook(null)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-3 rounded-xl bg-[#FAF7F0] text-xs space-y-0.5">
              <p className="font-bold text-[#0D3222]">{selectedBook.title}</p>
              <p className="text-[#2E5244]">{isIndonesian ? 'Penulis:' : 'Author:'} {selectedBook.author}</p>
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
                  <label className="text-xs font-semibold text-[#0D3222]">
                    {isIndonesian ? 'Nomor Notasi DDC' : 'DDC Notation Number'}
                  </label>
                  <button
                    type="button"
                    onClick={() => setShowMasterDdcSelector(true)}
                    className="text-[11px] text-[#166554] font-bold hover:underline flex items-center space-x-1"
                  >
                    <Search className="w-3 h-3 text-[#2EAF90]" />
                    <span>{isIndonesian ? 'Cari dari Master DDC' : 'Search Master DDC'}</span>
                  </button>
                </div>
                <input
                  type="text"
                  required={ddcStatus === 'verified'}
                  value={ddcNumber}
                  onChange={(e) => setDdcNumber(e.target.value)}
                  placeholder="813.54"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs font-mono focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Label Subjek DDC' : 'DDC Subject Label'}
                </label>
                <input
                  type="text"
                  value={ddcSubject}
                  onChange={(e) => setDdcSubject(e.target.value)}
                  placeholder={isIndonesian ? 'Contoh: Kesusastraan Amerika' : 'e.g., American Literature'}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Keputusan Status DDC' : 'DDC Status Decision'}
                </label>
                <select
                  value={ddcStatus}
                  onChange={(e) => setDdcStatus(e.target.value as DdcStatus)}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none capitalize font-semibold"
                >
                  <option value="verified">{isIndonesian ? 'Verified (Terverifikasi Otoritatif)' : 'Verified (Authoritatively Verified)'}</option>
                  <option value="unverified">{isIndonesian ? 'Unverified (Perlu Pemeriksaan Ulang)' : 'Unverified (Needs Review)'}</option>
                  <option value="rejected">{isIndonesian ? 'Rejected (Ditolak / Tidak Sesuai)' : 'Rejected (Invalid / Mismatched)'}</option>
                </select>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Sumber Rujukan Otoritatif Resmi' : 'Official Authoritative Reference Source'}
                </label>
                <input
                  type="text"
                  required={ddcStatus === 'verified'}
                  value={sourceName}
                  onChange={(e) => setSourceName(e.target.value)}
                  placeholder="Perpustakaan Nasional RI (Perpusnas) / WebDewey"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setSelectedBook(null)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244]"
                >
                  {isIndonesian ? 'Batal' : 'Cancel'}
                </button>
                <button
                  type="submit"
                  disabled={submittingBookVerify}
                  className="py-2 px-4 rounded-xl bg-[#166554] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingBookVerify ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>{isIndonesian ? 'Simpan Verifikasi DDC' : 'Save DDC Verification'}</span>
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
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-lg w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-[#2EAF90]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Binary className="w-5 h-5 text-[#166554]" />
                <h3 className="font-bold text-sm text-[#166554]">
                  {isIndonesian ? 'Detail Master Referensi DDC' : 'Master DDC Reference Details'}
                </h3>
              </div>
              <button onClick={() => setDetailRef(null)} className="text-gray-400 hover:text-gray-700">
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="p-4 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/20 space-y-2 text-xs">
              <div className="flex items-center justify-between">
                <span className="font-mono font-bold text-base text-[#166554]">{detailRef.ddc_code}</span>
                <span className="capitalize px-2 py-0.5 rounded font-semibold bg-emerald-100 text-emerald-800">
                  {detailRef.reference_status}
                </span>
              </div>
              <h4 className="font-bold text-sm text-[#0D3222]">{detailRef.canonical_heading_id}</h4>
              {detailRef.canonical_heading_en && (
                <p className="text-gray-500 italic">{detailRef.canonical_heading_en}</p>
              )}
              <hr className="my-2 border-stone-200" />
              <div className="grid grid-cols-2 gap-2 text-stone-600">
                <div>Scope: <strong className="capitalize">{detailRef.authority_scope}</strong></div>
                <div>{isIndonesian ? 'Edisi:' : 'Edition:'} <strong>{detailRef.edition_version}</strong></div>
                <div>{isIndonesian ? 'Level Notasi:' : 'Notation Level:'} <strong>{detailRef.notation_level}</strong></div>
                <div>{isIndonesian ? 'Aktif:' : 'Active:'} <strong>{detailRef.is_active ? (isIndonesian ? 'Ya' : 'Yes') : (isIndonesian ? 'Arsip' : 'Archived')}</strong></div>
              </div>
              {detailRef.notes && (
                <div className="pt-2 text-stone-700 italic border-t border-stone-200">
                  {isIndonesian ? 'Catatan:' : 'Notes:'} {detailRef.notes}
                </div>
              )}
            </div>

            <div className="flex justify-end pt-2">
              <button
                onClick={() => setDetailRef(null)}
                className="py-1.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244]"
              >
                {isIndonesian ? 'Tutup' : 'Close'}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Tambah / Edit Master Referensi DDC */}
      {showRefModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-lg w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-[#2EAF90]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Binary className="w-5 h-5 text-[#166554]" />
                <h3 className="font-bold text-sm text-[#166554]">
                  {editingRef
                    ? (isIndonesian ? 'Edit Master Referensi DDC' : 'Edit Master DDC Reference')
                    : (isIndonesian ? 'Tambah Master Referensi DDC Baru' : 'Add New Master DDC Reference')}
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Sumber Otoritas' : 'Authority Source'}
                </label>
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
                  <option value="">{isIndonesian ? '-- Tanpa Sumber Otoritas / Belum Ditentukan --' : '-- No Authority Source / Unspecified --'}</option>
                  {sources.map((s) => (
                    <option key={s.id} value={s.id}>{s.source_code} - {s.source_name}</option>
                  ))}
                </select>
              </div>

              <div className="grid grid-cols-2 gap-2">
                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Nomor Notasi DDC' : 'DDC Notation Code'}
                  </label>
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
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Level Notasi (1-5)' : 'Notation Level (1-5)'}
                  </label>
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Tajuk Kanonikal Indonesia' : 'Indonesian Canonical Heading'}
                </label>
                <input
                  type="text"
                  required
                  value={refFormData.canonical_heading_id}
                  onChange={(e) => setRefFormData({ ...refFormData, canonical_heading_id: e.target.value })}
                  placeholder={isIndonesian ? 'Contoh: Sumber-sumber Agama Islam' : 'e.g., Sumber-sumber Agama Islam'}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Tajuk Kanonikal Inggris (Opsional)' : 'English Canonical Heading (Optional)'}
                </label>
                <input
                  type="text"
                  value={refFormData.canonical_heading_en}
                  onChange={(e) => setRefFormData({ ...refFormData, canonical_heading_en: e.target.value })}
                  placeholder="Sources of Islam"
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Status Verifikasi Referensi' : 'Reference Verification Status'}
                </label>
                <select
                  value={refFormData.reference_status}
                  onChange={(e) => setRefFormData({ ...refFormData, reference_status: e.target.value as DdcReferenceStatus })}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs bg-white focus:outline-none font-semibold"
                >
                  <option value="verified">{isIndonesian ? 'Verified (Terverifikasi Otoritatif)' : 'Verified (Authoritatively Verified)'}</option>
                  <option value="pending_human_verification">Pending Human Verification</option>
                  <option value="deprecated">Deprecated</option>
                </select>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Catatan Rujukan' : 'Reference Notes'}
                </label>
                <textarea
                  rows={2}
                  value={refFormData.notes}
                  onChange={(e) => setRefFormData({ ...refFormData, notes: e.target.value })}
                  placeholder={isIndonesian ? 'Catatan rujukan dokumen atau batasan penggunaan...' : 'Document reference notes or usage scope...'}
                  className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs focus:outline-none"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowRefModal(false)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244]"
                >
                  {isIndonesian ? 'Batal' : 'Cancel'}
                </button>
                <button
                  type="submit"
                  disabled={submittingRef}
                  className="py-2 px-4 rounded-xl bg-[#166554] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingRef ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>{isIndonesian ? 'Simpan Referensi DDC' : 'Save DDC Reference'}</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal Tambah / Edit Sumber Otoritas */}
      {showSourceModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-3xl max-w-lg w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-2xl border border-[#2EAF90]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <Globe className="w-5 h-5 text-[#166554]" />
                <h3 className="font-bold text-sm text-[#166554]">
                  {editingSource
                    ? (isIndonesian ? 'Edit Sumber Otoritas DDC' : 'Edit DDC Authority Source')
                    : (isIndonesian ? 'Tambah Sumber Otoritas DDC Baru' : 'Add New DDC Authority Source')}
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Kode Unik Sumber' : 'Unique Source Code'}
                </label>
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Nama Lembaga Otoritas' : 'Authority Institution Name'}
                </label>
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Judul Dokumen Resmi' : 'Official Document Title'}
                </label>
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
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Edisi / Versi' : 'Edition / Version'}
                  </label>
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
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Scope Otoritas' : 'Authority Scope'}
                  </label>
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
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'URL Rujukan Resmi (Opsional)' : 'Official Reference URL (Optional)'}
                </label>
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
                  className="rounded text-[#166554] focus:ring-[#166554]"
                />
                <label htmlFor="is_verified_doc" className="text-xs font-semibold text-[#0D3222] cursor-pointer">
                  {isIndonesian
                    ? 'Dokumen fisik/elektronik resmi telah diverifikasi keabsahannya'
                    : 'Official physical/electronic document has been verified'}
                </label>
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowSourceModal(false)}
                  className="py-2 px-3.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244]"
                >
                  {isIndonesian ? 'Batal' : 'Cancel'}
                </button>
                <button
                  type="submit"
                  disabled={submittingSource}
                  className="py-2 px-4 rounded-xl bg-[#166554] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50"
                >
                  {submittingSource ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5" />}
                  <span>{isIndonesian ? 'Simpan Sumber Otoritas' : 'Save Authority Source'}</span>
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
