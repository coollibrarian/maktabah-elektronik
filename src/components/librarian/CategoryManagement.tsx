import React, { useState, useEffect, useMemo } from 'react';
import { 
  FolderTree, 
  Plus, 
  Trash2, 
  AlertCircle, 
  CheckCircle2, 
  Loader2, 
  X,
  Check,
  Search,
  BookOpen,
  Layers,
  Palette,
  Sparkles,
  Lock,
  Pipette
} from 'lucide-react';
import { catalogService } from '../../services/catalogService';
import { Category } from '../../types/database';
import { generateSlug, validateCategoryInput } from '../../lib/catalog-helpers';
import { useLanguage } from '../../contexts/LanguageContext';
import {
  categoryColorService,
  createCustomFolderTheme,
  normalizeHexColor
} from '../../services/categoryColorService';
import { Category3DShelfStack } from './Category3DShelfStack';
import { CategoryOpenFolderModal } from './CategoryOpenFolderModal';

interface CategoryWithCount extends Category {
  book_count?: number;
}

interface CategoryManagementProps {
  onSelectCategory?: (categoryId: string) => void;
}

export function CategoryManagement({ onSelectCategory }: CategoryManagementProps) {
  const { t, isIndonesian } = useLanguage();
  const [categories, setCategories] = useState<CategoryWithCount[]>([]);
  const [loading, setLoading] = useState(false);
  const [searchQuery, setSearchQuery] = useState('');

  // State Pemetaan Warna Folder Unik per Kategori
  const [colorVersion, setColorVersion] = useState(0);

  // State Folder 3D yang Sedang Dibuka Satu Halaman Penuh (Gambar 3)
  const [openedFolderCategory, setOpenedFolderCategory] = useState<CategoryWithCount | null>(null);

  // Modal Pengaturan Warna Folder Cepat (+ Fitur Warna Custom Pustakawan)
  const [showColorSettingsModal, setShowColorSettingsModal] = useState(false);
  const [selectedColorCategoryId, setSelectedColorCategoryId] = useState<string>('');
  const [colorSettingsError, setColorSettingsError] = useState<string | null>(null);
  const [colorSettingsSuccess, setColorSettingsSuccess] = useState<string | null>(null);
  const [customHexSettings, setCustomHexSettings] = useState<string>('#2B5B46');
  const [customNameSettings, setCustomNameSettings] = useState<string>('');

  // Modal Tambah / Edit Kategori (+ Fitur Warna Custom Pustakawan)
  const [showModal, setShowModal] = useState(false);
  const [editingCategory, setEditingCategory] = useState<Category | null>(null);
  const [formData, setFormData] = useState({
    name: '',
    slug: '',
    description: '',
    ddc_class_code: '',
    parent_id: '',
    folder_color_id: 'emerald'
  });
  const [customHexForm, setCustomHexForm] = useState<string>('#2B5B46');
  const [customNameForm, setCustomNameForm] = useState<string>('');
  const [submitting, setSubmitting] = useState(false);
  const [modalError, setModalError] = useState<string | null>(null);

  // Modal Konfirmasi Hapus Kategori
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
        if (res.categories.length > 0 && !selectedColorCategoryId) {
          setSelectedColorCategoryId(res.categories[0].id);
        }
      }
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadCategories();
  }, []);

  useEffect(() => {
    const handleColorsUpdated = () => setColorVersion((v) => v + 1);
    window.addEventListener('maktabah:category_colors_updated', handleColorsUpdated);
    return () => window.removeEventListener('maktabah:category_colors_updated', handleColorsUpdated);
  }, []);

  // Pemetaan warna unik untuk setiap kategori
  const categoryColorMap = useMemo(() => {
    return categoryColorService.resolveCategoryColorMap(categories);
  }, [categories, colorVersion]);

  // Gabungan palet warna bawaan + warna custom yang telah dibuat pustakawan
  const allFolderThemes = useMemo(() => {
    return categoryColorService.getAllAvailableFolderThemes();
  }, [colorVersion]);

  const getThemeForCategory = (cat: Category) => {
    const colorId = categoryColorMap[cat.id];
    return categoryColorService.resolveThemeByIdOrHex(colorId);
  };

  const handleOpenAdd = () => {
    setEditingCategory(null);
    const defaultAvailableColorId = categoryColorService.getFirstAvailableColorId(categories, null);
    setFormData({
      name: '',
      slug: '',
      description: '',
      ddc_class_code: '',
      parent_id: '',
      folder_color_id: defaultAvailableColorId
    });
    setCustomHexForm('#2B5B46');
    setCustomNameForm('');
    setModalError(null);
    setShowModal(true);
  };

  const handleOpenEdit = (c: Category) => {
    const currentColorId =
      categoryColorMap[c.id] ||
      categoryColorService.getFirstAvailableColorId(categories, c.id);
    const resolvedTheme = categoryColorService.resolveThemeByIdOrHex(currentColorId);
    setEditingCategory(c);
    setFormData({
      name: c.name,
      slug: c.slug,
      description: c.description || '',
      ddc_class_code: c.ddc_class_code || '',
      parent_id: c.parent_id || '',
      folder_color_id: currentColorId
    });
    setCustomHexForm(resolvedTheme.swatchHex || '#2B5B46');
    setCustomNameForm(resolvedTheme.isCustom ? resolvedTheme.name : '');
    setModalError(null);
    setShowModal(true);
  };

  const handleNameChange = (val: string) => {
    setFormData((prev) => ({
      ...prev,
      name: val,
      slug: editingCategory ? prev.slug : generateSlug(val)
    }));
  };

  // Handler saat memilih warna folder di dalam Modal Tambah/Edit Kategori (Menolak jika warna sudah dipakai kategori lain)
  const handleSelectColorInForm = (colorId: string, customLabel?: string) => {
    const check = categoryColorService.validateUniqueCategoryColor(
      colorId,
      categories,
      editingCategory?.id || null
    );
    if (!check.valid) {
      setModalError(
        isIndonesian
          ? check.error || 'Warna folder tersebut sudah digunakan oleh kategori lain.'
          : check.conflictingCategory
          ? `Folder color rejected because it is already used by category "${check.conflictingCategory.name}". Please choose another unique color.`
          : 'This folder color is already used by another category.'
      );
      return;
    }
    if (colorId.startsWith('custom:') || colorId.startsWith('#')) {
      const theme = createCustomFolderTheme(colorId, customLabel);
      categoryColorService.saveCustomFolderThemeToPalette(theme);
      setColorVersion((v) => v + 1);
      setModalError(null);
      setFormData((prev) => ({ ...prev, folder_color_id: theme.id }));
      return;
    }
    setModalError(null);
    setFormData((prev) => ({ ...prev, folder_color_id: colorId }));
  };

  // Handler saat pustakawan menerapkan warna custom di Modal Tambah/Edit Kategori
  const handleApplyCustomColorInForm = () => {
    const cleanHex = normalizeHexColor(customHexForm);
    if (!cleanHex) {
      setModalError(
        isIndonesian
          ? 'Format kode warna HEX tidak valid. Gunakan format #RRGGBB (contoh: #2B5B46).'
          : 'Invalid HEX color code format. Use #RRGGBB format (e.g., #2B5B46).'
      );
      return;
    }
    const customId = `custom:${cleanHex}`;
    handleSelectColorInForm(customId, customNameForm.trim() || undefined);
  };

  // Handler saat mengubah warna folder di Modal Pengaturan Warna Folder
  const handleApplyColorSetting = (colorId: string, customName?: string) => {
    setColorSettingsError(null);
    setColorSettingsSuccess(null);

    if (!selectedColorCategoryId) return;
    const targetCat = categories.find((c) => c.id === selectedColorCategoryId);
    if (!targetCat) return;

    const check = categoryColorService.validateUniqueCategoryColor(
      colorId,
      categories,
      selectedColorCategoryId
    );
    if (!check.valid) {
      setColorSettingsError(
        isIndonesian
          ? check.error || 'Warna folder ditolak karena sudah digunakan oleh kategori lain.'
          : check.conflictingCategory
          ? `Folder color rejected because it is already used by category "${check.conflictingCategory.name}". Please choose another unique color.`
          : 'Folder color rejected because it is already used by another category.'
      );
      return;
    }

    const result = categoryColorService.setCategoryFolderColor(
      selectedColorCategoryId,
      colorId,
      categories,
      customName
    );

    if (!result.success) {
      setColorSettingsError(
        isIndonesian
          ? result.error || 'Warna folder ditolak karena sudah digunakan oleh kategori lain.'
          : 'Folder color rejected because it is already used by another category.'
      );
      return;
    }

    const chosenTheme = categoryColorService.resolveThemeByIdOrHex(colorId, customName);
    setColorVersion((v) => v + 1);
    setColorSettingsSuccess(
      isIndonesian
        ? `Warna folder kategori "${targetCat.name}" berhasil diatur menjadi "${chosenTheme.name}" (${chosenTheme.swatchHex}).`
        : `Folder color for category "${targetCat.name}" has been updated to "${chosenTheme.name}" (${chosenTheme.swatchHex}).`
    );
  };

  // Handler saat pustakawan menyimpan warna custom baru di Modal Pengaturan Warna Folder
  const handleApplyCustomColorSetting = () => {
    const cleanHex = normalizeHexColor(customHexSettings);
    if (!cleanHex) {
      setColorSettingsError(
        isIndonesian
          ? 'Format kode warna HEX tidak valid. Masukkan kode HEX 6 digit seperti #2B5B46.'
          : 'Invalid HEX color code format. Please enter a 6-digit HEX code such as #2B5B46.'
      );
      setColorSettingsSuccess(null);
      return;
    }
    handleApplyColorSetting(`custom:${cleanHex}`, customNameSettings.trim() || undefined);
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

    // Validasi keunikan warna folder sebelum menyimpan kategori
    const colorCheck = categoryColorService.validateUniqueCategoryColor(
      formData.folder_color_id,
      categories,
      editingCategory?.id || null
    );
    if (!colorCheck.valid) {
      setModalError(
        isIndonesian
          ? colorCheck.error || 'Warna folder ditolak karena sudah digunakan oleh kategori lain.'
          : colorCheck.conflictingCategory
          ? `Folder color rejected because it is already used by category "${colorCheck.conflictingCategory.name}".`
          : 'Folder color rejected because it is already used by another category.'
      );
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
          setModalError(
            res.error ||
              (isIndonesian ? 'Gagal memperbarui kategori.' : 'Failed to update category.')
          );
        } else {
          categoryColorService.setCategoryFolderColor(
            editingCategory.id,
            formData.folder_color_id,
            categories,
            customNameForm.trim() || undefined
          );
          setColorVersion((v) => v + 1);
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Kategori "${payload.name}" beserta warna foldernya berhasil diperbarui!`
              : `Category "${payload.name}" and its folder color have been updated!`
          });
          setShowModal(false);
          await loadCategories();
        }
      } else {
        const res = await catalogService.createCategory(payload);
        if (!res.success) {
          setModalError(
            res.error ||
              (isIndonesian
                ? 'Gagal menambahkan kategori baru.'
                : 'Failed to create new category.')
          );
        } else {
          const updatedRes = await catalogService.getCategoriesWithBookCounts();
          if (!updatedRes.error && updatedRes.categories) {
            setCategories(updatedRes.categories);
            const createdCat = updatedRes.categories.find(
              (c) => c.slug === payload.slug || c.name === payload.name
            );
            if (createdCat) {
              categoryColorService.setCategoryFolderColor(
                createdCat.id,
                formData.folder_color_id,
                updatedRes.categories,
                customNameForm.trim() || undefined
              );
              setColorVersion((v) => v + 1);
            }
          } else {
            await loadCategories();
          }
          setNotification({
            type: 'success',
            message: isIndonesian
              ? `Kategori baru "${payload.name}" berhasil ditambahkan ke Rak Folder 3D!`
              : `New category "${payload.name}" has been added to the 3D Folder Shelf!`
          });
          setShowModal(false);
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
          message: isIndonesian
            ? affected > 0
              ? `Kategori "${deleteTargetCategory.name}" berhasil dihapus. ${affected} buku dialihkan ke 'Tanpa Kategori'.`
              : `Kategori "${deleteTargetCategory.name}" berhasil dihapus.`
            : affected > 0
            ? `Category "${deleteTargetCategory.name}" deleted. ${affected} books reassigned to 'Uncategorized'.`
            : `Category "${deleteTargetCategory.name}" deleted.`
        });
        if (openedFolderCategory?.id === deleteTargetCategory.id) {
          setOpenedFolderCategory(null);
        }
        setDeleteTargetCategory(null);
        await loadCategories();
      } else {
        setNotification({
          type: 'error',
          message:
            res.error ||
            (isIndonesian
              ? 'Gagal menghapus kategori dari database.'
              : 'Failed to delete category from database.')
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
    return categories.filter(
      (c) =>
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
    const withDdcCount = categories.filter((c) => !!c.ddc_class_code).length;
    return { totalCategories, totalBooksAssigned, withDdcCount };
  }, [categories]);

  // Pratinjau tema custom di Modal Pengaturan Warna
  const previewCustomSettingsTheme = useMemo(() => {
    return createCustomFolderTheme(customHexSettings, customNameSettings.trim() || undefined);
  }, [customHexSettings, customNameSettings]);

  // Pratinjau tema yang sedang dipilih di Modal Tambah/Edit
  const selectedFormTheme = useMemo(() => {
    return categoryColorService.resolveThemeByIdOrHex(
      formData.folder_color_id,
      customNameForm.trim() || undefined
    );
  }, [formData.folder_color_id, customNameForm, colorVersion]);

  return (
    <div className="w-full space-y-4 lg:space-y-6">
      {/* Header Halaman */}
      <div className="flex flex-wrap items-center justify-between gap-2 shrink-0">
        <div className="min-w-0">
          <h2 className="text-base sm:text-xl lg:text-2xl font-bold text-[#166554] tracking-tight truncate">
            {t('manageCategoryTitle')}
          </h2>
          <p className="hidden sm:block text-xs text-[#2E5244] mt-0.5 truncate">
            {t('manageCategorySubtitle')}
          </p>
        </div>

        <div className="flex items-center gap-1.5 sm:gap-2 shrink-0">
          <button
            type="button"
            onClick={() => {
              const targetId = selectedColorCategoryId || categories[0]?.id || '';
              if (targetId) {
                setSelectedColorCategoryId(targetId);
                const currentTheme = categoryColorService.resolveThemeByIdOrHex(
                  categoryColorMap[targetId]
                );
                setCustomHexSettings(currentTheme.swatchHex || '#2B5B46');
                setCustomNameSettings(currentTheme.isCustom ? currentTheme.name : '');
              }
              setColorSettingsError(null);
              setColorSettingsSuccess(null);
              setShowColorSettingsModal(true);
            }}
            className="py-1.5 sm:py-2.5 px-2.5 sm:px-3.5 rounded-xl bg-white border border-[#2EAF90]/30 hover:bg-[#FAF7F0] text-[#166554] text-[11px] sm:text-xs font-semibold flex items-center space-x-1.5 transition-colors cursor-pointer"
            title={
              isIndonesian
                ? 'Atur warna preset maupun warna custom unik untuk masing-masing folder kategori'
                : 'Configure preset or custom unique colors for each category folder'
            }
          >
            <Palette className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#2EAF90]" />
            <span>{isIndonesian ? 'Warna Folder' : 'Folder Colors'}</span>
          </button>

          <button
            type="button"
            onClick={handleOpenAdd}
            className="py-1.5 sm:py-2.5 px-3 sm:px-4 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:bg-[#0e271c] text-white text-[11px] sm:text-xs font-semibold flex items-center justify-center space-x-1.5 sm:space-x-2 transition-colors cursor-pointer shrink-0"
          >
            <Plus className="w-3.5 h-3.5 sm:w-4 sm:h-4 text-[#2EAF90]" />
            <span>{t('addNewCategoryBtn')}</span>
          </button>
        </div>
      </div>

      {/* Ringkasan Statistik Singkat (3 Kolom Sejajar) */}
      <div className="grid grid-cols-3 gap-2 sm:gap-3 shrink-0">
        <div className="p-3 sm:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-[#166554]/10 flex items-center justify-center text-[#166554] shrink-0">
            <FolderTree className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-[#166554]" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#2E5244] truncate">
              {t('totalCategoriesLabel')}
            </p>
            <p className="text-sm sm:text-lg font-bold tabular-nums text-[#0D3222]">{stats.totalCategories}</p>
          </div>
        </div>

        <div className="p-3 sm:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-[#2EAF90]/20 flex items-center justify-center text-[#166554] shrink-0">
            <BookOpen className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-[#166554]" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#2E5244] truncate">
              {t('categorizedBooksLabel')}
            </p>
            <p className="text-sm sm:text-lg font-bold tabular-nums text-[#0D3222] truncate">
              {stats.totalBooksAssigned}
            </p>
          </div>
        </div>

        <div className="p-3 sm:p-4 rounded-2xl bg-white border border-[#2EAF90]/20 flex items-center space-x-2 sm:space-x-3.5">
          <div className="w-7 h-7 sm:w-10 sm:h-10 rounded-xl bg-amber-50 flex items-center justify-center text-amber-800 shrink-0">
            <Layers className="w-3.5 h-3.5 sm:w-5 sm:h-5 text-amber-700" />
          </div>
          <div className="min-w-0">
            <p className="text-[9px] sm:text-[11px] font-semibold text-[#2E5244] truncate">
              {t('hasDdcCodeLabel')}
            </p>
            <p className="text-sm sm:text-lg font-bold tabular-nums text-[#0D3222] truncate">
              {stats.withDdcCount}
            </p>
          </div>
        </div>
      </div>

      {/* Banner Notifikasi */}
      {notification && (
        <div
          className={`p-2.5 sm:p-3.5 rounded-2xl text-xs flex items-center justify-between border shrink-0 ${
            notification.type === 'success'
              ? 'bg-emerald-50 border-emerald-200 text-emerald-800'
              : 'bg-red-50 border-red-200 text-red-800'
          }`}
        >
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
            {t('close')}
          </button>
        </div>
      )}

      {/* Bar Pencarian Kategori */}
      <div className="p-2.5 sm:p-3.5 rounded-2xl bg-white border border-[#2EAF90]/20 flex items-center justify-between gap-2 shrink-0">
        <div className="relative flex-1 sm:max-w-md">
          <Search className="w-3.5 h-3.5 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder={t('searchCategoryPlaceholder')}
            className="w-full pl-9 pr-8 py-1.5 sm:py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
          />
          {searchQuery && (
            <button
              onClick={() => setSearchQuery('')}
              className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 text-gray-400 hover:text-gray-600"
              title={t('reset')}
            >
              <X className="w-3.5 h-3.5" />
            </button>
          )}
        </div>

        <div className="hidden sm:flex text-xs text-[#2E5244] items-center gap-2 shrink-0 tabular-nums">
          <span>
            {t('showingRecords')} <strong>{filteredCategories.length}</strong> / {categories.length}
          </span>
        </div>
      </div>

      {/* ===================================================================== */}
      {/* RAK ARSIP DOKUMEN & FOLDER KEILMUAN 3D BERTINGKAT                     */}
      {/* ===================================================================== */}
      <div className="rounded-2xl bg-[#19120D] border border-[#2EAF90]/25 p-3 sm:p-6 lg:p-7 shadow-sm space-y-3 sm:space-y-5 shrink-0">
        {/* Header Rak Arsip 3D */}
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-2 sm:gap-3 pb-2.5 sm:pb-4 border-b border-white/10">
          <div className="flex items-start sm:items-center space-x-2.5 sm:space-x-3.5">
            {/* Ikon Rak Buku Hijau Berbingkai Emas */}
            <div className="w-8 h-8 sm:w-12 sm:h-12 rounded-lg sm:rounded-2xl bg-[#166554] border border-[#2EAF90]/40 flex items-center justify-center text-[#2EAF90] shrink-0">
              <span className="font-mono font-extrabold text-[11px] sm:text-base tracking-tighter">
                |||\
              </span>
            </div>

            <div className="space-y-0.5 sm:space-y-1 min-w-0">
              <div className="flex items-center flex-wrap gap-1.5 sm:gap-2">
                <h3 className="font-serif font-bold text-[13px] sm:text-xl text-white tracking-tight leading-snug">
                  {isIndonesian
                    ? 'Rak Arsip Dokumen & Folder Keilmuan 3D'
                    : '3D Document Archive & Knowledge Folder Shelf'}
                </h3>
                <span className="px-1.5 sm:px-2.5 py-0.5 rounded-md bg-[#2E2213] border border-[#2EAF90]/45 text-[#2EAF90] font-mono font-bold text-[8.5px] sm:text-[10px] tracking-widest uppercase shrink-0">
                  {isIndonesian ? 'INTERAKTIF' : 'INTERACTIVE'}
                </span>
              </div>
              <p className="text-[10.5px] sm:text-xs text-white/75 leading-snug sm:leading-relaxed line-clamp-2 sm:line-clamp-none">
                {isIndonesian
                  ? 'Klik salah satu jilid folder di rak bawah untuk menarik dokumen keluar dari rak dan membukanya satu layar penuh.'
                  : 'Click any folder volume on the shelf below to pull the document out of the shelf and open it in full-page view.'}
              </p>
            </div>
          </div>

          <div className="flex items-center space-x-1.5 sm:space-x-2 text-[#2EAF90] font-mono text-[10px] sm:text-xs shrink-0 self-end lg:self-center">
            <Sparkles className="w-3 h-3 sm:w-3.5 sm:h-3.5 text-[#2EAF90]" />
            <span>
              {isIndonesian ? 'Pilih Folder untuk Membuka' : 'Select a Folder to Open'}
            </span>
          </div>
        </div>

        {/* Konten Rak Buku 3D */}
        {loading ? (
          <div className="py-16 text-center text-[#2EAF90] bg-[#0F0B08] rounded-2xl border border-white/5">
            <Loader2 className="w-7 h-7 animate-spin mx-auto text-[#2EAF90] mb-2.5" />
            <span className="text-xs font-mono">
              {isIndonesian
                ? 'Memuat jilid folder keilmuan 3D...'
                : 'Loading 3D knowledge folders...'}
            </span>
          </div>
        ) : filteredCategories.length === 0 ? (
          <div className="py-14 px-4 text-center text-white/80 bg-[#0F0B08] rounded-2xl border border-white/5 space-y-2">
            <FolderTree className="w-10 h-10 text-[#2EAF90] mx-auto mb-1" />
            <p className="font-bold text-sm text-white">{t('noCategoriesFound')}</p>
            {searchQuery && (
              <button
                type="button"
                onClick={() => setSearchQuery('')}
                className="text-xs font-bold text-[#2EAF90] underline cursor-pointer"
              >
                {t('reset')}
              </button>
            )}
          </div>
        ) : (
          <Category3DShelfStack
            categories={filteredCategories}
            getThemeForCategory={getThemeForCategory}
            onOpenFolder={(cat) => setOpenedFolderCategory(cat)}
            onEditCategory={(cat) => handleOpenEdit(cat)}
            onDeleteCategory={(cat) => setDeleteTargetCategory(cat)}
          />
        )}
      </div>

      {/* ===================================================================== */}
      {/* MODAL HALAMAN PENUH BUKU/FOLDER TERBUKA (Sesuai Gambar 3)             */}
      {/* ===================================================================== */}
      {openedFolderCategory && (
        <CategoryOpenFolderModal
          category={openedFolderCategory}
          theme={getThemeForCategory(openedFolderCategory)}
          onClose={() => setOpenedFolderCategory(null)}
          onNavigateToCatalog={(catId) => {
            setOpenedFolderCategory(null);
            onSelectCategory?.(catId);
          }}
          onEditCategory={(cat) => {
            setOpenedFolderCategory(null);
            handleOpenEdit(cat);
          }}
          onDeleteCategory={(cat) => {
            setOpenedFolderCategory(null);
            setDeleteTargetCategory(cat);
          }}
        />
      )}

      {/* ===================================================================== */}
      {/* MODAL PENGATURAN WARNA FOLDER UNIK (+ WARNA CUSTOM PUSTAKAWAN)        */}
      {/* ===================================================================== */}
      {showColorSettingsModal && (
        <div className="fixed inset-0 bg-black/55 z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-2xl w-full p-5 sm:p-6 shadow-xl border border-[#2EAF90]/25 space-y-4 max-h-[calc(100dvh-1.5rem)] sm:max-h-[92dvh] overflow-y-auto overscroll-contain">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2.5">
                <div className="w-8 h-8 rounded-xl bg-[#166554] flex items-center justify-center text-[#2EAF90]">
                  <Palette className="w-4 h-4" />
                </div>
                <div>
                  <h3 className="font-bold text-sm sm:text-base text-[#166554]">
                    {isIndonesian
                      ? 'Pengaturan Warna Folder Kategori 3D'
                      : '3D Category Folder Color Settings'}
                  </h3>
                  <p className="text-[11px] text-[#2E5244]">
                    {isIndonesian ? (
                      <>
                        Pilih dari palet atau buat <strong>Warna Custom</strong> sendiri (sistem otomatis menolak warna yang sama).
                      </>
                    ) : (
                      <>
                        Choose from the palette or create a <strong>Custom Color</strong> (duplicate colors are automatically rejected).
                      </>
                    )}
                  </p>
                </div>
              </div>
              <button
                type="button"
                onClick={() => setShowColorSettingsModal(false)}
                className="text-gray-400 hover:text-gray-700 p-1 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {colorSettingsError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-800 text-xs flex items-start space-x-2">
                <AlertCircle className="w-4 h-4 text-red-600 shrink-0 mt-0.5" />
                <span>{colorSettingsError}</span>
              </div>
            )}

            {colorSettingsSuccess && (
              <div className="p-3 rounded-xl bg-emerald-50 border border-emerald-200 text-emerald-800 text-xs flex items-start space-x-2">
                <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0 mt-0.5" />
                <span>{colorSettingsSuccess}</span>
              </div>
            )}

            {/* 1. Pilih Kategori yang Akan Diatur Warnanya */}
            <div>
              <label className="block text-xs font-bold text-[#0D3222] mb-1.5">
                {isIndonesian ? '1. Pilih Kategori' : '1. Select Category'}
              </label>
              <select
                value={selectedColorCategoryId}
                onChange={(e) => {
                  const nextId = e.target.value;
                  setSelectedColorCategoryId(nextId);
                  const currentTheme = categoryColorService.resolveThemeByIdOrHex(
                    categoryColorMap[nextId]
                  );
                  setCustomHexSettings(currentTheme.swatchHex || '#2B5B46');
                  setCustomNameSettings(currentTheme.isCustom ? currentTheme.name : '');
                  setColorSettingsError(null);
                  setColorSettingsSuccess(null);
                }}
                className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs font-semibold text-[#0D3222] bg-[#FAF7F0] focus:outline-none focus:border-[#166554]"
              >
                {categories.map((c) => {
                  const assignedTheme = getThemeForCategory(c);
                  return (
                    <option key={c.id} value={c.id}>
                      {c.name} — {isIndonesian ? 'Warna Saat Ini' : 'Current Color'}:{' '}
                      {assignedTheme.name} ({assignedTheme.swatchHex})
                    </option>
                  );
                })}
              </select>
            </div>

            {/* 2. FITUR WARNA CUSTOM PUSTAKAWAN */}
            <div className="p-3.5 sm:p-4 rounded-2xl bg-[#FAF7F0] border border-[#2EAF90]/40 space-y-3">
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center space-x-2">
                  <Pipette className="w-4 h-4 text-[#166554]" />
                  <span className="text-xs font-bold text-[#166554]">
                    {isIndonesian
                      ? '2. Buat & Atur Warna Custom Pustakawan'
                      : '2. Create & Set Librarian Custom Color'}
                  </span>
                </div>
                <span className="text-[10px] font-mono px-2 py-0.5 rounded bg-[#166554]/10 text-[#166554] font-semibold">
                  {isIndonesian ? 'Bebas Pilih HEX' : 'Custom HEX Picker'}
                </span>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-12 gap-2.5 items-end">
                {/* Color Picker + Input HEX */}
                <div className="sm:col-span-5">
                  <label className="block text-[11px] font-semibold text-[#2E5244] mb-1">
                    {isIndonesian ? 'Pilih Warna / Kode HEX' : 'Pick Color / HEX Code'}
                  </label>
                  <div className="flex items-center space-x-2">
                    <input
                      type="color"
                      aria-label={
                        isIndonesian ? 'Pemilih Warna Custom Folder' : 'Custom Folder Color Picker'
                      }
                      value={normalizeHexColor(customHexSettings) || '#2B5B46'}
                      onChange={(e) => setCustomHexSettings(e.target.value.toUpperCase())}
                      className="w-10 h-9 rounded-lg border border-[#2EAF90]/60 cursor-pointer bg-white p-0.5 shrink-0"
                    />
                    <input
                      type="text"
                      value={customHexSettings}
                      onChange={(e) => setCustomHexSettings(e.target.value)}
                      placeholder="#2B5B46"
                      maxLength={7}
                      className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs font-mono font-bold text-[#0D3222] bg-white focus:outline-none focus:border-[#166554]"
                    />
                  </div>
                </div>

                {/* Nama Warna Custom (Opsional) */}
                <div className="sm:col-span-4">
                  <label className="block text-[11px] font-semibold text-[#2E5244] mb-1">
                    {isIndonesian
                      ? 'Nama Warna Custom (Opsional)'
                      : 'Custom Color Name (Optional)'}
                  </label>
                  <input
                    type="text"
                    value={customNameSettings}
                    onChange={(e) => setCustomNameSettings(e.target.value)}
                    placeholder={isIndonesian ? 'Mis: Hijau Andalusia' : 'e.g. Andalusian Green'}
                    className="w-full px-3 py-2 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-white focus:outline-none focus:border-[#166554]"
                  />
                </div>

                {/* Tombol Terapkan Warna Custom */}
                <div className="sm:col-span-3">
                  <button
                    type="button"
                    onClick={handleApplyCustomColorSetting}
                    className="w-full py-2 px-3 rounded-xl bg-[#166554] hover:bg-[#0D3222] text-[#2EAF90] text-xs font-bold flex items-center justify-center space-x-1.5 shadow-xs transition-all cursor-pointer"
                  >
                    <Check className="w-3.5 h-3.5" />
                    <span>{isIndonesian ? 'Pakai Custom' : 'Apply Custom'}</span>
                  </button>
                </div>
              </div>

              {/* Pratinjau Mini Jilid 3D Warna Custom */}
              <div className="flex items-center justify-between pt-2 border-t border-[#2EAF90]/20 text-[11px]">
                <div className="flex items-center space-x-2.5">
                  <span
                    className="w-6 h-6 rounded-lg border border-[#2EAF90] shadow-xs shrink-0"
                    style={{ background: previewCustomSettingsTheme.bgGradient }}
                  />
                  <span className="text-[#2E5244]">
                    {isIndonesian ? 'Pratinjau Custom:' : 'Custom Preview:'}{' '}
                    <strong className="text-[#0D3222]">{previewCustomSettingsTheme.name}</strong>{' '}
                    <span className="font-mono text-[10px] text-gray-500">
                      ({previewCustomSettingsTheme.swatchHex})
                    </span>
                  </span>
                </div>
                <span className="text-[10px] text-[#2E5244] italic hidden sm:inline">
                  {isIndonesian
                    ? 'Otomatis dicek agar tidak sama dengan kategori lain'
                    : 'Automatically checked to prevent duplicate colors'}
                </span>
              </div>
            </div>

            {/* 3. Daftar Palet Warna Folder 3D (Bawaan + Custom Tersimpan) */}
            <div>
              <label className="block text-xs font-bold text-[#0D3222] mb-2">
                {isIndonesian
                  ? `3. Atau Pilih dari Katalog Palet Warna Folder (${allFolderThemes.length} Warna)`
                  : `3. Or Choose from Folder Color Palette (${allFolderThemes.length} Colors)`}
              </label>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-2 max-h-60 overflow-y-auto pr-1">
                {allFolderThemes.map((paletteItem) => {
                  const currentCategoryColorId = selectedColorCategoryId
                    ? categoryColorMap[selectedColorCategoryId]
                    : '';
                  const currentCategoryTheme =
                    categoryColorService.resolveThemeByIdOrHex(currentCategoryColorId);
                  const isCurrentSelected =
                    currentCategoryColorId === paletteItem.id ||
                    currentCategoryTheme.swatchHex.toUpperCase() ===
                      paletteItem.swatchHex.toUpperCase();

                  const usedByOtherCategory = categories.find((c) => {
                    if (c.id === selectedColorCategoryId) return false;
                    const otherColorId = categoryColorMap[c.id];
                    const otherTheme = categoryColorService.resolveThemeByIdOrHex(otherColorId);
                    return (
                      otherColorId === paletteItem.id ||
                      otherTheme.swatchHex.toUpperCase() === paletteItem.swatchHex.toUpperCase()
                    );
                  });

                  return (
                    <button
                      key={paletteItem.id}
                      type="button"
                      onClick={() => handleApplyColorSetting(paletteItem.id, paletteItem.name)}
                      className={`p-2.5 rounded-xl border text-left flex items-center justify-between gap-2 transition-all cursor-pointer ${
                        isCurrentSelected
                          ? 'border-[#166554] bg-emerald-50/70 ring-2 ring-[#166554]/30'
                          : usedByOtherCategory
                          ? 'border-gray-200 bg-gray-50/80 opacity-80 hover:border-red-300'
                          : 'border-gray-200 bg-white hover:border-[#166554]/50'
                      }`}
                    >
                      <div className="flex items-center space-x-2.5 min-w-0">
                        <span
                          className="w-6 h-6 rounded-lg shrink-0 border border-[#2EAF90]/60 shadow-xs"
                          style={{ background: paletteItem.bgGradient }}
                        />
                        <div className="min-w-0">
                          <div className="flex items-center gap-1.5">
                            <p className="text-xs font-bold text-[#0D3222] truncate">
                              {paletteItem.name}
                            </p>
                            {paletteItem.isCustom && (
                              <span className="px-1.5 py-0.2 rounded bg-amber-100 text-amber-900 font-mono text-[9px] font-bold shrink-0">
                                CUSTOM
                              </span>
                            )}
                          </div>
                          {usedByOtherCategory ? (
                            <p className="text-[10px] text-amber-800 font-medium truncate">
                              {isIndonesian ? 'Dipakai:' : 'Used by:'} {usedByOtherCategory.name}
                            </p>
                          ) : isCurrentSelected ? (
                            <p className="text-[10px] text-emerald-700 font-bold">
                              {isIndonesian ? 'Sedang Digunakan' : 'Currently Used'} (
                              {paletteItem.swatchHex})
                            </p>
                          ) : (
                            <p className="text-[10px] text-gray-400 font-mono">
                              {isIndonesian ? 'Tersedia' : 'Available'} &bull;{' '}
                              {paletteItem.swatchHex}
                            </p>
                          )}
                        </div>
                      </div>

                      {isCurrentSelected ? (
                        <Check className="w-4 h-4 text-[#166554] shrink-0" />
                      ) : usedByOtherCategory ? (
                        <Lock className="w-3.5 h-3.5 text-amber-700 shrink-0" />
                      ) : null}
                    </button>
                  );
                })}
              </div>
            </div>

            <div className="flex justify-end pt-2 border-t border-gray-100">
              <button
                type="button"
                onClick={() => setShowColorSettingsModal(false)}
                className="px-4 py-2 rounded-xl bg-[#166554] text-[#2EAF90] text-xs font-bold cursor-pointer"
              >
                {isIndonesian ? 'Selesai' : 'Done'}
              </button>
            </div>
          </div>
        </div>
      )}

      {/* ===================================================================== */}
      {/* MODAL TAMBAH / EDIT KATEGORI (+ WARNA FOLDER & WARNA CUSTOM)          */}
      {/* ===================================================================== */}
      {showModal && (
        <div className="fixed inset-0 bg-black/55 z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-lg w-full p-5 sm:p-6 shadow-xl border border-[#2EAF90]/20 space-y-4 max-h-[calc(100dvh-1.5rem)] sm:max-h-[92dvh] overflow-y-auto overscroll-contain">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <div className="flex items-center space-x-2">
                <div className="w-7 h-7 rounded-lg bg-[#166554] flex items-center justify-center text-[#2EAF90]">
                  <FolderTree className="w-4 h-4" />
                </div>
                <h3 className="font-bold text-base text-[#166554]">
                  {editingCategory
                    ? isIndonesian
                      ? 'Edit Kategori & Warna Folder'
                      : 'Edit Category & Folder Color'
                    : isIndonesian
                    ? 'Tambah Kategori Baru'
                    : 'Add New Category'}
                </h3>
              </div>
              <button
                onClick={() => setShowModal(false)}
                className="text-gray-400 hover:text-gray-700 p-1 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            {modalError && (
              <div className="p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-start space-x-2">
                <AlertCircle className="w-4 h-4 shrink-0 text-red-600 mt-0.5" />
                <span>{modalError}</span>
              </div>
            )}

            <form onSubmit={handleSubmit} className="space-y-3.5">
              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Nama Kategori' : 'Category Name'}{' '}
                  <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  required
                  value={formData.name}
                  onChange={(e) => handleNameChange(e.target.value)}
                  placeholder={
                    isIndonesian ? 'Contoh: Fiqih & Ushul Fiqih' : 'e.g. Fiqh & Jurisprudence'
                  }
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  Slug URL <span className="text-red-500">*</span>
                </label>
                <input
                  type="text"
                  required
                  value={formData.slug}
                  onChange={(e) =>
                    setFormData({
                      ...formData,
                      slug: e.target.value.toLowerCase().replace(/\s+/g, '-')
                    })
                  }
                  placeholder="fiqih-ushul-fiqih"
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs font-mono text-[#0D3222] focus:outline-none focus:border-[#166554]"
                />
                <p className="text-[10px] text-gray-400 mt-1">
                  {isIndonesian
                    ? 'Hanya huruf kecil, angka, dan tanda hubung (-).'
                    : 'Lowercase letters, numbers, and hyphens (-) only.'}
                </p>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Kode Kelas DDC' : 'DDC Class Code'}
                  </label>
                  <input
                    type="text"
                    value={formData.ddc_class_code}
                    onChange={(e) =>
                      setFormData({ ...formData, ddc_class_code: e.target.value })
                    }
                    placeholder={isIndonesian ? 'Contoh: 297.4' : 'e.g. 297.4'}
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs font-mono text-[#0D3222] focus:outline-none focus:border-[#166554]"
                  />
                  <p className="text-[10px] text-gray-400 mt-1">
                    {isIndonesian ? 'Notasi klasifikasi Dewey.' : 'Dewey classification notation.'}
                  </p>
                </div>

                <div>
                  <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                    {isIndonesian ? 'Kategori Induk (Opsional)' : 'Parent Category (Optional)'}
                  </label>
                  <select
                    value={formData.parent_id}
                    onChange={(e) =>
                      setFormData({ ...formData, parent_id: e.target.value })
                    }
                    className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] bg-white focus:outline-none focus:border-[#166554]"
                  >
                    <option value="">
                      {isIndonesian
                        ? 'Tidak ada induk (Tingkat Utama)'
                        : 'No parent (Top Level)'}
                    </option>
                    {categories
                      .filter((c) => !editingCategory || c.id !== editingCategory.id)
                      .map((c) => (
                        <option key={c.id} value={c.id}>
                          {c.name}
                        </option>
                      ))}
                  </select>
                </div>
              </div>

              {/* Pengaturan Warna Folder 3D (Palet + Warna Custom Pustakawan) */}
              <div className="space-y-2.5">
                <div className="flex items-center justify-between">
                  <label className="block text-xs font-semibold text-[#0D3222]">
                    {isIndonesian ? 'Warna Folder Buku 3D' : '3D Book Folder Color'}{' '}
                    <span className="text-red-500">*</span>
                  </label>
                  <div className="flex items-center space-x-1.5">
                    <span
                      className="w-3.5 h-3.5 rounded border border-[#2EAF90]"
                      style={{ background: selectedFormTheme.bgGradient }}
                    />
                    <span className="text-[10px] font-mono text-[#166554] font-bold">
                      {isIndonesian ? 'Terpilih:' : 'Selected:'} {selectedFormTheme.name} (
                      {selectedFormTheme.swatchHex})
                    </span>
                  </div>
                </div>

                {/* Kotak Buat Warna Custom di dalam Form Kategori */}
                <div className="p-2.5 rounded-xl bg-[#FAF7F0] border border-[#2EAF90]/40 space-y-2">
                  <div className="flex items-center justify-between">
                    <span className="text-[11px] font-bold text-[#166554] flex items-center gap-1.5">
                      <Pipette className="w-3.5 h-3.5" />
                      <span>
                        {isIndonesian
                          ? 'Atur Warna Custom Sendiri'
                          : 'Set Custom Color'}
                      </span>
                    </span>
                    <span className="text-[9px] font-mono text-[#2E5244]">
                      {isIndonesian ? 'Wajib Unik per Kategori' : 'Must Be Unique per Category'}
                    </span>
                  </div>

                  <div className="grid grid-cols-1 sm:grid-cols-12 gap-2 items-center">
                    <div className="sm:col-span-5 flex items-center space-x-1.5">
                      <input
                        type="color"
                        aria-label={
                          isIndonesian ? 'Pilih Warna Custom Form' : 'Pick Custom Color'
                        }
                        value={normalizeHexColor(customHexForm) || '#2B5B46'}
                        onChange={(e) => setCustomHexForm(e.target.value.toUpperCase())}
                        className="w-8 h-8 rounded border border-[#2EAF90]/60 cursor-pointer bg-white p-0.5 shrink-0"
                      />
                      <input
                        type="text"
                        value={customHexForm}
                        onChange={(e) => setCustomHexForm(e.target.value)}
                        placeholder="#2B5B46"
                        maxLength={7}
                        className="w-full px-2.5 py-1.5 rounded-lg border border-gray-200 text-xs font-mono font-bold text-[#0D3222] bg-white"
                      />
                    </div>
                    <div className="sm:col-span-4">
                      <input
                        type="text"
                        value={customNameForm}
                        onChange={(e) => setCustomNameForm(e.target.value)}
                        placeholder={
                          isIndonesian ? 'Nama warna (opsional)' : 'Color name (optional)'
                        }
                        className="w-full px-2.5 py-1.5 rounded-lg border border-gray-200 text-xs text-[#0D3222] bg-white"
                      />
                    </div>
                    <div className="sm:col-span-3">
                      <button
                        type="button"
                        onClick={handleApplyCustomColorInForm}
                        className="w-full py-1.5 px-2.5 rounded-lg bg-[#166554] hover:bg-[#0D3222] text-[#2EAF90] text-[11px] font-bold cursor-pointer"
                      >
                        {isIndonesian ? 'Pakai Custom' : 'Apply Custom'}
                      </button>
                    </div>
                  </div>
                </div>

                {/* Daftar Pilihan Palet + Custom */}
                <div className="grid grid-cols-2 gap-1.5 max-h-40 overflow-y-auto p-1.5 rounded-xl bg-[#FAF7F0] border border-gray-200">
                  {allFolderThemes.map((paletteItem) => {
                    const isSelected =
                      formData.folder_color_id === paletteItem.id ||
                      selectedFormTheme.swatchHex.toUpperCase() ===
                        paletteItem.swatchHex.toUpperCase();

                    const usedByOther = categories.find((c) => {
                      if (editingCategory && c.id === editingCategory.id) return false;
                      const otherColorId = categoryColorMap[c.id];
                      const otherTheme = categoryColorService.resolveThemeByIdOrHex(otherColorId);
                      return (
                        otherColorId === paletteItem.id ||
                        otherTheme.swatchHex.toUpperCase() === paletteItem.swatchHex.toUpperCase()
                      );
                    });

                    return (
                      <button
                        key={paletteItem.id}
                        type="button"
                        onClick={() => handleSelectColorInForm(paletteItem.id, paletteItem.name)}
                        className={`p-2 rounded-lg border text-left flex items-center justify-between gap-1.5 transition-all cursor-pointer ${
                          isSelected
                            ? 'border-[#166554] bg-emerald-50 ring-1 ring-[#166554]'
                            : usedByOther
                            ? 'border-gray-200 bg-gray-100/70 opacity-75 hover:border-red-300'
                            : 'border-gray-200 bg-white hover:border-[#166554]/50'
                        }`}
                      >
                        <div className="flex items-center space-x-2 min-w-0">
                          <span
                            className="w-4 h-4 rounded shrink-0 border border-[#2EAF90]/60"
                            style={{ background: paletteItem.bgGradient }}
                          />
                          <div className="min-w-0">
                            <p className="text-[11px] font-bold text-[#0D3222] truncate">
                              {paletteItem.name}
                            </p>
                            {usedByOther ? (
                              <p className="text-[9px] text-amber-800 truncate">
                                {isIndonesian ? 'Dipakai:' : 'Used by:'} {usedByOther.name}
                              </p>
                            ) : (
                              <p className="text-[9px] text-gray-400 font-mono">
                                {paletteItem.swatchHex}
                              </p>
                            )}
                          </div>
                        </div>
                        {isSelected ? (
                          <Check className="w-3.5 h-3.5 text-[#166554] shrink-0" />
                        ) : usedByOther ? (
                          <Lock className="w-3 h-3 text-amber-700 shrink-0" />
                        ) : null}
                      </button>
                    );
                  })}
                </div>
              </div>

              <div>
                <label className="block text-xs font-semibold text-[#0D3222] mb-1">
                  {isIndonesian ? 'Deskripsi Singkat' : 'Short Description'}
                </label>
                <textarea
                  rows={3}
                  value={formData.description}
                  onChange={(e) =>
                    setFormData({ ...formData, description: e.target.value })
                  }
                  placeholder={
                    isIndonesian
                      ? 'Cakupan pembahasan dan taksonomi naskah dalam bidang ini...'
                      : 'Scope and manuscript taxonomy in this subject area...'
                  }
                  className="w-full px-3.5 py-2.5 rounded-xl border border-gray-200 text-xs text-[#0D3222] focus:outline-none focus:border-[#166554]"
                />
              </div>

              <div className="flex items-center justify-end space-x-2 pt-3 border-t border-gray-100">
                <button
                  type="button"
                  onClick={() => setShowModal(false)}
                  className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244] hover:bg-gray-50 transition-all cursor-pointer"
                >
                  {t('cancel')}
                </button>
                <button
                  type="submit"
                  disabled={submitting}
                  className="py-2.5 px-5 rounded-xl bg-[#166554] hover:bg-[#0D3222] active:bg-[#0e271c] text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50 transition-all cursor-pointer"
                >
                  {submitting ? (
                    <Loader2 className="w-3.5 h-3.5 animate-spin" />
                  ) : (
                    <Check className="w-3.5 h-3.5 text-[#2EAF90]" />
                  )}
                  <span>
                    {editingCategory
                      ? isIndonesian
                        ? 'Simpan Perubahan'
                        : 'Save Changes'
                      : isIndonesian
                      ? 'Tambahkan Kategori'
                      : 'Add Category'}
                  </span>
                </button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* ===================================================================== */}
      {/* MODAL KONFIRMASI HAPUS KATEGORI                                       */}
      {/* ===================================================================== */}
      {deleteTargetCategory && (
        <div className="fixed inset-0 bg-black/55 z-50 flex items-center justify-center p-3 sm:p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-md w-full max-h-[calc(100dvh-1.5rem)] sm:max-h-[90dvh] overflow-y-auto overscroll-contain p-5 sm:p-6 shadow-xl border border-red-200 space-y-4">
            <div className="flex items-center space-x-3 pb-3 border-b border-gray-100">
              <div className="w-10 h-10 rounded-2xl bg-red-100 text-red-600 flex items-center justify-center shrink-0">
                <Trash2 className="w-5 h-5" />
              </div>
              <div>
                <h3 className="font-bold text-base text-[#0D3222]">
                  {isIndonesian ? 'Hapus Kategori Koleksi' : 'Delete Collection Category'}
                </h3>
                <p className="text-xs text-gray-500">
                  {isIndonesian
                    ? 'Konfirmasi penghapusan taksonomi dari database'
                    : 'Confirm taxonomy deletion from database'}
                </p>
              </div>
            </div>

            <div className="p-4 rounded-2xl bg-red-50/70 border border-red-100 space-y-2 text-xs text-red-900">
              <p>
                {isIndonesian
                  ? 'Anda akan menghapus kategori:'
                  : 'You are about to delete category:'}{' '}
                <strong className="text-red-950 font-bold">
                  {deleteTargetCategory.name}
                </strong>
              </p>
              <p className="text-[11px] font-mono text-red-700">
                Slug: /{deleteTargetCategory.slug}{' '}
                {deleteTargetCategory.ddc_class_code
                  ? `| DDC: ${deleteTargetCategory.ddc_class_code}`
                  : ''}
              </p>
              {(deleteTargetCategory.book_count ?? 0) > 0 ? (
                <div className="p-2.5 rounded-xl bg-amber-100/80 border border-amber-300 text-amber-950 text-[11px] font-medium mt-2">
                  {isIndonesian ? (
                    <>
                      ⚠️ Kategori ini menaungi{' '}
                      <strong>{deleteTargetCategory.book_count} naskah buku</strong>. Menghapus
                      kategori ini tidak akan menghapus berkas buku; status kategori buku-buku
                      tersebut akan secara otomatis dialihkan menjadi{' '}
                      <strong>'Tanpa Kategori'</strong>.
                    </>
                  ) : (
                    <>
                      ⚠️ This category contains{' '}
                      <strong>{deleteTargetCategory.book_count} books</strong>. Deleting this
                      category will not delete the book files; those books will be automatically
                      reassigned to <strong>'Uncategorized'</strong>.
                    </>
                  )}
                </div>
              ) : (
                <p className="text-[11px] text-emerald-800 font-medium">
                  {isIndonesian
                    ? '✓ Kategori ini belum memiliki buku terikat, sehingga aman dihapus seketika.'
                    : '✓ This category has no linked books and can be safely deleted immediately.'}
                </p>
              )}
            </div>

            <div className="flex items-center justify-end space-x-2 pt-2">
              <button
                type="button"
                disabled={deleting}
                onClick={() => setDeleteTargetCategory(null)}
                className="py-2.5 px-4 rounded-xl border border-gray-200 text-xs font-semibold text-[#2E5244] hover:bg-gray-50 transition-all disabled:opacity-50 cursor-pointer"
              >
                {t('cancel')}
              </button>
              <button
                type="button"
                disabled={deleting}
                onClick={handleConfirmDelete}
                className="py-2.5 px-5 rounded-xl bg-red-600 hover:bg-red-700 active:bg-red-800 text-white text-xs font-semibold flex items-center space-x-1.5 shadow-sm disabled:opacity-50 transition-all cursor-pointer"
              >
                {deleting ? (
                  <Loader2 className="w-3.5 h-3.5 animate-spin" />
                ) : (
                  <Trash2 className="w-3.5 h-3.5" />
                )}
                <span>
                  {deleting
                    ? isIndonesian
                      ? 'Menghapus...'
                      : 'Deleting...'
                    : isIndonesian
                    ? 'Ya, Hapus Kategori'
                    : 'Yes, Delete Category'}
                </span>
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
