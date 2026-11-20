import React, { useState, useEffect, useRef } from 'react';
import { Category } from '../../types/database';
import {
  FolderColorTheme,
  MAX_FOLDERS_PER_SHELF,
  chunkCategoriesIntoShelves
} from '../../services/categoryColorService';
import { Category3DArchiveFolder } from './Category3DArchiveFolder';
import { useLanguage } from '../../contexts/LanguageContext';

interface CategoryWithCount extends Category {
  book_count?: number;
}

interface Category3DShelfStackProps {
  categories: CategoryWithCount[];
  getThemeForCategory: (category: CategoryWithCount) => FolderColorTheme;
  onOpenFolder: (category: CategoryWithCount) => void;
  onEditCategory?: (category: CategoryWithCount) => void;
  onDeleteCategory?: (category: CategoryWithCount) => void;
}

const MOBILE_FOLDERS_PER_SHELF = 3;

/**
 * Rak Buku 3D Perpustakaan:
 * - Desktop & Tablet (>= 640px):
 *   Tampilan HANYA SATU RAK 3D (maksimal 6 folder per tingkat rak).
 *   Apabila jumlah folder > 6, area di dalam satu rak ini dapat di-scroll vertikal ke bawah untuk memunculkan
 *   Rak Tingkat 2 (sementara Rak Tingkat 1 bergeser ke atas), dan sebaliknya apabila di-scroll ke atas,
 *   TANPA mempengaruhi scroll halaman utama.
 * - Mobile (< 640px):
 *   Mengikuti desain rak 3D desktop dalam skala ringkas (3 folder ukuran xs per tingkat rak) agar seluruh
 *   folder tetap proporsional, rapi, dan tidak terpotong scroll horizontal.
 */
export const Category3DShelfStack: React.FC<Category3DShelfStackProps> = ({
  categories,
  getThemeForCategory,
  onOpenFolder,
  onEditCategory,
  onDeleteCategory
}) => {
  const { isIndonesian } = useLanguage();
  const shelfTiers = chunkCategoriesIntoShelves(categories, MAX_FOLDERS_PER_SHELF);
  const totalTiers = Math.max(1, shelfTiers.length);
  const mobileShelfTiers = chunkCategoriesIntoShelves(categories, MOBILE_FOLDERS_PER_SHELF);
  const totalMobileTiers = Math.max(1, mobileShelfTiers.length);

  const [activeTierIndex, setActiveTierIndex] = useState(0);
  const shelfScrollRef = useRef<HTMLDivElement | null>(null);
  const wheelLockRef = useRef<number>(0);

  // Sinkronkan posisi apabila daftar kategori berubah (misal saat pencarian)
  useEffect(() => {
    if (activeTierIndex >= totalTiers) {
      const clamped = Math.max(0, totalTiers - 1);
      setActiveTierIndex(clamped);
      if (shelfScrollRef.current) {
        shelfScrollRef.current.scrollTo({
          top: clamped * shelfScrollRef.current.clientHeight,
          behavior: 'smooth'
        });
      }
    }
  }, [totalTiers, activeTierIndex]);

  // Kunci event wheel pada rak 3D ketika memiliki > 1 tingkat rak untuk menggeser
  // Rak Tingkat 1 ke atas dan memunculkan Rak Tingkat 2 (dan sebaliknya),
  // tanpa menghambat scroll halaman utama jika hanya ada 1 tingkat rak atau di batas akhir.
  useEffect(() => {
    const el = shelfScrollRef.current;
    if (!el || totalTiers <= 1) return;

    const handleWheel = (e: WheelEvent) => {
      // Biarkan scroll horizontal trackpad berjalan alami
      if (Math.abs(e.deltaX) > Math.abs(e.deltaY)) return;
      if (Math.abs(e.deltaY) < 6) return;

      const tierHeight = el.clientHeight || 256;
      const currentIdx = Math.round(el.scrollTop / tierHeight);
      const isScrollingDown = e.deltaY > 0;
      const canScrollTier = isScrollingDown
        ? currentIdx < totalTiers - 1
        : currentIdx > 0;

      if (!canScrollTier) {
        return;
      }

      e.preventDefault();
      e.stopPropagation();

      const now = Date.now();
      if (now - wheelLockRef.current < 240) return;
      wheelLockRef.current = now;

      const nextIdx = isScrollingDown
        ? Math.min(totalTiers - 1, currentIdx + 1)
        : Math.max(0, currentIdx - 1);

      setActiveTierIndex(nextIdx);
      el.scrollTo({
        top: nextIdx * tierHeight,
        behavior: 'smooth'
      });
    };

    el.addEventListener('wheel', handleWheel, { passive: false });
    return () => {
      el.removeEventListener('wheel', handleWheel);
    };
  }, [totalTiers]);

  const handleScroll = () => {
    const el = shelfScrollRef.current;
    if (!el || !el.clientHeight) return;
    const idx = Math.min(
      totalTiers - 1,
      Math.max(0, Math.round(el.scrollTop / el.clientHeight))
    );
    if (idx !== activeTierIndex) {
      setActiveTierIndex(idx);
    }
  };

  return (
    <div className="flex-1 min-h-0 flex flex-col">
      {/* =================================================================== */}
      {/* 1. TAMPILAN MOBILE (< 640px): MINIATUR RAK 3D RESPONSIF LAYAR PENUH */}
      {/* =================================================================== */}
      <div
        className="sm:hidden flex-1 flex flex-col rounded-2xl bg-[#0F0B08] border border-white/5 shadow-inner overflow-hidden min-h-[calc(100dvh-21rem)] max-h-[calc(100dvh-14.5rem)]"
        data-testid="category-3d-shelf-mobile-single"
      >
        <div
          className={`flex-1 flex flex-col ${
            totalMobileTiers > 2
              ? 'justify-start overflow-y-auto overscroll-contain snap-y snap-mandatory scrollbar-thin scrollbar-thumb-[#2EAF90]/40'
              : 'justify-evenly'
          }`}
        >
          {mobileShelfTiers.map((tierCategories, tierIdx) => {
            const tierNumber = tierIdx + 1;

            return (
              <div
                key={`mobile-shelf-tier-${tierNumber}`}
                className={`w-full snap-start shrink-0 pt-3 pb-2.5 px-1.5 flex flex-col justify-end ${
                  totalMobileTiers <= 2 ? 'flex-1' : 'min-h-[164px]'
                }`}
              >
                <div className="grid grid-cols-3 gap-1.5 items-end justify-items-center w-full pb-1">
                  {tierCategories.map((c) => (
                    <Category3DArchiveFolder
                      key={c.id}
                      category={c}
                      theme={getThemeForCategory(c)}
                      size="xs"
                      onOpenFolder={onOpenFolder}
                      onEditCategory={onEditCategory}
                      onDeleteCategory={onDeleteCategory}
                    />
                  ))}
                </div>

                {/* Papan Rak Kayu Cokelat Tua di Bawah Deretan Folder Mobile */}
                <div
                  className="w-full h-3 rounded-xs mt-0.5 relative shrink-0"
                  style={{
                    background:
                      'linear-gradient(180deg, #4A3423 0%, #362518 60%, #24170E 100%)',
                    boxShadow:
                      '0 6px 14px rgba(0, 0, 0, 0.7), inset 0 1px 0 rgba(46, 175, 144, 0.25)'
                  }}
                >
                  {totalMobileTiers > 1 && (
                    <span className="absolute right-2 top-1/2 -translate-y-1/2 text-[7px] font-mono font-bold text-[#2EAF90]/85 tracking-widest uppercase">
                      {isIndonesian ? 'Tingkat' : 'Tier'} {tierNumber} / {totalMobileTiers}
                    </span>
                  )}
                </div>
              </div>
            );
          })}
        </div>
      </div>

      {/* =================================================================== */}
      {/* 2. TAMPILAN TABLET & DESKTOP (>= 640px):                            */}
      {/*    HANYA SATU RAK YANG TAMPIL (6 FOLDER/TINGKAT), BISA DI-SCROLL    */}
      {/*    KE TINGKAT 2 DST. TANPA MEMPENGARUHI HALAMAN UTAMA               */}
      {/* =================================================================== */}
      <div className="hidden sm:block relative">
        <div
          ref={shelfScrollRef}
          onScroll={handleScroll}
          data-testid="category-3d-single-shelf-scroll"
          className="h-[246px] lg:h-[260px] overflow-y-auto overscroll-contain snap-y snap-mandatory scroll-smooth rounded-2xl bg-[#0F0B08] border border-white/5 shadow-inner scrollbar-thin scrollbar-thumb-[#2EAF90]/40"
        >
          {shelfTiers.map((tierCategories, tierIdx) => {
            const tierNumber = tierIdx + 1;

            return (
              <div
                key={`shelf-tier-${tierNumber}`}
                className="h-[246px] lg:h-[260px] w-full snap-start snap-always shrink-0 pt-5 pb-3 px-4 lg:px-5 flex flex-col justify-end relative"
              >
                {/* Deretan Maksimal 6 Folder di Atas Rak */}
                <div className="w-full overflow-x-auto lg:overflow-x-visible pb-2 pt-1 scrollbar-thin scrollbar-thumb-[#2EAF90]/40">
                  <div className="min-w-max lg:min-w-0 grid grid-cols-6 gap-3 lg:gap-4 xl:gap-6 items-end justify-items-center mx-auto px-1">
                    {tierCategories.map((c) => (
                      <Category3DArchiveFolder
                        key={c.id}
                        category={c}
                        theme={getThemeForCategory(c)}
                        size="sm"
                        onOpenFolder={onOpenFolder}
                        onEditCategory={onEditCategory}
                        onDeleteCategory={onDeleteCategory}
                      />
                    ))}
                  </div>
                </div>

                {/* Papan Rak Kayu Cokelat Tua di Bawah Deretan 6 Folder */}
                <div
                  className="w-full h-4 rounded-xs mt-1 relative shrink-0"
                  style={{
                    background:
                      'linear-gradient(180deg, #4A3423 0%, #362518 60%, #24170E 100%)',
                    boxShadow:
                      '0 8px 18px rgba(0, 0, 0, 0.7), inset 0 1px 0 rgba(46, 175, 144, 0.25)'
                  }}
                >
                  {totalTiers > 1 && (
                    <span className="absolute right-3 top-1/2 -translate-y-1/2 text-[8px] font-mono font-bold text-[#2EAF90]/80 tracking-widest uppercase">
                      {isIndonesian ? 'Tingkat' : 'Tier'} {tierNumber} / {totalTiers}
                    </span>
                  )}
                </div>
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
};
