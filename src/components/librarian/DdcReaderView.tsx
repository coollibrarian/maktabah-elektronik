import React, { useState, useEffect, useMemo } from 'react';
import { 
  BookOpen, 
  ArrowLeft, 
  ArrowRight, 
  Search, 
  X, 
  FileText, 
  Loader2, 
  AlertCircle, 
  CheckCircle2,
  Sparkles,
  Bookmark,
  Layers,
  Info
} from 'lucide-react';
import { 
  DDC_MAIN_CLASSES, 
  DdcMainClassInfo, 
  DdcPdfGroup, 
  DdcPdfItem, 
  getDdcClassDivisions 
} from '../../services/ddcReaderService';
import { DdcReference } from '../../types/database';
import { useLanguage } from '../../contexts/LanguageContext';

const DDC_MAIN_CLASS_DESC_EN: Record<string, string> = {
  '000': 'Computer science, data processing systems, bibliography, library & information sciences, general encyclopedias, periodicals, museology, journalism, publishing, and rare manuscripts.',
  '100': 'Theory of philosophy, metaphysics, epistemology, causality, parapsychology, philosophical schools, psychology of conscious/unconscious processes, logic, ethics, ancient and modern philosophy.',
  '200': 'Comparative religion, mythology, natural theology, Scriptures, Christian theology and church history, world religions (Hinduism, Buddhism, Judaism), and Islamic studies (DDC 23, National Library adaptation, and 2X Kemenag).',
  '300': 'Sociology, social anthropology, public statistics, political science, macro/micro economics, national and international law, public administration, social services, education, commerce, customs, and folklore.',
  '400': 'General linguistics, writing systems and phonology, sign languages, English, Germanic, Romance, Classical Latin and Greek, Afro-Asiatic (Arabic, Hebrew), East Asian, Austronesian, and Indonesian languages.',
  '500': 'Pure sciences and natural history, mathematics, algebra, calculus, mathematical statistics, astronomy, classical and modern physics, chemistry, earth sciences, paleontology, biology, botany, and zoology.',
  '600': 'Technology and applied sciences, medicine and health, engineering, agriculture and forestry, home economics and management, manufacturing, chemical technology, and building construction.',
  '700': 'Arts and recreation, civic and landscape art, architecture, sculpture, drawing, painting, printmaking, photography, music, and performing and recreational sports.',
  '800': 'Literature and rhetoric, literary theory, collections, American, English, German, French, Italian, Spanish, Latin, Greek, Arabic, and Indonesian literature.',
  '900': 'History, geography, travel, biography, genealogy, ancient world history, and modern histories of Europe, Asia, Africa, the Americas, and the Indonesian archipelago.'
};

interface DdcReaderViewProps {
  /**
   * Data referensi dari Supabase (misal hasil impor DDC 100 atau 10 kelas utama eksisting)
   * untuk memberikan indikator database tanpa mengubah isi teks PDF asli.
   */
  dbReferences?: DdcReference[];
}

export function DdcReaderView({ dbReferences = [] }: DdcReaderViewProps) {
  const { isIndonesian } = useLanguage();
  // State: Kelas utama yang sedang dibuka (null = halaman utama 10 kelas)
  const [selectedClass, setSelectedClass] = useState<DdcMainClassInfo | null>(null);

  // State: Data kelompok subdivisi yang dimuat untuk kelas yang dipilih
  const [divisionGroups, setDivisionGroups] = useState<DdcPdfGroup[]>([]);
  const [loadingDivisions, setLoadingDivisions] = useState(false);
  const [errorLoading, setErrorLoading] = useState<string | null>(null);

  // State: Pencarian sederhana di dalam kelas yang sedang dibuka
  const [searchQuery, setSearchQuery] = useState('');

  // Map untuk pengecekan cepat notasi yang ada di Supabase
  const dbRefMap = useMemo(() => {
    const map = new Map<string, DdcReference>();
    dbReferences.forEach(r => {
      map.set(r.ddc_code, r);
    });
    return map;
  }, [dbReferences]);

  // Efek ketika kelas utama dipilih: muat isi naskah PDF untuk kelas tersebut
  useEffect(() => {
    if (!selectedClass) {
      setDivisionGroups([]);
      setSearchQuery('');
      setErrorLoading(null);
      return;
    }

    let isMounted = true;
    setLoadingDivisions(true);
    setErrorLoading(null);

    getDdcClassDivisions(selectedClass.code)
      .then(groups => {
        if (isMounted) {
          setDivisionGroups(groups);
          setLoadingDivisions(false);
        }
      })
      .catch(err => {
        if (isMounted) {
          setErrorLoading(
            err instanceof Error
              ? err.message
              : isIndonesian
              ? 'Gagal memuat naskah DDC'
              : 'Failed to load DDC compilation text'
          );
          setLoadingDivisions(false);
        }
      });

    return () => {
      isMounted = false;
    };
  }, [selectedClass]);

  // Filter pencarian sederhana di halaman bacaan subdivisi
  const filteredGroups = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return divisionGroups;

    return divisionGroups
      .map(group => {
        const groupTitleMatches = group.title.toLowerCase().includes(q) || group.range.toLowerCase().includes(q);
        const matchingItems = group.items.filter(item => {
          if (item.code.toLowerCase().includes(q)) return true;
          if (item.title.toLowerCase().includes(q)) return true;
          if (item.descriptions.some(d => d.toLowerCase().includes(q))) return true;
          if (item.examples.some(e => e.toLowerCase().includes(q))) return true;
          return false;
        });

        if (groupTitleMatches || matchingItems.length > 0) {
          return {
            ...group,
            items: groupTitleMatches ? group.items : matchingItems
          };
        }
        return null;
      })
      .filter((g): g is DdcPdfGroup => g !== null);
  }, [divisionGroups, searchQuery]);

  // Total butir yang cocok pada pencarian
  const totalMatchingItems = useMemo(() => {
    if (!searchQuery.trim()) return 0;
    return filteredGroups.reduce((acc, g) => acc + g.items.length, 0);
  }, [filteredGroups, searchQuery]);

  // =========================================================================
  // TAMPILAN 1: HALAMAN UTAMA 10 KELAS UTAMA DDC (000–099 s/d 900–999)
  // =========================================================================
  if (!selectedClass) {
    return (
      <div className="space-y-6">
        {/* Banner Pengantar 10 Kelas Utama */}
        <div className="bg-white rounded-3xl p-6 border border-[#2EAF90]/20 shadow-sm space-y-3">
          <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 border-b border-stone-100 pb-4">
            <div>
              <div className="flex items-center space-x-2 text-[#166554] font-bold text-sm sm:text-base">
                <BookOpen className="w-5 h-5 text-[#2EAF90]" />
                <span>
                  {isIndonesian
                    ? '10 Kelas Utama Dewey Decimal Classification (DDC 000–900)'
                    : '10 Main Classes of Dewey Decimal Classification (DDC 000–900)'}
                </span>
              </div>
              <p className="text-xs text-[#2E5244] mt-1 max-w-2xl leading-relaxed">
                {isIndonesian ? (
                  <>
                    Tampilan referensi bacaan sistem klasifikasi DDC Maktabah Elektronik berdasarkan naskah kompilasi 
                    lengkap <em>DDC 000–900</em>. Pilih kelas utama di bawah dan tekan <strong>Buka Divisi</strong> untuk membaca 
                    seluruh kelompok subdivisi, catatan cakupan, dan penjelasannya secara utuh.
                  </>
                ) : (
                  <>
                    Reading reference view of Maktabah Elektronik DDC classification system based on the complete <em>DDC 000–900</em> compilation. Choose a main class below and click <strong>Open Division</strong> to read its subdivision groups, scope notes, and full explanations.
                  </>
                )}
              </p>
            </div>
            <div className="flex items-center space-x-2 shrink-0 self-start md:self-auto bg-[#FAF7F0] px-3 py-1.5 rounded-xl border border-[#2EAF90]/20 text-[11px] text-[#2E5244] font-medium">
              <FileText className="w-3.5 h-3.5 text-[#166554]" />
              <span>
                {isIndonesian ? 'Sumber: Naskah Kompilasi 395 Halaman' : 'Source: 395-Page DDC Compilation'}
              </span>
            </div>
          </div>

          <div className="text-[11px] text-[#2E5244] flex items-center space-x-1.5 text-stone-500">
            <Info className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
            <span>
              {isIndonesian
                ? 'Setiap kelas utama memuat ringkasan 10 kelompok subdivisi standar dengan teks statis yang dapat digulir penuh.'
                : 'Each main class contains a summary of 10 standard subdivision groups in full scrollable reference text.'}
            </span>
          </div>
        </div>

        {/* Grid 10 Kelas Utama DDC */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-2 gap-4">
          {DDC_MAIN_CLASSES.map((mc, idx) => (
            <div
              key={mc.code}
              className="bg-white rounded-3xl p-5 border border-[#2EAF90]/25 hover:border-[#166554] transition-all duration-200 shadow-2xs hover:shadow-sm flex flex-col justify-between space-y-4"
            >
              {/* Bagian Atas: Nomor Rentang & Judul */}
              <div className="space-y-2.5">
                <div className="flex items-center justify-between">
                  <div className="flex items-center space-x-2">
                    <span className="font-mono font-bold text-xs sm:text-sm text-[#166554] px-2.5 py-1 rounded-lg bg-[#FAF7F0] border border-[#2EAF90]/30">
                      {mc.range}
                    </span>
                    <span className="text-[11px] font-semibold text-stone-400">
                      {isIndonesian ? `Kelas Utama #${idx + 1}` : `Main Class #${idx + 1}`}
                    </span>
                  </div>
                  <span className="text-[10px] text-stone-400 font-medium bg-stone-50 px-2 py-0.5 rounded-md">
                    {isIndonesian ? 'Hlm.' : 'Pp.'} {mc.startPage}–{mc.endPage}
                  </span>
                </div>

                <div>
                  <h3 className="font-bold text-sm sm:text-base text-[#166554] leading-snug">
                    {isIndonesian ? mc.titleId : mc.titleEn}
                  </h3>
                  <p className="text-xs text-stone-400 italic">
                    {isIndonesian ? mc.titleEn : mc.titleId}
                  </p>
                </div>

                <p className="text-xs text-[#2E5244] leading-relaxed line-clamp-3">
                  {isIndonesian ? mc.description : DDC_MAIN_CLASS_DESC_EN[mc.code] || mc.description}
                </p>

                {/* Cuplikan Kelompok Divisi */}
                <div className="pt-2 border-t border-stone-100">
                  <span className="text-[10px] font-bold text-stone-400 uppercase tracking-wider block mb-1.5">
                    {isIndonesian ? 'Kelompok Subdivisi:' : 'Subdivision Groups:'}
                  </span>
                  <div className="flex flex-wrap gap-1.5">
                    {mc.divisionOverview.slice(0, 4).map((div, i) => (
                      <span 
                        key={i}
                        className="text-[10px] px-2 py-0.5 rounded-md bg-[#FAF7F0] text-[#2E5244] border border-stone-200/60 truncate max-w-[200px]"
                      >
                        {div}
                      </span>
                    ))}
                    {mc.divisionOverview.length > 4 && (
                      <span className="text-[10px] px-1.5 py-0.5 text-stone-400 font-semibold self-center">
                        +{mc.divisionOverview.length - 4} {isIndonesian ? 'lainnya' : 'more'}
                      </span>
                    )}
                  </div>
                </div>
              </div>

              {/* Bagian Bawah: Tombol Buka Divisi */}
              <div className="pt-2">
                <button
                  type="button"
                  onClick={() => setSelectedClass(mc)}
                  className="w-full py-2.5 px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:scale-[0.99] text-white text-xs sm:text-sm font-semibold flex items-center justify-center space-x-2 transition-all shadow-2xs group cursor-pointer"
                >
                  <span>{isIndonesian ? 'Buka Divisi' : 'Open Division'}</span>
                  <ArrowRight className="w-4 h-4 text-[#2EAF90] group-hover:translate-x-0.5 transition-transform" />
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  // =========================================================================
  // TAMPILAN 2: HALAMAN REFERENSI BACAAN SUBDIVISI DARI KELAS UTAMA TERPILIH
  // =========================================================================
  return (
    <div className="space-y-6">
      {/* Bilah Atas: Tombol Kembali, Judul Divisi, & Pencarian */}
      <div className="bg-white rounded-3xl p-5 border border-[#2EAF90]/20 shadow-sm space-y-4 sticky top-[4.5rem] md:top-3 z-20">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          {/* Tombol Kembali ke Halaman 10 Kelas Utama */}
          <button
            type="button"
            onClick={() => setSelectedClass(null)}
            className="self-start py-2 px-3.5 rounded-xl bg-[#FAF7F0] hover:bg-stone-200/70 border border-[#2EAF90]/30 text-xs font-semibold text-[#166554] flex items-center space-x-2 transition-all cursor-pointer"
          >
            <ArrowLeft className="w-4 h-4 text-[#2EAF90]" />
            <span>{isIndonesian ? 'Kembali ke 10 Kelas Utama' : 'Back to 10 Main Classes'}</span>
          </button>

          {/* Indikator Halaman PDF Asal */}
          <div className="flex items-center space-x-2 text-[11px] text-[#2E5244] bg-[#FAF7F0] px-3 py-1.5 rounded-xl border border-stone-200">
            <Bookmark className="w-3.5 h-3.5 text-[#2EAF90]" />
            <span>
              {isIndonesian
                ? `Sumber: Naskah PDF Halaman ${selectedClass.startPage}–${selectedClass.endPage}`
                : `Source: PDF Pages ${selectedClass.startPage}–${selectedClass.endPage}`}
            </span>
          </div>
        </div>

        {/* Judul Kelas Utama yang Terbuka */}
        <div className="border-t border-stone-100 pt-3 flex flex-col md:flex-row md:items-end justify-between gap-3">
          <div>
            <div className="flex items-center space-x-2 mb-1">
              <span className="font-mono font-bold text-xs sm:text-sm text-[#166554] px-2.5 py-0.5 rounded-md bg-[#FAF7F0] border border-[#2EAF90]/30">
                {selectedClass.range}
              </span>
              <span className="text-xs text-stone-400 font-semibold uppercase tracking-wider">
                {isIndonesian ? 'Daftar Subdivisi Referensi Lengkap' : 'Complete Subdivision Reference List'}
              </span>
            </div>
            <h2 className="text-base sm:text-xl font-bold text-[#166554] leading-snug">
              {isIndonesian ? selectedClass.titleId : selectedClass.titleEn}
            </h2>
            <p className="text-xs text-stone-400 italic">
              {isIndonesian ? selectedClass.titleEn : selectedClass.titleId}
            </p>
          </div>

          {/* Bilah Pencarian Sederhana di dalam Halaman */}
          <div className="relative w-full md:w-72">
            <Search className="w-4 h-4 text-stone-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={isIndonesian ? 'Cari nomor notasi atau istilah...' : 'Search notation or term...'}
              className="w-full pl-9 pr-8 py-2 rounded-xl border border-stone-200 bg-[#FAF7F0] text-xs text-[#0D3222] placeholder:text-stone-400 focus:outline-none focus:border-[#166554] focus:bg-white transition-all"
            />
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery('')}
                className="absolute right-2.5 top-1/2 -translate-y-1/2 text-stone-400 hover:text-stone-600 p-0.5"
                title={isIndonesian ? 'Bersihkan pencarian' : 'Clear search'}
                aria-label={isIndonesian ? 'Bersihkan pencarian' : 'Clear search'}
              >
                <X className="w-3.5 h-3.5" />
              </button>
            )}
          </div>
        </div>

        {/* Notifikasi Ringkas Pencarian */}
        {searchQuery.trim() && (
          <div className="text-xs text-[#2E5244] flex items-center justify-between bg-stone-50 p-2.5 rounded-xl border border-stone-200/60">
            <span>
              {isIndonesian ? (
                <>
                  Hasil pencarian untuk <strong>"{searchQuery}"</strong>: {totalMatchingItems} notasi / entri cocok ditemukan
                </>
              ) : (
                <>
                  Search results for <strong>"{searchQuery}"</strong>: {totalMatchingItems} matching entries found
                </>
              )}
            </span>
            <button
              type="button"
              onClick={() => setSearchQuery('')}
              className="text-[#166554] font-semibold hover:underline text-[11px]"
            >
              {isIndonesian ? 'Tampilkan Semua' : 'Show All'}
            </button>
          </div>
        )}
      </div>

      {/* State Loading Naskah */}
      {loadingDivisions && (
        <div className="bg-white rounded-3xl p-12 text-center border border-[#2EAF90]/20 space-y-3">
          <Loader2 className="w-7 h-7 animate-spin text-[#166554] mx-auto" />
          <p className="font-semibold text-sm text-[#166554]">
            {isIndonesian
              ? `Memuat Naskah Subdivisi Kelas ${selectedClass.range}...`
              : `Loading Class ${selectedClass.range} Subdivisions...`}
          </p>
          <p className="text-xs text-stone-400">
            {isIndonesian
              ? 'Menyusun informasi, catatan, dan pengelompokan sesuai urutan PDF.'
              : 'Organizing entries, scope notes, and grouping in PDF sequence.'}
          </p>
        </div>
      )}

      {/* State Error Loading */}
      {errorLoading && (
        <div className="bg-amber-50 rounded-3xl p-6 border border-amber-200 text-amber-900 space-y-2">
          <div className="flex items-center space-x-2 font-bold text-sm">
            <AlertCircle className="w-4 h-4 text-amber-700" />
            <span>{isIndonesian ? 'Gagal Memuat Naskah Kelas' : 'Failed to Load Class Text'}</span>
          </div>
          <p className="text-xs">{errorLoading}</p>
        </div>
      )}

      {/* ===================================================================== */}
      {/* DAFTAR KELOMPOK SUBDIVISI STATIS SATU HALAMAN YANG BISA DIGULIR        */}
      {/* ===================================================================== */}
      {!loadingDivisions && !errorLoading && (
        <div className="space-y-6">
          {filteredGroups.length === 0 ? (
            <div className="bg-white rounded-3xl p-10 text-center border border-dashed border-[#2EAF90]/40 text-[#2E5244] space-y-2">
              <Search className="w-8 h-8 text-[#2EAF90] mx-auto opacity-70" />
              <p className="font-bold text-sm text-[#166554]">
                {isIndonesian ? 'Tidak ada notasi yang cocok' : 'No matching notations found'}
              </p>
              <p className="text-xs text-stone-500">
                {isIndonesian
                  ? 'Coba gunakan kata kunci nomor notasi lain atau istilah yang lebih umum.'
                  : 'Try another DDC number or a broader term.'}
              </p>
            </div>
          ) : (
            filteredGroups.map((group, grpIdx) => (
              <div 
                key={`${group.range}-${grpIdx}`}
                className="bg-white rounded-3xl border border-[#2EAF90]/25 overflow-hidden shadow-2xs space-y-0"
              >
                {/* Header Kelompok Subdivisi (Sesuai Urutan PDF) */}
                <div className="bg-[#FAF7F0] p-4 sm:p-5 border-b border-[#2EAF90]/20 flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                  <div className="flex items-center space-x-2.5">
                    <span className="font-mono font-bold text-xs sm:text-sm text-white bg-[#166554] px-2.5 py-0.5 rounded-lg shrink-0">
                      {group.range}
                    </span>
                    <h3 className="font-bold text-sm sm:text-base text-[#166554]">
                      {group.title}
                    </h3>
                  </div>
                  {group.page && (
                    <span className="text-[11px] text-stone-400 font-medium bg-white px-2.5 py-1 rounded-md border border-stone-200/60 self-start sm:self-auto">
                      {isIndonesian ? `Sumber PDF: Halaman ${group.page}` : `PDF Source: Page ${group.page}`}
                    </span>
                  )}
                </div>

                {/* Pengantar Kelompok (Jika Ada di Teks Asli) */}
                {group.intro && group.intro.length > 0 && (
                  <div className="p-4 sm:p-5 bg-stone-50/50 border-b border-stone-100 text-xs text-[#2E5244] leading-relaxed space-y-1.5 italic">
                    {group.intro.map((txt, tIdx) => (
                      <p key={tIdx}>{txt}</p>
                    ))}
                  </div>
                )}

                {/* Daftar Entri Notasi Teks Statis (Dapat Digulir Penuh) */}
                <div className="divide-y divide-stone-100">
                  {group.items.map((item, itemIdx) => {
                    const isDbAvailable = dbRefMap.has(item.code);
                    const dbRef = isDbAvailable ? dbRefMap.get(item.code) : null;

                    return (
                      <div 
                        key={`${item.code}-${itemIdx}`}
                        className={`p-4 sm:p-5 transition-colors ${
                          item.isNotUsed ? 'bg-stone-50/40 text-stone-500' : 'hover:bg-[#FAF7F0]/40'
                        }`}
                      >
                        {/* Baris Judul & Nomor Notasi */}
                        <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-2">
                          <div className="space-y-1 min-w-0">
                            <div className="flex items-center flex-wrap gap-2">
                              {/* Nomor DDC Monospace */}
                              <span className="font-mono font-bold text-xs sm:text-sm text-[#166554] px-2 py-0.5 rounded bg-[#FAF7F0] border border-[#2EAF90]/30">
                                {item.code}
                              </span>

                              {/* Judul Notasi */}
                              <span className={`font-bold text-xs sm:text-sm ${
                                item.isNotUsed ? 'text-stone-400 italic' : 'text-[#0D3222]'
                              }`}>
                                {item.title}
                              </span>

                              {/* Label Khusus "Tidak digunakan" */}
                              {item.isNotUsed && (
                                <span className="text-[10px] px-2 py-0.5 rounded-full bg-stone-200 text-stone-600 font-semibold">
                                  {isIndonesian ? 'Tidak digunakan' : 'Not in use'}
                                </span>
                              )}

                              {/* Indikator Halus: Data Ada di Database Supabase */}
                              {isDbAvailable && (
                                <span 
                                  className="text-[10px] px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-700 border border-emerald-200 font-medium flex items-center space-x-1"
                                  title={
                                    isIndonesian
                                      ? `Tersedia di database: ${dbRef?.authority_scope} (${dbRef?.reference_status})`
                                      : `Available in database: ${dbRef?.authority_scope} (${dbRef?.reference_status})`
                                  }
                                >
                                  <CheckCircle2 className="w-2.5 h-2.5" />
                                  <span>{isIndonesian ? 'Tersimpan di DB' : 'Saved in DB'}</span>
                                </span>
                              )}
                            </div>
                          </div>

                          {/* Halaman PDF jika tercatat */}
                          {item.page && (
                            <span className="text-[10px] text-stone-400 shrink-0 font-medium">
                              {isIndonesian ? 'Hlm.' : 'P.'} {item.page}
                            </span>
                          )}
                        </div>

                        {/* Penjelasan, Catatan Cakupan, & Rujukan Silang */}
                        {item.descriptions && item.descriptions.length > 0 && (
                          <div className="mt-2.5 space-y-1.5 pl-2 sm:pl-3 border-l-2 border-[#2EAF90]/40 text-xs text-[#2E5244] leading-relaxed">
                            {item.descriptions.map((desc, dIdx) => (
                              <p key={dIdx} className="leading-relaxed">
                                {desc}
                              </p>
                            ))}
                          </div>
                        )}

                        {/* Rincian Contoh / Sub-poin (? ...) */}
                        {item.examples && item.examples.length > 0 && (
                          <div className="mt-2 pl-4 sm:pl-6 space-y-1 text-xs text-[#2E5244]">
                            {item.examples.map((ex, exIdx) => (
                              <div key={exIdx} className="flex items-start space-x-1.5">
                                <span className="text-[#2EAF90] font-bold shrink-0">•</span>
                                <span className="leading-relaxed">{ex}</span>
                              </div>
                            ))}
                          </div>
                        )}
                      </div>
                    );
                  })}
                </div>
              </div>
            ))
          )}
        </div>
      )}

      {/* Tombol Kembali di Bagian Bawah untuk Kemudahan Akses */}
      <div className="pt-4 pb-6 flex justify-center">
        <button
          type="button"
          onClick={() => {
            setSelectedClass(null);
            window.scrollTo({ top: 0, behavior: 'smooth' });
          }}
          className="py-2.5 px-6 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-white text-xs sm:text-sm font-semibold flex items-center space-x-2 transition-all shadow-sm cursor-pointer"
        >
          <ArrowLeft className="w-4 h-4 text-[#2EAF90]" />
          <span>{isIndonesian ? 'Kembali ke Halaman 10 Kelas Utama' : 'Back to 10 Main Classes'}</span>
        </button>
      </div>
    </div>
  );
}
