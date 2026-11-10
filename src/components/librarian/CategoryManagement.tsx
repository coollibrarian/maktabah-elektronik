import React, { useState, useEffect, useMemo } from 'react';
import { 
  FolderTree, 
  Plus, 
  Edit, 
  Trash2, 
  AlertCircle, 
  CheckCircle2, 
  Loader2, 
  X,
  Check,
  Search,
  BookOpen,
  ChevronRight,
  Layers,
  ArrowRight
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { Category } from '../../types/database';
import { generateSlug, validateCategoryInput } from '../../lib/catalog-helpers';
import { useLanguage } from '../../contexts/LanguageContext';

interface CategoryWithCount extends Category {
  book_count?: number;
}

interface CategoryManagementProps {
  onSelectCategory?: (categoryId: string) => void;
}

export function CategoryManagement({ onSelectCategory }: CategoryManagementProps) {
  const { t } = useLanguage();
  const [categories, setCategories] = useState<CategoryWithCount[]>([]);
  const [loading, setLoading] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');
  
  // Modal Tambah / Edit
  const [showModal, setShowModal] = useState(false);
  const [editingCategory, setEditingCategory] = useState<Category | null>(null);
  const [formData, setFormData] = useState({
    name: '',
    slug: '',
    description: '',
    ddc_class_code: '',
    parent_id: ''
  });
  const [submitting, setSubmitting] = useState(false);
  const [modalError, setModalError] = useState<string | null>(null);

  // Modal Konfirmasi Hapus Kategori (In-App Modal pengganti window.confirm)
  const [deleteTargetCategory, setDeleteTargetCategory] = useState<CategoryWithCount | null>(null);
  const [deleting, setDeleting] = useState(false);

  // Banner Notifikasi
  const [notification, setNotification] = useState<{ type: 'success' | 'error'; message: string } | null>(null);

  const loadCategories = async () => {
    setLoading(true);
    try {
      const res = await catalogService.getCategoriesWithBookCounts();
      if (res.error) {
        setNotification({ type: 'error', message: res.error });
      } else {
        setCategories(res.categories);
      }
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadCategories();
  }, []);

  const handleOpenAdd = () => {
    setEditingCategory(null);
    setFormData({ name: '', slug: '', description: '', ddc_class_code: '', parent_id: '' });
    setModalError(null);
    setShowModal(true);
  };

  const handleOpenEdit = (c: Category) => {
    setEditingCategory(c);
    setFormData({
      name: c.name,
      slug: c.slug,
      description: c.description || '',
      ddc_class_code: c.ddc_class_code || '',
      parent_id: c.parent_id || ''
    });
    setModalError(null);
    setShowModal(true);
  };

  const handleNameChange = (val: string) => {
    setFormData(prev => ({
      ...prev,
      name: val,
      slug: editingCategory ? prev.slug : generateSlug(val)
    }));
  };

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    setModalError(null);

    const validation = validateCategoryInput({
      name: formData.name,
      slug: formData.slug,
      parent_id: formData.parent_id || null,
      currentId: editingCategory?.id || null
    });

    if (!validation.isValid) {
      setModalError(validation.errors[0]);
      return;
    }

    setSubmitting(true);
    try {
      const payload = {
        name: formData.name.trim(),
        slug: formData.slug.trim(),
        description: formData.description.trim() || null,
        ddc_class_code: formData.ddc_class_code.trim() || null,
        parent_id: formData.parent_id || null
      };

      if (editingCategory) {
        const res = await catalogService.updateCategory(editingCategory.id, payload);
        if (!res.success) {
          setModalError(res.error || 'Gagal memperbarui kategori.');
        } else {
          setNotification({ type: 'success', message: `Kategori "${payload.name}" berhasil diperbarui!` });
          setShowModal(false);
          await loadCategories();
        }
      } else {
        const res = await catalogService.createCategory(payload);
        if (!res.success) {
          setModalError(res.error || 'Gagal menambahkan kategori baru.');
        } else {
          setNotification({ type: 'success', message: `Kategori baru "${payload.name}" berhasil ditambahkan!` });
          setShowModal(false);
          await loadCategories();
        }
      }
    } finally {
      setSubmitting(false);
    }
  };

  const handleConfirmDelete = async () => {
    if (!deleteTargetCategory) return;
    setDeleting(true);
    try {
      const res = await catalogService.deleteCategory(deleteTargetCategory.id);
      if (res.success) {
        const affected = res.affectedBooksCount ?? 0;
        setNotification({
          type: 'success',
          message: affected > 0
            ? `Kategori "${deleteTargetCategory.name}" berhasil dihapus. ${affected} buku dialihkan ke 'Tanpa Kategori'.`
            : `Kategori "${deleteTargetCategory.name}" berhasil dihapus.`
        });
        setDeleteTargetCategory(null);
        await loadCategories();
      } else {
        setNotification({
          type: 'error',
          message: res.error || 'Gagal menghapus kategori dari database.'
        });
      }
    } finally {
      setDeleting(false);
    }
  };

  // Filter Kategori berdasarkan Pencarian (nama, slug, kode DDC)
  const filteredCategories = useMemo(() => {
    const q = searchQuery.trim().toLowerCase();
    if (!q) return categories;
    return categories.filter(c => 
      c.name.toLowerCase().includes(q) ||
      c.slug.toLowerCase().includes(q) ||
      (c.ddc_class_code && c.ddc_class_code.toLowerCase().includes(q)) ||
      (c.description && c.description.toLowerCase().includes(q))
    );
  }, [categories, searchQuery]);

  // Statistik Kategori
  const stats = useMemo(() => {
    const totalCategories = categories.length;
    const totalBooksAssigned = categories.reduce((sum, c) => sum + (c.book_count || 0), 0);
    const withDdcCount = categories.filter(c => !!c.ddc_class_code).length;
    return { totalCategories, totalBooksAssigned, withDdcCount };
  }, [categories]);

  const [mobileCatPage, setMobileCatPage] = useState(1);
  const mobileCatPageSize = 4;
  const totalMobileCatPages = Math.max(1, Math.ceil(filteredCategories.length / mobileCatPageSize));
  const safeMobileCatPage = Math.min(mobileCatPage, totalMobileCatPages);
  const mobileSliceCategories = filteredCategories.slice(
    (safeMobileCatPage - 1) * mobileCatPageSize,
    safeMobileCatPage * mobileCatPageSize
  );

  return (
    <div className="h-full min-h-0 flex flex-col justify-between gap-2.5 lg:block lg:h-auto lg:space-y-6 overflow-hidden lg:overflow-visible">
      {/* Header Halaman */}
      <div className="flex items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#174B35] tracking-tight truncate">{t('manageCategoryTitle')}</h2>
          <p className="hidden sm:block text-xs text-[#594A3B] mt-0.5 truncate">
            {t('manageCategorySubtitle')}
          </p>
        </div>

        <button
          onClick={handleOpenAdd}
          className="py-1.5 sm:py-2.5 px-3 sm:px-4 rounded-xl bg-[#174B35] hover:bg-[#123d2b] active:bg-[#0e271c] text-white text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 sm:space-x-2 transition-all shadow-sm cursor-pointer shrink-0"
        >
          <Plus className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#D9B76A]" />
          <span>{t('addNewCategoryBtn')}</span>
        </button>
      </div>

      {/* Ringkasan Statistik Singkat (3 Kolom Sejajar di Mobile & Tablet) */}
      <div className="grid grid-cols-3 gap-2 sm:gap-3 shrink-0">
        <div className="p-2.5 sm:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-[#174B35]/10 flex items-center justify-center text-[#174B35] shrink-0">
            <FolderTree className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-[#174B35]" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#594A3B] truncate">{t('totalCategoriesLabel')}</p>
            <p className="text-sm sm:text-lg font-bold text-[#211E19]">{stats.totalCategories}</p>
          </div>
        </div>

        <div className="p-2.5 sm:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-[#D9B76A]/20 flex items-center justify-center text-[#174B35] shrink-0">
            <BookOpen className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-[#174B35]" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#594A3B] truncate">{t('categorizedBooksLabel')}</p>
            <p className="text-sm sm:text-lg font-bold text-[#211E19] truncate">{stats.totalBooksAssigned}</p>
          </div>
        </div>

        <div className="p-2.5 sm:p-4 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-2xs flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-amber-50 flex items-center justify-center text-amber-800 shrink-0">
            <Layers className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-amber-700" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#594A3B] truncate">{t('hasDdcCodeLabel')}</p>
            <p className="text-sm sm:text-lg font-bold text-[#211E19] truncate">{stats.withDdcCount}</p>
          </div>
        </div>
      </div>

      {/* Banner Notifikasi */}
      {notification && (
        <div className={`p-2.5 sm:p-3.5 rounded-2xl text-xs flex items-center justify-between border shrink-0 ${
          notification.type === 'success' 
            ? 'bg-emerald-50 border-emerald-200 text-emerald-800' 
            : 'bg-red-50 border-red-200 text-red-800'
        }`}>
          <div className="flex items-center space-x-2 min-w-0">
            {notification.type === 'success' ? (
              <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
            ) : (
              <AlertCircle className="w-4 h-4 text-red-600 shrink-0" />
            )}
            <span className="truncate">{notification.message}</span>
          </div>
          <button 
            onClick={() => setNotification(null)} 
            className="text-xs underline font-semibold hover:opacity-80 ml-4 shrink-0"
          >
            Tutup
          </button>
        </div>
      )}

      {/* Bar Pencarian Kategori */}
      <div className="p-2.5 sm:p-3.5 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-xs flex items-center justify-between gap-2 shrink-0">
        <div className="relative flex-1 sm:max-w-md">
          <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchQuery}
            onChange={(e) => {
              setSearchQuery(e.target.value);
              setMobileCatPage(1);
            }}
            placeholder={t('searchCategoryPlaceholder')}
            className="w-full pl-9 pr-8 py-1.5 sm:py-2 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35]"
          />
          {searchQuery && (
            <button
              onClick={() => {
                setSearchQuery('');
                setMobileCatPage(1);
              }}
              className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 text-gray-400 hover:text-gray-600"
              title={t('reset')}
            >
              <X className="w-3.5 h-3.5" />
            </button>
          )}
        </div>

        <div className="hidden sm:flex text-xs text-[#594A3B] items-center gap-1 shrink-0">
          <span>{t('showingRecords')} <strong>{filteredCategories.length}</strong> / {categories.length}</span>
        </div>
      </div>

      {/* Mobile & Tablet (< 1024px) Viewport-Fitted 2x2 Paginated Grid */}
      <div className="lg:hidden flex-1 min-h-0 flex flex-col justify-between">
        {loading ? (
          <div className="flex-1 flex flex-col items-center justify-center bg-white rounded-2xl border border-[#D9B76A]/20">
            <Loader2 className="w-6 h-6 animate-spin text-[#174B35] mb-2" />
            <span className="text-xs font-semibold text-[#594A3B]">{t('loading')}</span>
          </div>
        ) : filteredCategories.length === 0 ? (
          <div className="flex-1 flex flex-col items-center justify-center p-6 bg-white rounded-2xl border border-[#D9B76A]/20 text-center text-[#594A3B]">
            <FolderTree className="w-8 h-8 text-[#D9B76A] mx-auto mb-1.5" />
            <p className="font-bold text-xs text-[#211E19]">{t('noCategoriesFound')}</p>
          </div>
        ) : (
          <div className="flex-1 min-h-0 grid grid-cols-1 sm:grid-cols-2 gap-2.5 content-start">
            {mobileSliceCategories.map((c) => {
              const count = c.book_count ?? 0;
              return (
                <div 
                  key={c.id} 
                  onClick={() => onSelectCategory?.(c.id)}
                  className="p-3 rounded-2xl bg-white border border-[#D9B76A]/20 shadow-xs hover:border-[#174B35]/50 transition-all cursor-pointer group flex flex-col justify-between"
                >
                  <div className="flex items-start justify-between gap-2">
                    <div className="min-w-0 flex-1">
                      <h3 className="font-bold text-xs text-[#211E19] group-hover:text-[#174B35] truncate">
                        {c.name}
                      </h3>
                      <p className="text-[10px] text-[#594A3B] line-clamp-1 mt-0.5">
                        {c.description || `/${c.slug}`}
                      </p>
                    </div>
                    {c.ddc_class_code && (
                      <span className="shrink-0 font-mono text-[9px] px-1.5 py-0.5 rounded bg-[#F5F0E6] text-[#174B35] font-bold border border-[#D9B76A]/30">
                        DDC {c.ddc_class_code}
                      </span>
                    )}
                  </div>

                  <div className="pt-2 mt-2 border-t border-gray-100 flex items-center justify-between">
                    <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-[#174B35]/10 text-[#174B35] flex items-center space-x-1">
                      <BookOpen className="w-3 h-3 text-[#D9B76A]" />
                      <span>{count} Buku</span>
                    </span>

                    <div className="flex items-center space-x-1">
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          handleOpenEdit(c);
                        }}
                        className="p-1 rounded-lg text-blue-600 hover:bg-blue-50"
                        title="Edit Kategori"
                      >
                        <Edit className="w-3.5 h-3.5" />
                      </button>
                      <button
                        onClick={(e) => {
                          e.stopPropagation();
                          setDeleteTargetCategory(c);
                        }}
                        className="p-1 rounded-lg text-red-600 hover:bg-red-50"
                        title="Hapus Kategori"
                      >
                        <Trash2 className="w-3.5 h-3.5" />
                      </button>
                    </div>
                  </div>
                </div>
              );
            })}
          </div>
        )}

        {totalMobileCatPages > 1 && (
          <div className="flex items-center justify-between px-3 py-1.5 bg-white rounded-xl border border-[#D9B76A]/30 shadow-2xs shrink-0 mt-2">
            <button
              type="button"
              onClick={() => setMobileCatPage(p => Math.max(1, p - 1))}
              disabled={safeMobileCatPage <= 1}
              className="px-3 py-1 rounded-lg bg-[#F5F0E6] text-[#174B35] font-bold text-xs disabled:opacity-40 cursor-pointer"
            >
              ← Prev
            </button>
            <span className="text-[11px] font-mono font-bold text-[#594A3B]">
              Hal {safeMobileCatPage} / {totalMobileCatPages}
            </span>
            <button
              type="button"
              onClick={() => setMobileCatPage(p => Math.min(totalMobileCatPages, p + 1))}
              disabled={safeMobileCatPage >= totalMobileCatPages}
              className="px-3 py-1 rounded-lg bg-[#174B35] text-[#D9B76A] font-bold text-xs disabled:opacity-40 cursor-pointer"
            >
              Next →
            </button>
          </div>
        )}
      </div>

      {/* Desktop (>= 1024px) Grid Kartu Kategori */}
      <div className="hidden lg:grid lg:grid-cols-3 gap-4">
        {loading ? (
          <div className="col-span-full py-16 text-center text-gray-500 bg-white rounded-3xl border border-[#D9B76A]/20">
            <Loader2 className="w-7 h-7 animate-spin mx-auto text-[#174B35] mb-2.5" />
            <span className="text-xs font-semibold text-[#594A3B]">{t('loading')}</span>
          </div>
        ) : filteredCategories.length === 0 ? (
          <div className="col-span-full p-12 bg-white rounded-3xl border border-[#D9B76A]/20 text-center text-[#594A3B] space-y-2">
            <FolderTree className="w-10 h-10 text-[#D9B76A] mx-auto mb-2" />
            <p className="font-bold text-sm text-[#211E19]">
              {t('noCategoriesFound')}
            </p>
            {searchQuery && (
              <button
                onClick={() => setSearchQuery('')}
                className="mt-2 text-xs font-bold text-[#174B35] underline"
              >
                {t('reset')}
              </button>
            )}
          </div>
        ) : (
          filteredCategories.map((c) => {
            const count = c.book_count ?? 0;
            return (
              <div 
                key={c.id} 
                onClick={() => onSelectCategory?.(c.id)}
                className="p-5 rounded-3xl bg-white border border-[#D9B76A]/20 shadow-sm hover:shadow-md hover:border-[#174B35]/50 transition-all cursor-pointer group flex flex-col justify-between"
                title={`Klik untuk melihat ${count} buku dalam kategori "${c.name}"`}
              >
                <div>
                  {/* Baris Atas: Nama & Badge DDC */}
                  <div className="flex items-start justify-between gap-2">
                    <div className="min-w-0 flex-1">
                      <h3 className="font-bold text-sm text-[#211E19] group-hover:text-[#174B35] transition-colors truncate">
                        {c.name}
                      </h3>
                      <p className="text-[11px] text-gray-400 font-mono mt-0.5">/{c.slug}</p>
                    </div>
                    {c.ddc_class_code && (
                      <span className="shrink-0 font-mono text-[10px] px-2 py-0.5 rounded-lg bg-[#F5F0E6] text-[#174B35] font-bold border border-[#D9B76A]/30">
                        DDC: {c.ddc_class_code}
                      </span>
                    )}
                  </div>

                  {/* Deskripsi Kategori */}
                  <p className="text-xs text-[#594A3B] mt-2.5 line-clamp-2 leading-relaxed">
                    {c.description || 'Tidak ada deskripsi rincian.'}
                  </p>

                  {/* Badge Jumlah Buku */}
                  <div className="mt-3 flex items-center space-x-1.5">
                    <span className={`text-[11px] font-bold px-2.5 py-1 rounded-full flex items-center space-x-1.5 ${
                      count > 0 
                        ? 'bg-[#174B35]/10 text-[#174B35]' 
                        : 'bg-gray-100 text-gray-500'
                    }`}>
                      <BookOpen className="w-3.5 h-3.5 text-[#D9B76A]" />
                      <span>{count} Naskah Buku</span>
                    </span>
                  </div>
                </div>

                {/* Baris Bawah: Tombol Navigasi Menuju Isi Buku & Tombol CRUD */}
                <div className="pt-4 mt-4 border-t border-gray-100 flex items-center justify-between">
                  <span className="text-xs font-semibold text-[#174B35] group-hover:text-[#123d2b] flex items-center space-x-1 transition-all">
                    <span>Lihat Buku</span>
                    <ArrowRight className="w-3.5 h-3.5 text-[#D9B76A] group-hover:translate-x-1 transition-transform" />
                  </span>

                  <div className="flex items-center space-x-1">
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        handleOpenEdit(c);
                      }}
                      className="p-1.5 rounded-lg text-blue-600 hover:bg-blue-50 transition-colors"
                      title="Edit Kategori"
                    >
                      <Edit className="w-4 h-4" />
                    </button>
                    <button
                      onClick={(e) => {
                        e.stopPropagation();
                        setDeleteTargetCategory(c);
                      }}
                      className="p-1.5 rounded-lg text-red-600 hover:bg-red-50 transition-colors"
                      title="Hapus Kategori"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>
                </div>
              </div>
            );
          })
        )}
      </div>

      {/* ======================================================== */}
      {/* Modal Tambah / Edit Kategori                             */}
      {/* ======================================================== */}
      {showModal && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-lg w-full p-6 shadow-2xl border border-[#D9B76A]/20 space-y-4">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <div className="w-7 h-7 rounded-lg bg-[#174B35] flex items-center justify-center text-[#D9B76A]">
                  <FolderTree className="w-4 h-4" />
                </div>
                <h3 className="font-bold text-base text-[#174B35]">
                  {editingCategory ? 'Edit Kategori Koleksi' : 'Tambah Kategori Baru'}
                </h3>
              </div>
              <button 
                onClick={() => setShowModal(false)} 
                className="text-gray-400 hover:text-gray-700 p-1 rounded-lg"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {modalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-center space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 text-red-600" />
                <span>{modalError}</span>
              </div>
            )}

            <form onSubmit={handleSubmit} className="space-y-3.5">
              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">
                  Nama Kategori <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  required
                  value={formData.name}
                  onChange={(e) => handleNameChange(e.target.value)}
                  placeholder="Contoh: Fiqih & Ushul Fiqih"
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">
                  Slug URL <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  required
                  value={formData.slug}
                  onChange={(e) => setFormData({ ...formData, slug: e.target.value.toLowerCase().replace(/\s+/g, '-') })}
                  placeholder="fiqih-ushul-fiqih"
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs font-mono text-[#211E19] focus:outline-none focus:border-[#174B35]"
                />
                <p className="text-[10px] text-gray-400 mt-1">Hanya huruf kecil, angka, dan tanda hubung (-).</p>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Kode Kelas DDC</label>
                  <input
                    type="text"
                    value={formData.ddc_class_code}
                    onChange={(e) => setFormData({ ...formData, ddc_class_code: e.target.value })}
                    placeholder="Contoh: 297.4"
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs font-mono text-[#211E19] focus:outline-none focus:border-[#174B35]"
                  />
                  <p className="text-[10px] text-gray-400 mt-1">Notasi klasifikasi Dewey.</p>
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#211E19] mb-1">Kategori Induk (Opsional)</label>
                  <select
                    value={formData.parent_id}
                    onChange={(e) => setFormData({ ...formData, parent_id: e.target.value })}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] bg-white focus:outline-none focus:border-[#174B35]"
                  >
                    <option value="">Tidak ada induk (Tingkat Utama)</option>
                    {categories
                      .filter(c => !editingCategory || c.id !== editingCategory.id)
                      .map(c => (
                        <option key={c.id} value={c.id}>{c.name}</option>
                      ))}
                  </select>
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#211E19] mb-1">Deskripsi Singkat</label>
                <textarea
                  rows={3}
                  value={formData.description}
                  onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                  placeholder="Cakupan pembahasan dan taksonomi naskah dalam bidang ini..."
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#211E19] focus:outline-none focus:border-[#174B35]"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowModal(false)}
                  className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-gray-50 transition-all"
                >
                  Batal
                </button>
                <button
                  type="submit"
                  disabled={submitting}
                  className="py-2.5 px-5 rounded-xl bg-[#174B35] hover:bg-[#123d2b] active:bg-[#0e271c] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50 transition-all"
                >
                  {submitting ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Check className="w-3.5 h-3.5 text-[#D9B76A]" />}
                  <span>{editingCategory ? 'Simpan Perubahan' : 'Tambahkan Kategori'}</span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ======================================================== */}
      {/* Modal Konfirmasi Hapus Kategori (In-App Modal Aman)       */}
      {/* ======================================================== */}
      {deleteTargetCategory && (
        <div className="fixed inset-0 bg-black/60 backdrop-blur-xs z-50 flex items-center justify-center p-4">
          <div className="bg-white rounded-3xl max-w-md w-full p-6 shadow-2xl border border-red-200 space-y-4">
            <div className="flex items-center space-x-3 pb-3 border-b border-gray-100">
              <div className="w-10 h-10 rounded-2xl bg-red-100 text-red-600 flex items-center justify-center shrink-0">
                <Trash2 className="w-5 h-5" />
              </div>
              <div>
                <h3 className="font-bold text-base text-[#211E19]">Hapus Kategori Koleksi</h3>
                <p className="text-xs text-gray-500">Konfirmasi penghapusan taksonomi dari database</p>
              </div>
            </div>

            <div className="p-4 rounded-2xl bg-red-50/70 border border-red-100 space-y-2 text-xs text-red-900">
              <p>
                Anda akan menghapus kategori: <strong className="text-red-950 font-bold">{deleteTargetCategory.name}</strong>
              </p>
              <p className="text-[11px] font-mono text-red-700">
                Slug: /{deleteTargetCategory.slug} {deleteTargetCategory.ddc_class_code ? `| DDC: ${deleteTargetCategory.ddc_class_code}` : ''}
              </p>
              {(deleteTargetCategory.book_count ?? 0) > 0 ? (
                <div className="p-2.5 rounded-xl bg-amber-100/80 border border-amber-300 text-amber-950 text-[11px] font-medium mt-2">
                  ⚠️ Kategori ini menaungi <strong>{deleteTargetCategory.book_count} naskah buku</strong>. Menghapus kategori ini tidak akan menghapus berkas buku; status kategori buku-buku tersebut akan secara otomatis dialihkan menjadi <strong>'Tanpa Kategori'</strong>.
                </div>
              ) : (
                <p className="text-[11px] text-emerald-800 font-medium">
                  ✓ Kategori ini belum memiliki buku terikat, sehingga aman dihapus seketika.
                </p>
              )}
            </div>

            <div className="flex items-center justify-end space-x-2 pt-2">
              <button
                type="button"
                disabled={deleting}
                onClick={() => setDeleteTargetCategory(null)}
                className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#594A3B] hover:bg-gray-50 transition-all disabled:opacity-50"
              >
                Batal
              </button>
              <button
                type="button"
                disabled={deleting}
                onClick={handleConfirmDelete}
                className="py-2.5 px-5 rounded-xl bg-red-600 hover:bg-red-700 active:bg-red-800 text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50 transition-all"
              >
                {deleting ? <Loader2 className="w-3.5 h-3.5 animate-spin" /> : <Trash2 className="w-3.5 h-3.5" />}
                <span>{deleting ? 'Menghapus...' : 'Ya, Hapus Kategori'}</span>
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
