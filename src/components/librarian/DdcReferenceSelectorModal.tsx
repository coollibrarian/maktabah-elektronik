import React, { useState, useEffect, useMemo } from 'react';
import { 
  Search, 
  X, 
  Binary, 
  CheckCircle2, 
  AlertTriangle, 
  Loader2, 
  Globe, 
  Building2, 
  Filter, 
  Info,
  ChevronLeft,
  FolderTree,
  Check
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { DdcReference, DdcMainClass } from '../../types/database';
import { useLanguage } from '../../contexts/LanguageContext';

interface DdcReferenceSelectorModalProps {
  isOpen: boolean;
  onClose: () => void;
  onSelectReference: (ref: DdcReference) => void;
  initialSearchQuery?: string;
}

export function DdcReferenceSelectorModal({
  isOpen,
  onClose,
  onSelectReference,
  initialSearchQuery = ''
}: DdcReferenceSelectorModalProps) {
  const { isIndonesian } = useLanguage();
  // Tab & Filters
  const [activeTab, setActiveTab] = useState<'search' | 'main_classes'>('search');
  const [searchInput, setSearchInput] = useState(initialSearchQuery);
  const [debouncedQuery, setDebouncedQuery] = useState(initialSearchQuery);
  const [authorityScope, setAuthorityScope] = useState<string>('all');
  const [referenceStatus, setReferenceStatus] = useState<string>('all');

  // Search Results
  const [references, setReferences] = useState<DdcReference[]>([]);
  const [totalCount, setTotalCount] = useState<number>(0);
  const [loadingSearch, setLoadingSearch] = useState(false);
  const [searchError, setSearchError] = useState<string | null>(null);

  // 10 Main Classes & Single Scrollable Page View
  const [mainClasses, setMainClasses] = useState<DdcMainClass[]>([]);
  const [loadingMainClasses, setLoadingMainClasses] = useState(false);
  const [selectedMainClass, setSelectedMainClass] = useState<DdcMainClass | null>(null);
  const [classFullReferences, setClassFullReferences] = useState<DdcReference[]>([]);
  const [loadingClassReferences, setLoadingClassReferences] = useState(false);
  const [classSearchFilter, setClassSearchFilter] = useState('');

  // Debounce search query 250ms
  useEffect(() => {
    const timer = setTimeout(() => {
      setDebouncedQuery(searchInput);
    }, 250);
    return () => clearTimeout(timer);
  }, [searchInput]);

  // Load Search References
  const loadReferences = async (queryText: string) => {
    setLoadingSearch(true);
    setSearchError(null);
    try {
      const res = await catalogService.getDdcReferences({
        searchQuery: queryText,
        authorityScope: authorityScope !== 'all' ? authorityScope : undefined,
        referenceStatus: referenceStatus !== 'all' ? referenceStatus : undefined,
        pageSize: 100
      });
      if (res.error) {
        setSearchError(res.error);
      } else {
        setReferences(res.references || []);
        setTotalCount(res.count || (res.references ? res.references.length : 0));
      }
    } catch {
      setSearchError(isIndonesian ? 'Gagal memuat referensi DDC' : 'Failed to load DDC references');
    } finally {
      setLoadingSearch(false);
    }
  };

  // Load 10 Main Classes
  const loadMainClasses = async () => {
    setLoadingMainClasses(true);
    try {
      const res = await catalogService.getDdcMainClasses();
      if (res.mainClasses) {
        setMainClasses(res.mainClasses);
      }
    } catch {
      // Ignored
    } finally {
      setLoadingMainClasses(false);
    }
  };

  // Reset & Initialize on Open
  useEffect(() => {
    if (isOpen) {
      setSearchInput(initialSearchQuery);
      setDebouncedQuery(initialSearchQuery);
      setSelectedMainClass(null);
      setClassFullReferences([]);
      setClassSearchFilter('');
      loadMainClasses();
    }
  }, [isOpen, initialSearchQuery]);

  // Trigger search when query or filters change
  useEffect(() => {
    if (isOpen && activeTab === 'search') {
      loadReferences(debouncedQuery);
    }
  }, [isOpen, debouncedQuery, authorityScope, referenceStatus, activeTab]);

  // Handle Selection of a Main Class (Loads Full Scrollable List)
  const handleSelectMainClass = async (mc: DdcMainClass) => {
    setSelectedMainClass(mc);
    setClassSearchFilter('');
    setLoadingClassReferences(true);
    try {
      const res = await catalogService.getDdcClassFullReferences(mc.class_number);
      setClassFullReferences(res.references || []);
    } catch {
      setClassFullReferences([]);
    } finally {
      setLoadingClassReferences(false);
    }
  };

  // Filtered references in the single scrollable view
  const filteredClassReferences = useMemo(() => {
    if (!classSearchFilter.trim()) return classFullReferences;
    const q = classSearchFilter.trim().toLowerCase();
    return classFullReferences.filter(item => 
      item.ddc_code?.toLowerCase().includes(q) ||
      item.canonical_heading_id?.toLowerCase().includes(q) ||
      item.canonical_heading_en?.toLowerCase().includes(q) ||
      item.notes?.toLowerCase().includes(q)
    );
  }, [classFullReferences, classSearchFilter]);

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
      <div className="bg-white rounded-3xl max-w-4xl w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[92dvh] flex flex-col shadow-2xl border border-[#2EAF90]/20 overflow-hidden animate-in fade-in zoom-in-95 duration-150">
        
        {/* Header Modal */}
        <div className="p-4 sm:p-5 border-b border-gray-100 flex items-center justify-between bg-[#FAF7F0]">
          <div className="flex items-center space-x-3">
            <div className="p-2.5 rounded-2xl bg-[#166554] text-white shadow-xs">
              <Binary className="w-5 h-5 text-[#2EAF90]" />
            </div>
            <div>
              <div className="flex items-center space-x-2">
                <h3 className="font-bold text-sm sm:text-base text-[#166554]">
                  {isIndonesian ? 'Cari & Pilih Referensi Master DDC' : 'Search & Select Master DDC Reference'}
                </h3>
                <span className="text-[10px] font-semibold px-2 py-0.5 rounded-full bg-[#166554]/10 text-[#166554]">
                  {isIndonesian ? 'Edisi 23' : 'Edition 23'}
                </span>
              </div>
              <p className="text-[11px] text-[#2E5244] line-clamp-1">
                {isIndonesian
                  ? 'Pilih notasi resmi dari standar OCLC DDC 23 atau adaptasi Perpusnas untuk mengklasifikasikan buku'
                  : 'Select official notation from OCLC DDC 23 standard or National Library adaptation to classify books'}
              </p>
            </div>
          </div>
          <button 
            onClick={onClose}
            className="p-1.5 rounded-full hover:bg-stone-200/60 text-gray-400 hover:text-gray-700 transition-colors"
            title={isIndonesian ? 'Tutup (Esc)' : 'Close (Esc)'}
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Tab & Filter Bar */}
        <div className="p-4 border-b border-stone-100 space-y-3 bg-white">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            {/* Tabs */}
            <div className="flex items-center space-x-1 p-1 bg-stone-100/90 rounded-xl text-xs font-semibold w-fit">
              <button
                onClick={() => setActiveTab('search')}
                className={`flex items-center space-x-1.5 py-1.5 px-3.5 rounded-lg transition-all ${
                  activeTab === 'search' 
                    ? 'bg-[#166554] text-white shadow-xs' 
                    : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                <Search className="w-3.5 h-3.5" />
                <span>{isIndonesian ? 'Pencarian Notasi DDC' : 'Search DDC Notations'}</span>
              </button>
              <button
                onClick={() => {
                  setActiveTab('main_classes');
                  setSelectedMainClass(null);
                }}
                className={`flex items-center space-x-1.5 py-1.5 px-3.5 rounded-lg transition-all ${
                  activeTab === 'main_classes' 
                    ? 'bg-[#166554] text-white shadow-xs' 
                    : 'text-[#2E5244] hover:text-[#166554]'
                }`}
              >
                <FolderTree className="w-3.5 h-3.5" />
                <span>{isIndonesian ? '10 Kelas Utama DDC' : '10 DDC Main Classes'}</span>
              </button>
            </div>

            {/* Filter Dropdowns (for Search Tab) */}
            {activeTab === 'search' && (
              <div className="flex flex-wrap items-center gap-2 text-xs">
                <div className="flex items-center space-x-1">
                  <Filter className="w-3.5 h-3.5 text-gray-400" />
                  <select
                    value={authorityScope}
                    onChange={(e) => setAuthorityScope(e.target.value)}
                    className="px-2.5 py-1.5 rounded-lg border border-gray-200 bg-white font-medium text-xs focus:outline-none focus:border-[#166554]"
                  >
                    <option value="all">{isIndonesian ? 'Semua Otoritas' : 'All Authorities'}</option>
                    <option value="international_standard">{isIndonesian ? 'OCLC Standard (Internasional)' : 'OCLC Standard (International)'}</option>
                    <option value="national_adaptation">{isIndonesian ? 'Perpusnas (Adaptasi Nasional)' : 'National Library Adaptation'}</option>
                    <option value="local_library">{isIndonesian ? 'Kebijakan Lokal Perpustakaan' : 'Local Library Policy'}</option>
                  </select>
                </div>

                <select
                  value={referenceStatus}
                  onChange={(e) => setReferenceStatus(e.target.value)}
                  className="px-2.5 py-1.5 rounded-lg border border-gray-200 bg-white font-medium text-xs focus:outline-none focus:border-[#166554]"
                >
                  <option value="all">{isIndonesian ? 'Semua Status' : 'All Statuses'}</option>
                  <option value="verified">{isIndonesian ? 'Terverifikasi (Verified)' : 'Verified'}</option>
                  <option value="pending_human_verification">{isIndonesian ? 'Menunggu Pemeriksaan (Pending)' : 'Pending Verification'}</option>
                </select>
              </div>
            )}
          </div>

          {/* Search Input Bar (in Search Tab) */}
          {activeTab === 'search' && (
            <div className="relative">
              <Search className="w-4 h-4 text-gray-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                value={searchInput}
                onChange={(e) => setSearchInput(e.target.value)}
                placeholder={
                  isIndonesian
                    ? 'Ketik nomor notasi (misal: 297, 912.598) atau tajuk subjek (misal: Komputer, Sejarah, Peta, Banda Aceh)...'
                    : 'Type notation code (e.g., 297, 912.598) or subject heading (e.g., Computer, History, Maps)...'
                }
                className="w-full pl-10 pr-9 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] placeholder:text-gray-400 focus:outline-none focus:border-[#166554] focus:ring-1 focus:ring-[#166554]"
                autoFocus
              />
              {searchInput && (
                <button
                  onClick={() => setSearchInput('')}
                  className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
                  title={isIndonesian ? 'Hapus kata kunci' : 'Clear keyword'}
                >
                  <X className="w-4 h-4" />
                </button>
              )}
            </div>
          )}
        </div>

        {/* Content Body */}
        <div className="flex-1 min-h-0 sm:min-h-[280px] overflow-y-auto overscroll-contain p-4 space-y-3">
          {searchError && (
            <div className="p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-center space-x-2">
              <AlertTriangle className="w-4 h-4 shrink-0 text-red-600" />
              <span>{searchError}</span>
            </div>
          )}

          {/* TAB 1: PENCARIAN NOTASI */}
          {activeTab === 'search' && (
            <>
              {loadingSearch ? (
                <div className="py-16 text-center text-gray-500 space-y-2">
                  <Loader2 className="w-7 h-7 animate-spin mx-auto text-[#166554]" />
                  <p className="text-xs font-semibold text-[#166554]">
                    {isIndonesian ? 'Mencari referensi notasi DDC...' : 'Searching DDC notation references...'}
                  </p>
                  <p className="text-[11px] text-gray-400">
                    {isIndonesian ? 'Menyaring 14.000+ data referensi resmi' : 'Filtering 14,000+ official reference records'}
                  </p>
                </div>
              ) : references.length === 0 ? (
                <div className="py-16 text-center text-[#2E5244] space-y-2">
                  <div className="w-12 h-12 rounded-full bg-[#FAF7F0] border border-[#2EAF90]/30 flex items-center justify-center mx-auto text-[#2EAF90]">
                    <Binary className="w-6 h-6" />
                  </div>
                  <p className="font-bold text-sm text-[#0D3222]">
                    {isIndonesian ? 'Tidak ada referensi DDC yang cocok.' : 'No matching DDC references found.'}
                  </p>
                  <p className="text-xs text-gray-400 max-w-md mx-auto">
                    {isIndonesian ? (
                      <>
                        Coba sesuaikan kata kunci (misal: "Sejarah", "Filsafat", "297") atau jelajahi melalui tab <strong>10 Kelas Utama DDC</strong>.
                      </>
                    ) : (
                      <>
                        Try adjusting your keyword (e.g., "History", "Philosophy", "297") or browse via the <strong>10 DDC Main Classes</strong> tab.
                      </>
                    )}
                  </p>
                </div>
              ) : (
                <div className="space-y-2">
                  <div className="flex items-center justify-between text-[11px] text-[#2E5244] px-1 pb-1">
                    <span>
                      {isIndonesian ? (
                        <>Ditemukan <strong>{totalCount}</strong> referensi DDC</>
                      ) : (
                        <>Found <strong>{totalCount}</strong> DDC references</>
                      )}
                    </span>
                    <span className="text-gray-400 italic">
                      {isIndonesian ? 'Klik kartu atau tombol "Pilih" untuk memilih notasi' : 'Click card or "Select" button to choose notation'}
                    </span>
                  </div>

                  {references.map((ref) => {
                    const isVerified = ref.reference_status === 'verified';
                    const isOclc = ref.authority_scope === 'international_standard';

                    return (
                      <div
                        key={ref.id || ref.ddc_code}
                        onClick={() => onSelectReference(ref)}
                        className={`p-3.5 rounded-2xl border transition-all cursor-pointer flex flex-col sm:flex-row sm:items-center justify-between gap-3 group ${
                          isVerified 
                            ? 'bg-white border-stone-200 hover:border-[#166554] hover:bg-[#FAF7F0]/40 hover:shadow-xs' 
                            : 'bg-amber-50/40 border-amber-200/70 hover:border-amber-400'
                        }`}
                      >
                        <div className="space-y-1.5 flex-1 min-w-0">
                          <div className="flex flex-wrap items-center gap-2">
                            <span className="font-mono font-bold text-sm text-[#166554] px-2.5 py-0.5 rounded-lg bg-[#FAF7F0] border border-[#2EAF90]/30 group-hover:border-[#166554]/40 transition-colors">
                              {ref.ddc_code}
                            </span>
                            <span className="font-bold text-xs text-[#0D3222]">
                              {ref.canonical_heading_id}
                            </span>
                            {ref.canonical_heading_en && (
                              <span className="text-[11px] text-gray-400 italic hidden md:inline">
                                ({ref.canonical_heading_en})
                              </span>
                            )}
                          </div>

                          <div className="flex flex-wrap items-center gap-2 text-[11px] text-gray-500">
                            <span className="flex items-center space-x-1">
                              {isOclc ? (
                                <Globe className="w-3 h-3 text-blue-600 shrink-0" />
                              ) : (
                                <Building2 className="w-3 h-3 text-emerald-600 shrink-0" />
                              )}
                              <span>{isOclc ? 'OCLC DDC 23' : 'Perpusnas'}</span>
                            </span>
                            <span>&bull;</span>
                            <span className="px-1.5 py-0.2 rounded bg-stone-100 text-[10px] font-medium text-stone-600">
                              Level {ref.notation_level}
                            </span>
                            {ref.notes && (
                              <>
                                <span>&bull;</span>
                                <span className="text-stone-600 italic truncate max-w-[280px]" title={ref.notes}>
                                  {ref.notes}
                                </span>
                              </>
                            )}
                          </div>
                        </div>

                        {/* Badges & Button */}
                        <div className="flex items-center space-x-2 shrink-0 self-end sm:self-center">
                          {!isVerified ? (
                            <span className="flex items-center space-x-1 text-[10px] font-semibold px-2 py-0.5 rounded-md bg-amber-100 text-amber-800 border border-amber-300">
                              <AlertTriangle className="w-3 h-3 text-amber-600" />
                              <span>Pending</span>
                            </span>
                          ) : (
                            <span className="flex items-center space-x-1 text-[10px] font-semibold px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-700 border border-emerald-200">
                              <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                              <span>Verified</span>
                            </span>
                          )}

                          <button 
                            type="button"
                            onClick={(e) => {
                              e.stopPropagation();
                              onSelectReference(ref);
                            }}
                            className="py-1 px-3.5 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-all shadow-2xs flex items-center space-x-1 group-hover:scale-102"
                          >
                            <Check className="w-3.5 h-3.5" />
                            <span>{isIndonesian ? 'Pilih' : 'Select'}</span>
                          </button>
                        </div>
                      </div>
                    );
                  })}
                </div>
              )}
            </>
          )}

          {/* TAB 2: 10 KELAS UTAMA DDC & SINGLE SCROLLABLE LIST */}
          {activeTab === 'main_classes' && (
            <div className="space-y-3">
              {/* TAMPILAN 1: 10 LACI KARTU KELAS UTAMA DDC 3D */}
              {!selectedMainClass ? (
                <div
                  className="p-4 sm:p-5 rounded-3xl border border-[#3E2C1C] space-y-5"
                  style={{
                    background: 'linear-gradient(180deg, #241910 0%, #1A110A 100%)'
                  }}
                >
                  <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2 text-xs border-b border-[#382718] pb-3.5">
                    <div className="flex items-center space-x-2 text-[#FAF7F0]">
                      <FolderTree className="w-4 h-4 text-[#2EAF90] shrink-0" />
                      <span className="font-serif font-bold text-sm sm:text-base">
                        {isIndonesian
                          ? 'Lemari Laci Kartu Katalog Dewey 3D (OCLC DDC 23)'
                          : '3D Dewey Card Catalog Cabinet (OCLC DDC 23)'}
                      </span>
                    </div>
                    <span className="text-[11px] text-[#C8B9A6]">
                      {isIndonesian
                        ? 'Klik laci untuk menarik kartu indeks referensi lengkap'
                        : 'Click a drawer to pull the full reference index card'}
                    </span>
                  </div>

                  {loadingMainClasses ? (
                    <div className="py-12 text-center text-[#C8B9A6]">
                      <Loader2 className="w-6 h-6 animate-spin mx-auto text-[#2EAF90] mb-2" />
                      <span className="text-xs">
                        {isIndonesian ? 'Memuat 10 Kelas Utama DDC...' : 'Loading 10 DDC Main Classes...'}
                      </span>
                    </div>
                  ) : (
                    <div className="pt-4 grid grid-cols-1 min-[420px]:grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-x-3.5 gap-y-6">
                      {mainClasses.map((mc) => {
                        const formattedRange = mc.class_range.replace('–', '-');
                        const displayTitle = isIndonesian ? mc.title_id : mc.title_en || mc.title_id;
                        return (
                          <div
                            key={mc.class_number}
                            onClick={() => handleSelectMainClass(mc)}
                            className="relative group cursor-pointer select-none"
                          >
                            {/* Efek Kertas Indeks Muncul saat Hover */}
                            <div className="absolute left-1/2 -translate-x-1/2 w-[78%] rounded-t-lg bg-[#FAF7F0] border-x border-t border-[#2EAF90]/70 shadow-md transition-all duration-300 ease-out pointer-events-none z-0 top-1 h-2 opacity-0 translate-y-2 group-hover:-top-4 group-hover:h-6 group-hover:opacity-100 group-hover:translate-y-0 overflow-hidden">
                              <div className="w-full h-1 bg-[#2EAF90]/45" />
                              <div className="px-2 py-1 space-y-1">
                                <div className="w-full h-[1px] bg-[#D5CCB8]" />
                                <div className="w-5/6 h-[1px] bg-[#D5CCB8]" />
                              </div>
                            </div>

                            {/* Laci Kayu 3D */}
                            <div
                              className="relative z-10 rounded-2xl p-3 border border-[#4A3522] group-hover:border-[#2EAF90] group-hover:-translate-y-0.5 transition-all duration-300 shadow-[0_6px_14px_rgba(0,0,0,0.45)] flex flex-col justify-between"
                              style={{
                                background: 'linear-gradient(180deg, #332417 0%, #271B11 100%)'
                              }}
                            >
                              <div className="flex items-center justify-between mb-2 px-0.5">
                                <span className="w-1.5 h-1.5 rounded-full bg-[#B5924B]" />
                                <span className="px-2 py-0.5 rounded bg-[#1D140C] border border-[#473422] font-mono text-[10px] font-bold text-[#2EAF90]">
                                  {isIndonesian ? `Kelas ${mc.display_order}` : `Class ${mc.display_order}`}
                                </span>
                                <span className="w-1.5 h-1.5 rounded-full bg-[#B5924B]" />
                              </div>

                              <div className="rounded-xl bg-[#F7F3E8] border-2 border-[#C8A45D] px-2 py-2 text-center shadow-inner">
                                <div className="font-mono font-extrabold text-xs sm:text-sm text-[#166554]">
                                  {formattedRange}
                                </div>
                                <div className="font-serif text-[11px] font-medium text-[#2A231B] mt-0.5 line-clamp-1" title={displayTitle}>
                                  {displayTitle}
                                </div>
                              </div>

                              <div className="mt-2.5 flex justify-center">
                                <div
                                  className="w-10 h-2.5 rounded-full border border-[#F2DC9B]/45 shadow-md"
                                  style={{
                                    background: 'linear-gradient(180deg, #E2C372 0%, #B48B3B 55%, #75561B 100%)'
                                  }}
                                />
                              </div>
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  )}
                </div>
              ) : (
                /* TAMPILAN 2: SATU HALAMAN DAFTAR REFERENSI PANJANG YANG DAPAT DI-SCROLL */
                <div className="space-y-3">
                  {/* Header Kelas Terpilih & Tombol Kembali */}
                  <div className="p-3.5 rounded-2xl bg-gradient-to-r from-[#166554]/10 via-[#FAF7F0] to-amber-50/30 border border-[#2EAF90]/40 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                    <div className="flex items-center space-x-3">
                      <button
                        type="button"
                        onClick={() => setSelectedMainClass(null)}
                        className="py-1.5 px-3 rounded-xl bg-white border border-stone-300 text-xs font-semibold text-[#166554] hover:bg-stone-50 transition-colors flex items-center space-x-1 shadow-2xs"
                      >
                        <ChevronLeft className="w-3.5 h-3.5" />
                        <span>{isIndonesian ? '10 Kelas Utama' : '10 Main Classes'}</span>
                      </button>

                      <div>
                        <div className="flex items-center space-x-2">
                          <span className="font-mono font-bold text-xs text-[#166554] px-2 py-0.5 rounded-md bg-white border border-[#2EAF90]/40">
                            {selectedMainClass.class_range}
                          </span>
                          <h4 className="font-bold text-xs sm:text-sm text-[#0D3222]">
                            {isIndonesian ? selectedMainClass.title_id : selectedMainClass.title_en || selectedMainClass.title_id}
                          </h4>
                        </div>
                        <p className="text-[11px] text-gray-500 italic mt-0.5">
                          {isIndonesian ? selectedMainClass.title_en : selectedMainClass.title_id}
                        </p>
                      </div>
                    </div>

                    {selectedMainClass.reference && (
                      <button
                        type="button"
                        onClick={() => onSelectReference(selectedMainClass.reference!)}
                        className="py-1.5 px-3 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-all shadow-2xs flex items-center space-x-1 shrink-0"
                      >
                        <Check className="w-3.5 h-3.5 text-[#2EAF90]" />
                        <span>
                          {isIndonesian
                            ? `Pilih Kelas Utama (${selectedMainClass.class_number})`
                            : `Select Main Class (${selectedMainClass.class_number})`}
                        </span>
                      </button>
                    )}
                  </div>

                  {/* Filter Pencarian di dalam Kelas Terpilih */}
                  <div className="relative">
                    <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
                    <input
                      type="text"
                      value={classSearchFilter}
                      onChange={(e) => setClassSearchFilter(e.target.value)}
                      placeholder={
                        isIndonesian
                          ? `Cari notasi atau tajuk dalam Kelas ${selectedMainClass.class_range}...`
                          : `Search notation or heading in Class ${selectedMainClass.class_range}...`
                      }
                      className="w-full pl-9 pr-8 py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] placeholder:text-gray-400 focus:outline-none focus:border-[#166554]"
                    />
                    {classSearchFilter && (
                      <button
                        onClick={() => setClassSearchFilter('')}
                        className="absolute right-3 top-1/2 -translate-y-1/2 text-gray-400 hover:text-gray-600"
                      >
                        <X className="w-3.5 h-3.5" />
                      </button>
                    )}
                  </div>

                  {/* Scrollable Single List */}
                  {loadingClassReferences ? (
                    <div className="py-16 text-center text-gray-500 space-y-2">
                      <Loader2 className="w-7 h-7 animate-spin mx-auto text-[#166554]" />
                      <p className="text-xs font-semibold text-[#166554]">
                        {isIndonesian
                          ? `Memuat seluruh daftar referensi Kelas ${selectedMainClass.class_range}...`
                          : `Loading full reference list for Class ${selectedMainClass.class_range}...`}
                      </p>
                    </div>
                  ) : filteredClassReferences.length === 0 ? (
                    <div className="py-12 text-center text-gray-500 text-xs">
                      {isIndonesian
                        ? `Tidak ada notasi yang cocok dengan pencarian "${classSearchFilter}".`
                        : `No notations match "${classSearchFilter}".`}
                    </div>
                  ) : (
                    <div className="space-y-2">
                      <div className="text-[11px] text-gray-500 px-1 pb-1 flex items-center justify-between">
                        <span>
                          {isIndonesian ? (
                            <>Menampilkan <strong>{filteredClassReferences.length}</strong> notasi dalam Kelas {selectedMainClass.class_range}:</>
                          ) : (
                            <>Showing <strong>{filteredClassReferences.length}</strong> notations in Class {selectedMainClass.class_range}:</>
                          )}
                        </span>
                        <span className="text-gray-400 italic">
                          {isIndonesian ? 'Daftar dapat di-scroll sepenuhnya' : 'Fully scrollable list'}
                        </span>
                      </div>

                      {filteredClassReferences.map((ref) => {
                        const isVerified = ref.reference_status === 'verified';
                        return (
                          <div
                            key={ref.id || ref.ddc_code}
                            onClick={() => onSelectReference(ref)}
                            className="p-3 rounded-2xl bg-white border border-stone-200 hover:border-[#166554] transition-all flex flex-col sm:flex-row sm:items-center justify-between gap-3 group hover:shadow-2xs cursor-pointer"
                          >
                            <div className="space-y-1 flex-1 min-w-0">
                              <div className="flex flex-wrap items-center gap-2">
                                <span className="font-mono font-bold text-xs text-[#166554] px-2 py-0.5 rounded-md bg-[#FAF7F0] border border-[#2EAF90]/30">
                                  {ref.ddc_code}
                                </span>
                                <span className="font-bold text-xs text-[#0D3222]">
                                  {ref.canonical_heading_id}
                                </span>
                                {ref.canonical_heading_en && (
                                  <span className="text-[11px] text-gray-400 italic hidden md:inline">
                                    ({ref.canonical_heading_en})
                                  </span>
                                )}
                              </div>

                              <div className="flex flex-wrap items-center gap-2 text-[11px] text-gray-500">
                                <span className="px-1.5 py-0.2 rounded bg-stone-100 text-[10px] font-medium text-stone-600">
                                  Level {ref.notation_level}
                                </span>
                                {ref.notes && (
                                  <>
                                    <span>&bull;</span>
                                    <span className="text-stone-600 italic truncate max-w-[320px]" title={ref.notes}>
                                      {ref.notes}
                                    </span>
                                  </>
                                )}
                              </div>
                            </div>

                            <div className="flex items-center space-x-2 shrink-0 self-end sm:self-center">
                              {isVerified && (
                                <span className="text-[10px] font-semibold px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-700 border border-emerald-200 hidden sm:inline-flex items-center space-x-1">
                                  <CheckCircle2 className="w-3 h-3 text-emerald-600" />
                                  <span>Verified</span>
                                </span>
                              )}

                              <button
                                type="button"
                                onClick={(e) => {
                                  e.stopPropagation();
                                  onSelectReference(ref);
                                }}
                                className="py-1 px-3.5 rounded-xl bg-[#166554] text-white text-xs font-semibold hover:bg-[#0D3222] transition-all flex items-center space-x-1 shadow-2xs group-hover:scale-102"
                              >
                                <Check className="w-3.5 h-3.5" />
                                <span>{isIndonesian ? 'Pilih' : 'Select'}</span>
                              </button>
                            </div>
                          </div>
                        );
                      })}
                    </div>
                  )}
                </div>
              )}
            </div>
          )}
        </div>

        {/* Footer Info & Modal Close */}
        <div className="p-3.5 bg-[#FAF7F0] border-t border-stone-100 flex items-center justify-between text-xs text-[#2E5244]">
          <div className="flex items-center space-x-2">
            <Info className="w-4 h-4 text-[#2EAF90] shrink-0" />
            <span className="text-[11px]">
              {isIndonesian ? (
                <>Memilih notasi terverifikasi otomatis menautkan <code>ddc_reference_id</code> resmi dan tajuk kanonik.</>
              ) : (
                <>Selecting a verified notation automatically links the official <code>ddc_reference_id</code> and canonical heading.</>
              )}
            </span>
          </div>
          <button
            onClick={onClose}
            className="py-1.5 px-4 rounded-xl border border-gray-300 font-semibold hover:bg-stone-200/50 transition-colors"
          >
            {isIndonesian ? 'Tutup' : 'Close'}
          </button>
        </div>

      </div>
    </div>
  );
}
