import { Category } from '../types/database';

export interface FolderColorTheme {
  id: string;
  name: string;
  bgGradient: string;
  spineColor: string;
  borderColor: string;
  accentColor: string;
  swatchHex: string;
  isCustom?: boolean;
}

const STORAGE_KEY = 'maktabah_category_folder_colors_v1';
const CUSTOM_PALETTE_STORAGE_KEY = 'maktabah_custom_folder_palette_v1';
export const MAX_FOLDERS_PER_SHELF = 6;

/**
 * Palet Warna Folder Arsip Keilmuan 3D Bawaan (16 Warna Unik Berbeda)
 */
export const FOLDER_COLOR_PALETTE: FolderColorTheme[] = [
  {
    id: 'emerald',
    name: 'Hijau Zamrud Maktabah',
    bgGradient: 'linear-gradient(155deg, #1B4D36 0%, #143B29 55%, #0D291C 100%)',
    spineColor: '#0A2116',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#16422F'
  },
  {
    id: 'crimson',
    name: 'Merah Marun Klasik',
    bgGradient: 'linear-gradient(155deg, #5A1E1A 0%, #461512 55%, #330E0C 100%)',
    spineColor: '#280A08',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#4E1915'
  },
  {
    id: 'navy',
    name: 'Biru Dongker Akademik',
    bgGradient: 'linear-gradient(155deg, #1C314A 0%, #142438 55%, #0D1826 100%)',
    spineColor: '#09111C',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#182A3E'
  },
  {
    id: 'umber',
    name: 'Cokelat Perunggu Turats',
    bgGradient: 'linear-gradient(155deg, #4B3520 0%, #3A2817 55%, #291B0F 100%)',
    spineColor: '#20150B',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#44301D'
  },
  {
    id: 'slate_pine',
    name: 'Hijau Pinus Gelap',
    bgGradient: 'linear-gradient(155deg, #243C32 0%, #1B2E26 55%, #12201A 100%)',
    spineColor: '#0D1813',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#1F342B'
  },
  {
    id: 'plum',
    name: 'Ungu Aubergine Klasik',
    bgGradient: 'linear-gradient(155deg, #432635 0%, #331C28 55%, #24121C 100%)',
    spineColor: '#1B0D15',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#3B212E'
  },
  {
    id: 'teal_deep',
    name: 'Biru Toska Samudra',
    bgGradient: 'linear-gradient(155deg, #17464A 0%, #103538 55%, #0A2426 100%)',
    spineColor: '#071B1C',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#133B3E'
  },
  {
    id: 'burgundy_wine',
    name: 'Merah Anggur Andalusia',
    bgGradient: 'linear-gradient(155deg, #54182B 0%, #3F1120 55%, #2B0A15 100%)',
    spineColor: '#210710',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#4A1525'
  },
  {
    id: 'indigo_night',
    name: 'Nila Malam Cordova',
    bgGradient: 'linear-gradient(155deg, #2B2850 0%, #201D3E 55%, #15132B 100%)',
    spineColor: '#0F0D20',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#232142'
  },
  {
    id: 'olive_grove',
    name: 'Hijau Zaitun Kuno',
    bgGradient: 'linear-gradient(155deg, #3C4624 0%, #2E361B 55%, #1F2511 100%)',
    spineColor: '#171C0C',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#333B1E'
  },
  {
    id: 'copper_rust',
    name: 'Tembaga Terakota',
    bgGradient: 'linear-gradient(155deg, #5E301C 0%, #482314 55%, #33180C 100%)',
    spineColor: '#261108',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#522918'
  },
  {
    id: 'charcoal_gold',
    name: 'Hitam Arang Baghdad',
    bgGradient: 'linear-gradient(155deg, #2F2C28 0%, #22201D 55%, #161513 100%)',
    spineColor: '#100F0D',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#262421'
  },
  {
    id: 'sapphire_royal',
    name: 'Biru Safir Timur',
    bgGradient: 'linear-gradient(155deg, #1B3C63 0%, #132C4A 55%, #0C1D33 100%)',
    spineColor: '#081526',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#163252'
  },
  {
    id: 'forest_moss',
    name: 'Hijau Lumut Atlas',
    bgGradient: 'linear-gradient(155deg, #2A4F2B 0%, #1E3B1F 55%, #132714 100%)',
    spineColor: '#0D1C0E',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#234224'
  },
  {
    id: 'mahogany_wood',
    name: 'Cokelat Mahoni Tua',
    bgGradient: 'linear-gradient(155deg, #4E2720 0%, #3B1C17 55%, #28120E 100%)',
    spineColor: '#1E0C0A',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#42211B'
  },
  {
    id: 'amethyst_dark',
    name: 'Ungu Kecubung Kerajaan',
    bgGradient: 'linear-gradient(155deg, #382247 0%, #2A1836 55%, #1C0F24 100%)',
    spineColor: '#130919',
    borderColor: 'rgba(217, 183, 106, 0.28)',
    accentColor: '#D9B76A',
    swatchHex: '#2E1C3B'
  }
];

/**
 * Menormalisasi kode warna HEX menjadi format 6 digit huruf besar (#RRGGBB).
 */
export function normalizeHexColor(input: string): string | null {
  if (!input || typeof input !== 'string') return null;
  const trimmed = input.trim();
  const match6 = /^#?([0-9a-fA-F]{6})$/.exec(trimmed);
  if (match6) {
    return `#${match6[1].toUpperCase()}`;
  }
  const match3 = /^#?([0-9a-fA-F]{3})$/.exec(trimmed);
  if (match3) {
    const [r, g, b] = match3[1].toUpperCase().split('');
    return `#${r}${r}${g}${g}${b}${b}`;
  }
  return null;
}

function adjustHexBrightness(hex: string, factor: number): string {
  const clean = hex.replace('#', '');
  const r = Math.min(255, Math.max(0, Math.round(parseInt(clean.slice(0, 2), 16) * factor)));
  const g = Math.min(255, Math.max(0, Math.round(parseInt(clean.slice(2, 4), 16) * factor)));
  const b = Math.min(255, Math.max(0, Math.round(parseInt(clean.slice(4, 6), 16) * factor)));
  const toHex = (n: number) => n.toString(16).padStart(2, '0').toUpperCase();
  return `#${toHex(r)}${toHex(g)}${toHex(b)}`;
}

/**
 * Membuat tema warna folder 3D lengkap dari kode warna HEX custom pilihan pustakawan.
 */
export function createCustomFolderTheme(
  hexInput: string,
  customName?: string
): FolderColorTheme {
  const rawHex = hexInput?.startsWith('custom:')
    ? hexInput.slice('custom:'.length)
    : hexInput;
  const normalizedHex = normalizeHexColor(rawHex) || '#2B5B46';

  const lighterHex = adjustHexBrightness(normalizedHex, 1.18);
  const darkerHex = adjustHexBrightness(normalizedHex, 0.72);
  const spineHex = adjustHexBrightness(normalizedHex, 0.54);
  const cleanLabel = customName?.trim() || `Warna Custom (${normalizedHex})`;

  return {
    id: `custom:${normalizedHex}`,
    name: cleanLabel,
    bgGradient: `linear-gradient(155deg, ${lighterHex} 0%, ${normalizedHex} 55%, ${darkerHex} 100%)`,
    spineColor: spineHex,
    borderColor: 'rgba(217, 183, 106, 0.32)',
    accentColor: '#D9B76A',
    swatchHex: normalizedHex,
    isCustom: true
  };
}

export function getCustomFolderPalette(): FolderColorTheme[] {
  if (typeof window === 'undefined' || !window.localStorage) return [];
  try {
    const raw = window.localStorage.getItem(CUSTOM_PALETTE_STORAGE_KEY);
    if (!raw) return [];
    const parsed = JSON.parse(raw);
    if (!Array.isArray(parsed)) return [];
    const items: FolderColorTheme[] = [];
    for (const entry of parsed) {
      if (entry && typeof entry.swatchHex === 'string' && normalizeHexColor(entry.swatchHex)) {
        const theme = createCustomFolderTheme(entry.swatchHex, entry.name);
        items.push(theme);
      }
    }
    return items;
  } catch {
    return [];
  }
}

export function saveCustomFolderThemeToPalette(
  input: string | FolderColorTheme,
  customName?: string
): { theme: FolderColorTheme | null; error?: string } {
  let theme: FolderColorTheme;
  if (typeof input === 'string') {
    const rawHex = input.startsWith('custom:') ? input.slice('custom:'.length) : input;
    const validHex = normalizeHexColor(rawHex);
    if (!validHex) {
      return { theme: null, error: 'Format kode warna HEX tidak valid (contoh: #2B4C3F).' };
    }
    theme = createCustomFolderTheme(validHex, customName);
  } else {
    theme = input;
  }

  if (typeof window !== 'undefined' && window.localStorage) {
    try {
      const existing = getCustomFolderPalette();
      const filtered = existing.filter(
        (c) => c.swatchHex.toUpperCase() !== theme.swatchHex.toUpperCase()
      );
      const next = [
        { swatchHex: theme.swatchHex, name: theme.name },
        ...filtered.map((c) => ({ swatchHex: c.swatchHex, name: c.name }))
      ].slice(0, 24);
      window.localStorage.setItem(CUSTOM_PALETTE_STORAGE_KEY, JSON.stringify(next));
    } catch {
      // Ignore storage quota errors
    }
  }

  return { theme };
}

export function getAllAvailableFolderThemes(): FolderColorTheme[] {
  const customThemes = getCustomFolderPalette();
  const presetHexSet = new Set(FOLDER_COLOR_PALETTE.map((p) => p.swatchHex.toUpperCase()));
  const uniqueCustom = customThemes.filter(
    (c) => !presetHexSet.has(c.swatchHex.toUpperCase())
  );
  return [...FOLDER_COLOR_PALETTE, ...uniqueCustom];
}

export function resolveThemeByIdOrHex(
  colorIdOrHex?: string | null,
  customName?: string
): FolderColorTheme {
  if (!colorIdOrHex) return FOLDER_COLOR_PALETTE[0];

  const allThemes = getAllAvailableFolderThemes();
  const directMatch = allThemes.find((t) => t.id === colorIdOrHex);
  if (directMatch) {
    if (customName && directMatch.isCustom) {
      return { ...directMatch, name: customName };
    }
    return directMatch;
  }

  if (colorIdOrHex.startsWith('custom:')) {
    const rawHex = colorIdOrHex.slice('custom:'.length);
    const validHex = normalizeHexColor(rawHex);
    if (validHex) {
      const byHex = allThemes.find((t) => t.swatchHex.toUpperCase() === validHex);
      if (byHex && !customName) return byHex;
      return createCustomFolderTheme(validHex, customName);
    }
  }

  const normalized = normalizeHexColor(colorIdOrHex);
  if (normalized) {
    const byHex = allThemes.find((t) => t.swatchHex.toUpperCase() === normalized);
    if (byHex && !customName) return byHex;
    return createCustomFolderTheme(normalized, customName);
  }

  return FOLDER_COLOR_PALETTE[0];
}

function readStoredColorMap(): Record<string, string> {
  if (typeof window === 'undefined' || !window.localStorage) return {};
  try {
    const raw = window.localStorage.getItem(STORAGE_KEY);
    if (!raw) return {};
    const parsed = JSON.parse(raw);
    if (parsed && typeof parsed === 'object' && !Array.isArray(parsed)) {
      return parsed as Record<string, string>;
    }
    return {};
  } catch {
    return {};
  }
}

function writeStoredColorMap(map: Record<string, string>): void {
  if (typeof window === 'undefined' || !window.localStorage) return;
  try {
    window.localStorage.setItem(STORAGE_KEY, JSON.stringify(map));
    window.dispatchEvent(
      new CustomEvent('maktabah:category_colors_updated', { detail: { map } })
    );
  } catch {
    // Ignore storage errors
  }
}

function getPreferredDefaultColorId(category: Pick<Category, 'name' | 'slug'>): string | null {
  const key = `${category.name} ${category.slug}`.toLowerCase();
  if (key.includes('artificial') || key.includes('ai')) return 'emerald';
  if (key.includes('fiksi') || key.includes('sastra')) return 'crimson';
  if (key.includes('keuangan') || key.includes('ekonomi') || key.includes('finance')) return 'navy';
  if (key.includes('large language') || key.includes('llm')) return 'umber';
  if (key.includes('machine learning') || key.includes('ml')) return 'slate_pine';
  if (key.includes('psikologi') || key.includes('psychology')) return 'plum';
  return null;
}

/**
 * Menghasilkan pemetaan categoryId -> colorId (mendukung warna preset maupun custom:#RRGGBB)
 * yang menjamin setiap kategori memiliki warna unik (baik berdasarkan ID maupun kode HEX).
 */
export function resolveCategoryColorMap(
  categories: Pick<Category, 'id' | 'name' | 'slug'>[],
  customMap?: Record<string, string>
): Record<string, string> {
  const stored = customMap ?? readStoredColorMap();
  const result: Record<string, string> = {};
  const usedColorIds = new Set<string>();
  const usedHexes = new Set<string>();

  // 1. Terapkan warna yang tersimpan terlebih dahulu jika valid dan belum terpakai kategori lain
  for (const cat of categories) {
    const savedColorId = stored[cat.id];
    if (!savedColorId) continue;
    const resolvedTheme = resolveThemeByIdOrHex(savedColorId);
    if (!resolvedTheme) continue;
    const hexKey = resolvedTheme.swatchHex.toUpperCase();
    if (!usedColorIds.has(resolvedTheme.id) && !usedHexes.has(hexKey)) {
      result[cat.id] = resolvedTheme.id;
      usedColorIds.add(resolvedTheme.id);
      usedHexes.add(hexKey);
    }
  }

  // 2. Untuk kategori yang belum punya warna, coba warna default sesuai nama/slug (Gambar 1)
  for (const cat of categories) {
    if (result[cat.id]) continue;
    const preferred = getPreferredDefaultColorId(cat);
    if (preferred) {
      const resolvedTheme = resolveThemeByIdOrHex(preferred);
      if (
        resolvedTheme &&
        !usedColorIds.has(resolvedTheme.id) &&
        !usedHexes.has(resolvedTheme.swatchHex.toUpperCase())
      ) {
        result[cat.id] = resolvedTheme.id;
        usedColorIds.add(resolvedTheme.id);
        usedHexes.add(resolvedTheme.swatchHex.toUpperCase());
      }
    }
  }

  // 3. Untuk sisa kategori lainnya, pilih warna pertama dari palet yang belum digunakan
  for (const cat of categories) {
    if (result[cat.id]) continue;
    const available = FOLDER_COLOR_PALETTE.find(
      (c) => !usedColorIds.has(c.id) && !usedHexes.has(c.swatchHex.toUpperCase())
    );
    if (available) {
      result[cat.id] = available.id;
      usedColorIds.add(available.id);
      usedHexes.add(available.swatchHex.toUpperCase());
    } else {
      // Apabila jumlah kategori melebihi 16 warna bawaan, bangkitkan warna custom unik deterministik
      const idx = Object.keys(result).length + 1;
      const hue = (idx * 47) % 360;
      const r = Math.round(30 + ((hue * 3) % 70));
      const g = Math.round(25 + ((hue * 5) % 65));
      const b = Math.round(30 + ((hue * 7) % 75));
      const fallbackHex = `#${r.toString(16).padStart(2, '0')}${g
        .toString(16)
        .padStart(2, '0')}${b.toString(16).padStart(2, '0')}`.toUpperCase();
      const customId = `custom:${fallbackHex}`;
      result[cat.id] = customId;
      usedColorIds.add(customId);
      usedHexes.add(fallbackHex);
    }
  }

  return result;
}

export function getCategoryFolderTheme(
  category: Pick<Category, 'id' | 'name' | 'slug'>,
  allCategories: Pick<Category, 'id' | 'name' | 'slug'>[] = [category]
): FolderColorTheme {
  const map = resolveCategoryColorMap(allCategories);
  const colorId = map[category.id];
  return resolveThemeByIdOrHex(colorId) || FOLDER_COLOR_PALETTE[0];
}

export function getFirstAvailableColorId(
  allCategories: Pick<Category, 'id' | 'name' | 'slug'>[],
  excludeCategoryId?: string | null
): string {
  const map = resolveCategoryColorMap(allCategories);
  const usedIds = new Set<string>();
  const usedHexes = new Set<string>();

  for (const cat of allCategories) {
    if (excludeCategoryId && cat.id === excludeCategoryId) continue;
    const cid = map[cat.id];
    if (cid) {
      usedIds.add(cid);
      const t = resolveThemeByIdOrHex(cid);
      if (t) usedHexes.add(t.swatchHex.toUpperCase());
    }
  }

  const allThemes = getAllAvailableFolderThemes();
  const unused = allThemes.find(
    (c) => !usedIds.has(c.id) && !usedHexes.has(c.swatchHex.toUpperCase())
  );
  return unused ? unused.id : FOLDER_COLOR_PALETTE[0].id;
}

/**
 * Memvalidasi apakah suatu warna folder (preset maupun custom:#RRGGBB) dapat digunakan oleh kategori tertentu.
 * Menolak apabila warna dengan ID atau kode HEX yang sama sudah digunakan oleh kategori lain.
 */
export function validateUniqueCategoryColor(
  colorIdOrHex: string,
  allCategories: Pick<Category, 'id' | 'name' | 'slug'>[],
  currentCategoryId?: string | null,
  customMap?: Record<string, string>
): {
  valid: boolean;
  conflictingCategory?: Pick<Category, 'id' | 'name' | 'slug'>;
  error?: string;
  resolvedTheme?: FolderColorTheme;
} {
  const targetTheme = resolveThemeByIdOrHex(colorIdOrHex);
  if (!targetTheme) {
    return {
      valid: false,
      error: 'Warna folder yang dipilih tidak valid. Gunakan warna palet atau kode HEX 6 digit (contoh: #2B4C3F).'
    };
  }

  const targetHex = targetTheme.swatchHex.toUpperCase();
  const map = resolveCategoryColorMap(allCategories, customMap);

  for (const cat of allCategories) {
    if (currentCategoryId && cat.id === currentCategoryId) continue;
    const assignedId = map[cat.id];
    if (!assignedId) continue;
    const assignedTheme = resolveThemeByIdOrHex(assignedId);
    const assignedHex = assignedTheme?.swatchHex.toUpperCase();

    if (assignedId === targetTheme.id || (assignedHex && assignedHex === targetHex)) {
      return {
        valid: false,
        conflictingCategory: cat,
        error: `Warna folder "${targetTheme.name}" (${targetHex}) ditolak karena sudah digunakan oleh kategori "${cat.name}". Silakan pilih atau atur warna unik lainnya.`
      };
    }
  }

  return { valid: true, resolvedTheme: targetTheme };
}

/**
 * Menyimpan warna folder (preset atau custom) untuk suatu kategori setelah lolos validasi keunikan warna.
 */
export function setCategoryFolderColor(
  categoryId: string,
  colorIdOrHex: string,
  allCategories: Pick<Category, 'id' | 'name' | 'slug'>[],
  customName?: string
): { success: boolean; error?: string; theme?: FolderColorTheme } {
  let targetId = colorIdOrHex;
  if (colorIdOrHex.startsWith('#') || /^[0-9a-fA-F]{6}$/.test(colorIdOrHex.trim())) {
    const saved = saveCustomFolderThemeToPalette(colorIdOrHex, customName);
    if (!saved.theme) {
      return { success: false, error: saved.error };
    }
    targetId = saved.theme.id;
  } else if (colorIdOrHex.startsWith('custom:')) {
    const hexPart = colorIdOrHex.slice('custom:'.length);
    const saved = saveCustomFolderThemeToPalette(hexPart, customName);
    if (!saved.theme) {
      return { success: false, error: saved.error };
    }
    targetId = saved.theme.id;
  }

  const check = validateUniqueCategoryColor(targetId, allCategories, categoryId);
  if (!check.valid) {
    return { success: false, error: check.error };
  }

  const currentMap = resolveCategoryColorMap(allCategories);
  currentMap[categoryId] = check.resolvedTheme ? check.resolvedTheme.id : targetId;
  writeStoredColorMap(currentMap);
  return { success: true, theme: check.resolvedTheme };
}

/**
 * Membagi daftar kategori ke dalam tingkat-tingkat rak 3D perpustakaan,
 * di mana setiap 1 tingkat rak maksimal menampung 6 folder (MAX_FOLDERS_PER_SHELF = 6)
 * dan berulang ke tingkat rak di bawahnya (Tingkat 1, Tingkat 2, Tingkat 3, dst.).
 */
export function chunkCategoriesIntoShelves<T>(
  items: T[],
  maxPerShelf: number = MAX_FOLDERS_PER_SHELF
): T[][] {
  const safeCap = Math.max(1, maxPerShelf);
  if (items.length === 0) return [];
  const shelves: T[][] = [];
  for (let i = 0; i < items.length; i += safeCap) {
    shelves.push(items.slice(i, i + safeCap));
  }
  return shelves;
}

export const categoryColorService = {
  MAX_FOLDERS_PER_SHELF,
  FOLDER_COLOR_PALETTE,
  normalizeHexColor,
  createCustomFolderTheme,
  getCustomFolderPalette,
  saveCustomFolderThemeToPalette,
  getAllAvailableFolderThemes,
  resolveThemeByIdOrHex,
  resolveCategoryColorMap,
  getCategoryFolderTheme,
  getFirstAvailableColorId,
  validateUniqueCategoryColor,
  setCategoryFolderColor,
  chunkCategoriesIntoShelves
};
