import React, { useState, useEffect, useRef, useCallback } from 'react';
import { 
  X, 
  ChevronLeft, 
  ChevronRight, 
  ChevronsLeft, 
  ChevronsRight, 
  ZoomIn, 
  ZoomOut, 
  Maximize, 
  Minimize, 
  BookOpen, 
  RotateCw, 
  AlertCircle, 
  Loader2,
  Square,
  BookText,
  FileText,
  Volume2,
  VolumeX,
  Layers,
  WifiOff,
  RefreshCw,
  BookmarkCheck,
  Quote,
  Clock,
  ListTree,
  Search,
  Bookmark,
  Download,
  Lock,
  Eye,
  EyeOff,
  Focus,
  Keyboard
} from 'lucide-react';
import * as pdfjsLib from 'pdfjs-dist';
import { useTheme } from '../../contexts/ThemeContext';
import { useLanguage } from '../../contexts/LanguageContext';
import { Book, BookBookmark } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { getSupabaseClient } from '../../lib/supabase';
import { readingProgressService } from '../../services/readingProgressService';
import { readingStreakService } from '../../services/readingStreakService';
import { bookmarkService } from '../../services/bookmarkService';
import { offlineSyncService } from '../../services/offlineSyncService';
import {
  VAULT_UPDATED_EVENT,
  VaultBookEntry,
  formatBytesLabel,
  localFileVault
} from '../../lib/platform/localFileVault';
import { isNetworkOnline } from '../../lib/platform/runtime';
import { CitationModal } from '../common/CitationModal';
import { MaktabahLogo } from '../common/MaktabahLogo';
import { ReaderNavigationDrawer, ReaderNavTab } from './ReaderNavigationDrawer';
import { ReaderFocusAndEyeRestOverlay } from './ReaderFocusAndEyeRestOverlay';
import { 
  calculateNextPage, 
  calculatePrevPage, 
  calculateZoom, 
  clampPanOffset,
  calculatePinchZoom,
  calculateFocalPanOffset,
  PanOffset,
  PdfOutlineNode,
  InBookSearchMatch,
  extractSearchSnippets,
  calculateReadingProgress,
  getFlipbookSpread,
  getNextFlipbookPage,
  getPrevFlipbookPage,
  playPaperRustleSound,
  getInitialReaderViewMode,
  resolveMobileSwipeAction,
  EYE_REST_INTERVAL_OPTIONS_MINUTES,
  EYE_REST_BREAK_SECONDS,
  EYE_REST_SNOOZE_SECONDS,
  EyeRestIntervalMinutes,
  EyeRestPreference,
  readEyeRestPreference,
  writeEyeRestPreference,
  shouldTriggerEyeRestReminder,
  calculateEyeRestRemainingSeconds,
  formatCountdownSeconds
} from '../../lib/reader-helpers';
import { useMobileBackHandler } from '../../hooks/useMobileBackHandler';
import {
  calculateNextRenewalDelay,
  executeWithRetry,
  isOnlineStatus,
  formatReaderError
} from '../../lib/pdf-resilience';
import {
  DEFAULT_BACKGROUND_PRELOAD_PAGES,
  PDF_STREAM_CHUNK_SIZE_BYTES,
  buildBookCacheKey,
  buildPdfDocumentInitParams,
  shouldSkipInitialPdfNetworkFetch,
  getCachedBookMeta,
  saveCachedBookMeta,
  getMemoryCachedPageImage,
  getCachedPageImage,
  getCachedPageNumbers,
  buildPreloadPagePriorityQueue,
  renderAndCachePdfPage,
  renderPdfPageDirectlyToCanvas,
  evictCachedPage,
  invalidateBookFlipbookCache,
  clearVolatileFlipbookRamCache
} from '../../lib/flipbookPageCache';
import pdfWorker from 'pdfjs-dist/build/pdf.worker.min.mjs?url';

// Konfigurasi worker PDF.js menggunakan berkas lokal dari bundler Vite dengan fallback CDN unpkg
if (typeof window !== 'undefined') {
  try {
    pdfjsLib.GlobalWorkerOptions.workerSrc = pdfWorker || `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/build/pdf.worker.min.mjs`;
  } catch {
    try {
      pdfjsLib.GlobalWorkerOptions.workerSrc = `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/build/pdf.worker.min.mjs`;
    } catch (e) {
      console.warn('Gagal menginisialisasi PDF worker:', e);
    }
  }
}

interface PdfReaderModalProps {
  book: Book;
  onClose: () => void;
  userId?: string;
  initialPage?: number;
}

type ReaderTheme = 'sepia' | 'light' | 'dark';
type ViewMode = 'flipbook' | 'single' | 'standard';

export function PdfReaderModal({ book, onClose, userId, initialPage }: PdfReaderModalProps) {
  const { theme: appTheme } = useTheme();
  const { language } = useLanguage();
  const isEn = language === 'en';
  const initialReaderTheme: ReaderTheme = appTheme === 'brown' ? 'sepia' : appTheme === 'dark' ? 'dark' : 'light';
  
  const containerRef = useRef<HTMLDivElement>(null);
  const bookStageRef = useRef<HTMLDivElement>(null);
  
  // Canvases for Flipbook Spread
  const canvasLeftRef = useRef<HTMLCanvasElement>(null);
  const canvasRightRef = useRef<HTMLCanvasElement>(null);
  const canvasSingleRef = useRef<HTMLCanvasElement>(null);
  
  // PDF State
  const [pdfDoc, setPdfDoc] = useState<any>(null);
  const [totalPages, setTotalPages] = useState<number>(0);
  const [currentPage, setCurrentPage] = useState<number>(1);
  const [loading, setLoading] = useState<boolean>(true);
  const [rendering, setRendering] = useState<boolean>(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [pdfBlobUrl, setPdfBlobUrl] = useState<string | null>(null);
  const pdfBlobUrlRef = useRef<string | null>(null);
  const [refreshingCache, setRefreshingCache] = useState<boolean>(false);
  const [cacheFeedbackMessage, setCacheFeedbackMessage] = useState<string | null>(null);
  const [showRecoveryMenu, setShowRecoveryMenu] = useState<boolean>(false);

  // Resume Reading State
  const [resumePrompt, setResumePrompt] = useState<{ page: number; progressPercent: number } | null>(null);

  // Citation Modal State
  const [showCitationModal, setShowCitationModal] = useState(false);

  // Network State & Brankas Offline Terenkripsi
  const [isOnline, setIsOnline] = useState<boolean>(isOnlineStatus());
  const [vaultEntry, setVaultEntry] = useState<VaultBookEntry | null>(() =>
    userId ? localFileVault.getVaultEntry(userId, book.id) : null
  );
  const [savingToVault, setSavingToVault] = useState<boolean>(false);

  useEffect(() => {
    const syncVaultEntry = () => {
      setVaultEntry(userId ? localFileVault.getVaultEntry(userId, book.id) : null);
    };
    syncVaultEntry();
    window.addEventListener(VAULT_UPDATED_EVENT, syncVaultEntry);
    return () => window.removeEventListener(VAULT_UPDATED_EVENT, syncVaultEntry);
  }, [userId, book.id]);

  const handleSaveBookOfflineInReader = useCallback(async () => {
    if (!userId || !book.pdf_path || savingToVault) return;
    setSavingToVault(true);
    try {
      const res = await localFileVault.downloadAndSaveBookToVault(userId, book, {
        savedMode: 'manual_offline'
      });
      if (res.saved && res.entry) {
        setVaultEntry(res.entry);
        setCacheFeedbackMessage(
          isEn
            ? `Saved encrypted offline (${formatBytesLabel(res.entry.encryptedSizeBytes)}).`
            : `Tersimpan offline terenkripsi (${formatBytesLabel(res.entry.encryptedSizeBytes)}).`
        );
      } else if (res.error) {
        setCacheFeedbackMessage(res.error);
      }
    } finally {
      setSavingToVault(false);
    }
  }, [userId, book, savingToVault, isEn]);

  // View Settings: `scale` menjaga ukuran/bentuk luar buku tetap pas di layar; `textZoom` memfokuskan & memperjelas teks di dalam frame tetap
  const [scale, setScale] = useState<number>(1.0);
  const [textZoom, setTextZoom] = useState<number>(1.0);
  const [panOffset, setPanOffset] = useState<PanOffset>({ x: 0, y: 0 });
  const [isPanning, setIsPanning] = useState<boolean>(false);
  const [theme, setTheme] = useState<ReaderTheme>(initialReaderTheme);
  const [viewMode, setViewMode] = useState<ViewMode>(() =>
    getInitialReaderViewMode(typeof window !== 'undefined' ? window.innerWidth : 1024)
  );
  const viewModeRef = useRef<ViewMode>(viewMode);
  viewModeRef.current = viewMode;
  const [isFullscreen, setIsFullscreen] = useState<boolean>(false);
  const [immersiveUi, setImmersiveUi] = useState<boolean>(false);
  const [focusMode, setFocusMode] = useState<boolean>(false);
  const [showEyeRestMenu, setShowEyeRestMenu] = useState<boolean>(false);
  const [showShortcutsModal, setShowShortcutsModal] = useState<boolean>(false);
  const [eyeRestPref, setEyeRestPref] = useState<EyeRestPreference>(() => readEyeRestPreference(userId));
  const [nextEyeRestAtSeconds, setNextEyeRestAtSeconds] = useState<number>(
    () => readEyeRestPreference(userId).intervalMinutes * 60
  );
  const [showEyeRestReminder, setShowEyeRestReminder] = useState<boolean>(false);
  const [eyeRestBreakRemaining, setEyeRestBreakRemaining] = useState<number>(0);
  const eyeRestBreakActiveRef = useRef<boolean>(false);
  eyeRestBreakActiveRef.current = showEyeRestReminder && eyeRestBreakRemaining > 0;
  const [pageInput, setPageInput] = useState<string>('1');
  const [soundEnabled, setSoundEnabled] = useState<boolean>(true);

  // Panel Navigasi Pembaca (Daftar Isi, Pencarian Kata, Bookmark Multi-Halaman)
  const [navDrawerOpen, setNavDrawerOpen] = useState<boolean>(false);
  const [navTab, setNavTab] = useState<ReaderNavTab>('toc');
  const [outlineItems, setOutlineItems] = useState<PdfOutlineNode[]>([]);
  const [loadingOutline, setLoadingOutline] = useState<boolean>(false);

  const [inBookSearchQuery, setInBookSearchQuery] = useState<string>('');
  const [searchMatches, setSearchMatches] = useState<InBookSearchMatch[]>([]);
  const [isIndexingText, setIsIndexingText] = useState<boolean>(false);
  const [indexedPageCount, setIndexedPageCount] = useState<number>(0);
  const [hasScannedNoText, setHasScannedNoText] = useState<boolean>(false);

  const [bookmarks, setBookmarks] = useState<BookBookmark[]>([]);
  const [loadingBookmarks, setLoadingBookmarks] = useState<boolean>(false);
  const [bookmarksSyncedWithCloud, setBookmarksSyncedWithCloud] = useState<boolean>(false);
  const [bookmarkError, setBookmarkError] = useState<string | null>(null);

  // Active Reading Session Timer (resets on exit, pauses when tab hidden or during active 20s eye break)
  const [readingTimerSeconds, setReadingTimerSeconds] = useState<number>(0);
  const readingTimerSecondsRef = useRef<number>(0);
  readingTimerSecondsRef.current = readingTimerSeconds;

  useEffect(() => {
    const timerInterval = setInterval(() => {
      if (typeof document !== 'undefined' && document.visibilityState === 'hidden') return;
      if (eyeRestBreakActiveRef.current) return;
      setReadingTimerSeconds(prev => prev + 1);
    }, 1000);
    return () => clearInterval(timerInterval);
  }, []);

  // Sinkronisasi preferensi Pengingat Istirahat Mata per pengguna
  useEffect(() => {
    const loaded = readEyeRestPreference(userId);
    setEyeRestPref(loaded);
    setNextEyeRestAtSeconds(readingTimerSecondsRef.current + loaded.intervalMinutes * 60);
  }, [userId]);

  // Pemicu otomatis kartu Pengingat Istirahat Mata (20-20-20) saat durasi baca aktif tercapai
  useEffect(() => {
    if (loading || errorMessage || showEyeRestReminder) return;
    if (shouldTriggerEyeRestReminder(readingTimerSeconds, nextEyeRestAtSeconds, eyeRestPref.enabled)) {
      setShowEyeRestReminder(true);
      setEyeRestBreakRemaining(0);
      setShowEyeRestMenu(false);
    }
  }, [readingTimerSeconds, nextEyeRestAtSeconds, eyeRestPref.enabled, loading, errorMessage, showEyeRestReminder]);

  // Hitung mundur 20 detik saat pengguna memulai sesi istirahat mata
  useEffect(() => {
    if (!showEyeRestReminder || eyeRestBreakRemaining <= 0) return;
    const countdownTimer = setTimeout(() => {
      if (eyeRestBreakRemaining <= 1) {
        setEyeRestBreakRemaining(0);
        setShowEyeRestReminder(false);
        setNextEyeRestAtSeconds(readingTimerSecondsRef.current + eyeRestPref.intervalMinutes * 60);
      } else {
        setEyeRestBreakRemaining(prev => prev - 1);
      }
    }, 1000);
    return () => clearTimeout(countdownTimer);
  }, [showEyeRestReminder, eyeRestBreakRemaining, eyeRestPref.intervalMinutes]);

  const handleToggleFocusMode = useCallback(() => {
    setFocusMode(prev => {
      const next = !prev;
      if (next) {
        setShowRecoveryMenu(false);
        setShowEyeRestMenu(false);
      }
      return next;
    });
  }, []);

  const handleUpdateEyeRestPref = useCallback(
    (next: EyeRestPreference) => {
      const saved = writeEyeRestPreference(next, userId);
      setEyeRestPref(saved);
      if (saved.enabled) {
        setNextEyeRestAtSeconds(readingTimerSecondsRef.current + saved.intervalMinutes * 60);
      }
    },
    [userId]
  );

  const handleStartEyeRestBreak = useCallback(() => {
    setShowEyeRestMenu(false);
    setShowEyeRestReminder(true);
    setEyeRestBreakRemaining(EYE_REST_BREAK_SECONDS);
  }, []);

  const handleSnoozeEyeRest = useCallback(() => {
    setEyeRestBreakRemaining(0);
    setShowEyeRestReminder(false);
    setNextEyeRestAtSeconds(readingTimerSecondsRef.current + EYE_REST_SNOOZE_SECONDS);
  }, []);

  const handleDismissEyeRest = useCallback(() => {
    setEyeRestBreakRemaining(0);
    setShowEyeRestReminder(false);
    setNextEyeRestAtSeconds(readingTimerSecondsRef.current + eyeRestPref.intervalMinutes * 60);
  }, [eyeRestPref.intervalMinutes]);

  const handleDisableEyeRest = useCallback(() => {
    handleUpdateEyeRestPref({ enabled: false, intervalMinutes: eyeRestPref.intervalMinutes });
    setEyeRestBreakRemaining(0);
    setShowEyeRestReminder(false);
  }, [eyeRestPref.intervalMinutes, handleUpdateEyeRestPref]);

  const eyeRestRemainingSeconds = calculateEyeRestRemainingSeconds(
    readingTimerSeconds,
    nextEyeRestAtSeconds
  );

  const formatTimerDisplay = (totalSecs: number) => {
    const hrs = Math.floor(totalSecs / 3600);
    const mins = Math.floor((totalSecs % 3600) / 60);
    const secs = totalSecs % 60;
    if (hrs > 0) {
      return `${hrs}:${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
    }
    return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  };

  // Flip Animation State
  const [isFlipping, setIsFlipping] = useState<boolean>(false);
  const [flipDirection, setFlipDirection] = useState<'next' | 'prev' | null>(null);

  // References for cancellation and memory cleanup
  const renderTaskLeftRef = useRef<any>(null);
  const renderTaskRightRef = useRef<any>(null);
  const renderTaskSingleRef = useRef<any>(null);
  const renderSessionRef = useRef<number>(0);
  const pdfDocRef = useRef<any>(null);
  const touchStartXRef = useRef<number | null>(null);
  const touchStartYRef = useRef<number | null>(null);
  const touchStartInteractiveRef = useRef<boolean>(false);
  const immersiveTapTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);
  const flipTimerRef = useRef<ReturnType<typeof setTimeout> | null>(null);

  // Penangan tombol Back Android (prioritas: Pengingat Mata > Pintasan > Drawer > Sitasi > Mode Fokus > Tutup Reader)
  useMobileBackHandler(true, onClose, 30);
  useMobileBackHandler(focusMode, () => setFocusMode(false), 35);
  useMobileBackHandler(showCitationModal, () => setShowCitationModal(false), 40);
  useMobileBackHandler(navDrawerOpen, () => setNavDrawerOpen(false), 45);
  useMobileBackHandler(showShortcutsModal, () => setShowShortcutsModal(false), 48);
  useMobileBackHandler(showEyeRestReminder, handleDismissEyeRest, 50);

  useEffect(() => {
    return () => {
      if (immersiveTapTimerRef.current) {
        clearTimeout(immersiveTapTimerRef.current);
        immersiveTapTimerRef.current = null;
      }
      if (flipTimerRef.current) {
        clearTimeout(flipTimerRef.current);
        flipTimerRef.current = null;
      }
    };
  }, []);
  const zoomViewportRef = useRef<HTMLDivElement>(null);
  const panDragRef = useRef<{
    active: boolean;
    startX: number;
    startY: number;
    originX: number;
    originY: number;
    moved: boolean;
  }>({ active: false, startX: 0, startY: 0, originX: 0, originY: 0, moved: false });

  const pinchStateRef = useRef<{
    active: boolean;
    startDistance: number;
    startZoom: number;
    startPan: PanOffset;
    focalOffsetX: number;
    focalOffsetY: number;
  } | null>(null);
  const pinchCooldownUntilRef = useRef<number>(0);
  const lastTapRef = useRef<{ time: number; x: number; y: number } | null>(null);
  const pageTextCacheRef = useRef<Map<number, string>>(new Map());
  const textIndexAbortRef = useRef<{ aborted: boolean }>({ aborted: false });
  const textIndexingInFlightRef = useRef<boolean>(false);
  const pdfDocLoadPromiseRef = useRef<Promise<any> | null>(null);

  const activeSignedUrlRef = useRef<string | null>(null);
  const tokenIssuedAtRef = useRef<number>(0);
  const renewalTimerRef = useRef<any>(null);
  const hasUserInteractedRef = useRef<boolean>(false);

  // Kunci unik cache L1 RAM & L2 IndexedDB untuk buku ini
  const bookCacheKey = buildBookCacheKey(book.id, book.pdf_path);
  const basePageDimensionsRef = useRef<{ width: number; height: number }>({ width: 595, height: 842 });
  const bgPreloadAbortRef = useRef<{ aborted: boolean }>({ aborted: false });

  // Sinkronkan ref pdfDoc agar aman dipanggil saat unmount
  useEffect(() => {
    pdfDocRef.current = pdfDoc;
  }, [pdfDoc]);

  const revokeLocalPdfBlobUrl = useCallback(() => {
    if (pdfBlobUrlRef.current && typeof URL !== 'undefined' && URL.revokeObjectURL) {
      try {
        URL.revokeObjectURL(pdfBlobUrlRef.current);
      } catch {}
    }
    pdfBlobUrlRef.current = null;
    setPdfBlobUrl(null);
  }, []);

  /**
   * Menggambar HTMLImageElement hasil cache (.webp) langsung ke <canvas> Flipbook secara instan (< 0.5ms)
   * tanpa memicu PDF.js parsing/rendering ulang dan tanpa mengosongkan buffer kanvas jika dimensi sama.
   */
  const drawCachedImageToCanvas = useCallback((
    img: HTMLImageElement,
    canvas: HTMLCanvasElement
  ) => {
    const baseWidth = basePageDimensionsRef.current.width || 595;
    const baseHeight = basePageDimensionsRef.current.height || 842;

    const cssWidth = Math.max(1, Math.floor(baseWidth * scale));
    const cssHeight = Math.max(1, Math.floor(baseHeight * scale));

    const targetW = img.naturalWidth || cssWidth;
    const targetH = img.naturalHeight || cssHeight;

    if (canvas.width !== targetW || canvas.height !== targetH) {
      canvas.width = targetW;
      canvas.height = targetH;
    }
    canvas.style.width = `${cssWidth}px`;
    canvas.style.height = `${cssHeight}px`;

    const ctx = canvas.getContext('2d', { alpha: false });
    if (!ctx) return;

    ctx.imageSmoothingEnabled = true;
    ctx.imageSmoothingQuality = 'high';
    ctx.drawImage(img, 0, 0, canvas.width, canvas.height);
  }, [scale]);

  /**
   * Windowed Background Pre-Renderer (Hemat Storage Egress):
   * Memuat maksimal 4 halaman tetangga terdekat di sekitar posisi baca saat ini ke IndexedDB & L1 RAM
   * agar navigasi halaman tetap instan tanpa menyedot chunk HTTP Range untuk puluhan halaman yang belum dibaca.
   */
  const startSilentFullBookPreload = useCallback(async (
    doc: any,
    numPages: number,
    startPage: number
  ) => {
    bgPreloadAbortRef.current.aborted = true;
    const token = { aborted: false };
    bgPreloadAbortRef.current = token;

    const existingSet = await getCachedPageNumbers(bookCacheKey);
    if (token.aborted) return;

    const priorityQueue = buildPreloadPagePriorityQueue(
      numPages,
      startPage,
      existingSet,
      DEFAULT_BACKGROUND_PRELOAD_PAGES
    );
    const targetWidth = typeof window !== 'undefined' && window.innerWidth < 768 ? 960 : 1240;

    for (const pageNum of priorityQueue) {
      if (token.aborted) break;

      await renderAndCachePdfPage(doc, bookCacheKey, pageNum, targetWidth);
      if (token.aborted) break;

      // Beri jeda napas 25ms ke event loop agar on-demand render halaman aktif selalu dapat prioritas
      await new Promise((r) => setTimeout(r, 25));
    }
  }, [bookCacheKey]);

  // Helper terpusat untuk mengambil & mem-parsing PDFDocumentProxy secara hemat Egress (HTTP Range 256 KB)
  const fetchAndParsePdfDocument = useCallback(async (options?: { requireBlobUrl?: boolean }): Promise<any> => {
    const requireBlobUrl = Boolean(options?.requireBlobUrl);

    if (!requireBlobUrl && pdfDocRef.current) return pdfDocRef.current;
    if (requireBlobUrl && pdfBlobUrlRef.current && pdfDocRef.current) return pdfDocRef.current;

    if (pdfDocLoadPromiseRef.current) {
      const existingDoc = await pdfDocLoadPromiseRef.current;
      if (!requireBlobUrl || pdfBlobUrlRef.current) {
        return existingDoc;
      }
    }

    const task = (async () => {
      if (!book.pdf_path) {
        throw new Error('Naskah PDF untuk buku ini belum diunggah ke repositori privat.');
      }

      let arrayBuffer: ArrayBuffer | null = null;
      const rawPath = book.pdf_path.trim();

      // PRIORITAS 0 (MODEL B HYBRID — 0 KB EGRESS & 100% OFFLINE):
      // Cek Brankas PDF Terenkripsi Lokal terlebih dahulu sebelum menyentuh jaringan Supabase.
      if (userId && userId !== 'guest' && userId !== 'default_user' && userId !== 'demo_user') {
        const decryptedVaultBytes = await localFileVault.readDecryptedBookPdf(
          userId,
          book.id,
          book.pdf_path
        );
        if (decryptedVaultBytes && decryptedVaultBytes.byteLength > 0) {
          arrayBuffer = decryptedVaultBytes.buffer.slice(
            decryptedVaultBytes.byteOffset,
            decryptedVaultBytes.byteOffset + decryptedVaultBytes.byteLength
          ) as ArrayBuffer;
        }
      }

      if (!arrayBuffer && !isNetworkOnline()) {
        throw new Error(
          'Perangkat sedang offline dan naskah ini belum tersimpan di Brankas Lokal. Hubungkan internet sekali untuk mengunduhnya.'
        );
      }

      // AUTO-SAVE ON FIRST OPEN (Model B): Jika belum di Brankas & sedang online,
      // unduh 1x lalu enkripsi ke Brankas Lokal agar pembukaan berikutnya 0 KB Egress & siap offline.
      if (
        !arrayBuffer &&
        userId &&
        userId !== 'guest' &&
        userId !== 'default_user' &&
        userId !== 'demo_user' &&
        isNetworkOnline()
      ) {
        const autoVaultRes = await localFileVault.downloadAndSaveBookToVault(userId, book, {
          savedMode: 'auto'
        });
        if (autoVaultRes.bytes && autoVaultRes.bytes.byteLength > 0) {
          arrayBuffer = autoVaultRes.bytes.buffer.slice(
            autoVaultRes.bytes.byteOffset,
            autoVaultRes.bytes.byteOffset + autoVaultRes.bytes.byteLength
          ) as ArrayBuffer;
          if (autoVaultRes.entry) {
            setVaultEntry(autoVaultRes.entry);
          }
        }
      }

      const isExternalUrl =
        rawPath.startsWith('http://') ||
        rawPath.startsWith('https://') ||
        rawPath.startsWith('blob:') ||
        rawPath.startsWith('data:');

      if (!arrayBuffer && isExternalUrl) {
        if (!requireBlobUrl && !pdfDocRef.current && (rawPath.startsWith('http://') || rawPath.startsWith('https://'))) {
          try {
            const rangeTask = pdfjsLib.getDocument(
              buildPdfDocumentInitParams({ url: rawPath, rangeChunkSize: PDF_STREAM_CHUNK_SIZE_BYTES })
            );
            const streamedDoc = await rangeTask.promise;
            pdfDocRef.current = streamedDoc;
            setPdfDoc(streamedDoc);
            return streamedDoc;
          } catch {
            // Fallback ke unduhan penuh bila server eksternal tidak mendukung CORS/Range
          }
        }

        const response = await fetch(rawPath);
        if (!response.ok) {
          throw new Error(`Gagal mengunduh berkas naskah dari sumber eksternal (HTTP ${response.status}).`);
        }
        arrayBuffer = await response.arrayBuffer();
      } else if (!arrayBuffer) {
        const cleanStoragePath = rawPath.replace(/^\/?(ebooks-private\/)?/, '');
        let signedUrl: string | null = activeSignedUrlRef.current;

        if (!signedUrl) {
          try {
            signedUrl = await executeWithRetry(
              async () => {
                const url = await catalogService.getSignedMediaUrl('ebooks-private', cleanStoragePath, 3600);
                if (!url) {
                  throw new Error('Akses ditolak atau sesi kedaluwarsa.');
                }
                return url;
              },
              { maxRetries: 2, initialDelayMs: 300 }
            );

            if (signedUrl) {
              activeSignedUrlRef.current = signedUrl;
              tokenIssuedAtRef.current = Date.now();
            }
          } catch (signedErr) {
            console.warn('Percobaan tiket baca bertanda tangan dialihkan ke fallback:', signedErr);
          }
        }

        // Prioritas 1: HTTP Range streaming (256 KB per chunk) agar file PDF besar tidak diunduh utuh sekaligus
        if (!requireBlobUrl && signedUrl && !pdfDocRef.current) {
          try {
            const rangeTask = pdfjsLib.getDocument(
              buildPdfDocumentInitParams({ url: signedUrl, rangeChunkSize: PDF_STREAM_CHUNK_SIZE_BYTES })
            );
            const streamedDoc = await rangeTask.promise;
            pdfDocRef.current = streamedDoc;
            setPdfDoc(streamedDoc);
            return streamedDoc;
          } catch (rangeErr) {
            console.warn('HTTP Range streaming gagal, beralih ke unduhan penuh fallback:', rangeErr);
          }
        }

        // Prioritas 2: Unduhan penuh fallback (hanya untuk Mode Standar iframe atau saat HTTP Range gagal)
        if (signedUrl) {
          try {
            const response = await fetch(signedUrl);
            if (response.ok) {
              arrayBuffer = await response.arrayBuffer();
            }
          } catch {
            // Lanjut ke fallback supabase.storage.download
          }
        }

        if (!arrayBuffer) {
          const supabase = getSupabaseClient();
          if (supabase) {
            const { data: blobData, error: downloadError } = await supabase.storage
              .from('ebooks-private')
              .download(cleanStoragePath);

            if (downloadError || !blobData) {
              throw new Error(downloadError?.message || 'Akses ditolak atau naskah tidak ditemukan di repositori privat.');
            }
            arrayBuffer = await blobData.arrayBuffer();
          } else {
            throw new Error('Klien Supabase tidak tersedia untuk membuka repositori naskah.');
          }
        }
      }

      if (!arrayBuffer || arrayBuffer.byteLength === 0) {
        throw new Error('Naskah PDF kosong atau gagal dibaca dari server.');
      }

      // Buat Blob URL lokal terautentikasi untuk mendukung Mode PDF Standar (dibersihkan saat keluar/logout)
      if (typeof URL !== 'undefined' && URL.createObjectURL) {
        try {
          const pdfBlob = new Blob([arrayBuffer.slice(0)], { type: 'application/pdf' });
          const nextBlobUrl = URL.createObjectURL(pdfBlob);
          if (pdfBlobUrlRef.current && pdfBlobUrlRef.current !== nextBlobUrl) {
            URL.revokeObjectURL(pdfBlobUrlRef.current);
          }
          pdfBlobUrlRef.current = nextBlobUrl;
          setPdfBlobUrl(nextBlobUrl);
        } catch {
          // Abaikan bila lingkungan tidak mendukung Blob URL
        }
      }

      if (pdfDocRef.current) {
        return pdfDocRef.current;
      }

      const loadingTask = pdfjsLib.getDocument(
        buildPdfDocumentInitParams(new Uint8Array(arrayBuffer))
      );

      const doc = await loadingTask.promise;
      pdfDocRef.current = doc;
      setPdfDoc(doc);
      return doc;
    })();

    pdfDocLoadPromiseRef.current = task;
    try {
      return await task;
    } finally {
      pdfDocLoadPromiseRef.current = null;
    }
  }, [book, userId]);

  // 1. Muat Buku: Cek IndexedDB Lokal terlebih dahulu (0ms Instant Open jika sudah ter-cache),
  //    atau tampilkan Halaman 1 seketika sambil meng-cache halaman sekitar di latar belakang.
  const loadPdfDocument = useCallback(async () => {
    if (!book.pdf_path) {
      setErrorMessage('Naskah PDF untuk buku ini belum diunggah ke repositori privat.');
      setLoading(false);
      return;
    }

    setErrorMessage(null);

    try {
      const savedProgress = readingProgressService.getProgress(book.id, userId);
      const targetInitialPage = (initialPage && initialPage >= 1) ? initialPage : 1;

      // LANGKAH A: Cek apakah metadata & halaman awal sudah ada di IndexedDB lokal perangkat
      const cachedMeta = await getCachedBookMeta(bookCacheKey);
      const cachedSet = await getCachedPageNumbers(bookCacheKey);

      const canServeFromLocalCacheOnly = shouldSkipInitialPdfNetworkFetch({
        cachedMeta,
        cachedPages: cachedSet,
        targetInitialPage,
        viewMode: viewModeRef.current
      });

      if (cachedMeta && cachedSet.has(targetInitialPage)) {
        basePageDimensionsRef.current = {
          width: cachedMeta.pageWidth || 595,
          height: cachedMeta.pageHeight || 842
        };

        // Pre-decode halaman awal ke L1 RAM sebelum menutup spinner agar 0ms tanpa kedip
        await getCachedPageImage(bookCacheKey, targetInitialPage);
        if (targetInitialPage + 1 <= cachedMeta.totalPages) {
          getCachedPageImage(bookCacheKey, targetInitialPage + 1);
        }

        const priorHighWaterPage = Math.max(
          savedProgress?.highestPage || 0,
          savedProgress?.page || 0,
          readingStreakService.getBookHighestPage(book.id, userId)
        );
        setTotalPages(cachedMeta.totalPages);
        if (initialPage && initialPage >= 1 && initialPage <= cachedMeta.totalPages) {
          hasUserInteractedRef.current = true;
          lastRecordedPageRef.current = Math.max(initialPage, priorHighWaterPage);
          setCurrentPage(initialPage);
          setPageInput(String(initialPage));
        } else if (savedProgress && savedProgress.page > 1 && savedProgress.page <= cachedMeta.totalPages) {
          hasUserInteractedRef.current = false;
          lastRecordedPageRef.current = Math.max(savedProgress.page, priorHighWaterPage);
          setResumePrompt({ page: savedProgress.page, progressPercent: savedProgress.progressPercent });
          setCurrentPage(1);
          setPageInput('1');
          getCachedPageImage(bookCacheKey, savedProgress.page);
        } else {
          hasUserInteractedRef.current = false;
          lastRecordedPageRef.current = Math.max(1, priorHighWaterPage);
          setCurrentPage(1);
          setPageInput('1');
        }

        setLoading(false);
        autoFitBookScale();

        // ZERO-EGRESS BYPASS: Halaman awal sudah lengkap di IndexedDB lokal.
        // Hentikan penarikan Signed URL / HTTP Range dari Supabase sampai pengguna benar-benar membuka
        // halaman yang belum ter-cache, Daftar Isi, Pencarian Teks, atau Mode PDF Standar.
        if (canServeFromLocalCacheOnly) {
          return;
        }
      } else {
        setLoading(true);
      }

      // LANGKAH B: Tarik PDF via HTTP Range 256 KB & simpan halaman awal + tetangga terdekat ke IndexedDB
      const doc = await fetchAndParsePdfDocument();
      setTotalPages(doc.numPages);

      // Ukur dimensi asli halaman 1 sekali saja dan simpan ke IndexedDB Meta
      try {
        const firstPage = await doc.getPage(1);
        const vp = firstPage.getViewport({ scale: 1.0 });
        if (vp.width > 0 && vp.height > 0) {
          basePageDimensionsRef.current = { width: vp.width, height: vp.height };
        }
      } catch {
        // Gunakan ukuran A4 default
      }

      await saveCachedBookMeta({
        bookKey: bookCacheKey,
        bookId: book.id,
        pdfPath: book.pdf_path,
        totalPages: doc.numPages,
        pageWidth: basePageDimensionsRef.current.width,
        pageHeight: basePageDimensionsRef.current.height,
        updatedAt: Date.now()
      });

      const activeStartPage = (initialPage && initialPage >= 1 && initialPage <= doc.numPages) ? initialPage : 1;
      const targetWidth = typeof window !== 'undefined' && window.innerWidth < 768 ? 960 : 1240;

      // Render halaman awal ke L1/L2 cache sekarang juga jika tadi belum tampil dari cache
      if (!cachedMeta || !cachedSet.has(targetInitialPage)) {
        await renderAndCachePdfPage(doc, bookCacheKey, activeStartPage, targetWidth);
        if (activeStartPage > 1 && activeStartPage + 1 <= doc.numPages) {
          await renderAndCachePdfPage(doc, bookCacheKey, activeStartPage + 1, targetWidth);
        }

        autoFitBookScale();

        const priorHighWaterPage = Math.max(
          savedProgress?.highestPage || 0,
          savedProgress?.page || 0,
          readingStreakService.getBookHighestPage(book.id, userId)
        );
        if (initialPage && initialPage >= 1 && initialPage <= doc.numPages) {
          hasUserInteractedRef.current = true;
          lastRecordedPageRef.current = Math.max(initialPage, priorHighWaterPage);
          setCurrentPage(initialPage);
          setPageInput(initialPage.toString());
        } else if (savedProgress && savedProgress.page > 1 && savedProgress.page <= doc.numPages) {
          hasUserInteractedRef.current = false;
          lastRecordedPageRef.current = Math.max(savedProgress.page, priorHighWaterPage);
          setResumePrompt({ page: savedProgress.page, progressPercent: savedProgress.progressPercent });
          setCurrentPage(1);
          setPageInput('1');
        } else {
          hasUserInteractedRef.current = false;
          lastRecordedPageRef.current = Math.max(1, priorHighWaterPage);
          setCurrentPage(1);
          setPageInput('1');
        }

        setLoading(false);
      }

      // Mulai Windowed Background Caching ke IndexedDB untuk halaman di sekitar posisi aktif
      startSilentFullBookPreload(doc, doc.numPages, currentPageRef.current || activeStartPage);
    } catch (err) {
      console.error('Error memuat PDF:', err);
      setErrorMessage(formatReaderError(err));
      setLoading(false);
    }
  }, [book.pdf_path, book.id, bookCacheKey, userId, initialPage, startSilentFullBookPreload, fetchAndParsePdfDocument]);

  const currentPageRef = useRef<number>(currentPage);
  const totalPagesRef = useRef<number>(totalPages);
  const unflushedPagesRef = useRef<number>(0);
  const lastRecordedPageRef = useRef<number>(1);

  useEffect(() => {
    currentPageRef.current = currentPage;
    totalPagesRef.current = totalPages;
  }, [currentPage, totalPages]);

  // Simpan progres membaca secara persisten ke LocalStorage dan Supabase (debounced 350ms)
  useEffect(() => {
    // Jangan overwrite memori tersimpan jika pengguna belum berinteraksi atau jika banner resume sedang aktif
    if (!hasUserInteractedRef.current || resumePrompt) return;

    if (!loading && totalPages > 0 && currentPage >= 1) {
      const timer = setTimeout(() => {
        readingProgressService.saveProgress(
          book.id,
          currentPage,
          totalPages,
          userId,
          book.title,
          book.ddc_number || undefined,
          book.cover_path || null,
          book.author || null
        );
        if (currentPage > lastRecordedPageRef.current) {
          const delta = currentPage - lastRecordedPageRef.current;
          unflushedPagesRef.current += delta;
          lastRecordedPageRef.current = currentPage;
          readingStreakService.recordReadingSession({
            userId,
            bookId: book.id,
            bookTitle: book.title,
            ddcCode: book.ddc_number || undefined,
            coverPath: book.cover_path || null,
            author: book.author || null,
            pagesRead: delta,
            durationSeconds: 0,
            skipSupabaseSync: true
          });
        }
      }, 350);
      return () => clearTimeout(timer);
    }
  }, [book.id, book.title, book.ddc_number, book.cover_path, book.author, currentPage, totalPages, loading, userId, resumePrompt]);

  // Record active reading session duration:
  // - Every 1s: in-memory / local storage update (skipSupabaseSync: true) for smooth real-time dashboard progress
  // - Every 30s & on unmount: batch flush to Supabase reading_sessions, my_library, & Cloud Snapshot
  const unflushedSecondsRef = useRef<number>(0);

  useEffect(() => {
    if (loading || errorMessage || totalPages <= 0) return;

    const flushToCloud = (secondsToFlush: number) => {
      if (!userId || userId === 'default_user' || userId === 'demo_user' || userId === 'guest') return;
      const supabase = getSupabaseClient();
      const nowIso = new Date().toISOString();

      const curPage = Math.max(1, currentPageRef.current || 1);
      const totPages = Math.max(1, totalPagesRef.current || 1);
      const isDone = totPages > 0 && curPage >= totPages;
      const durMins = Number((secondsToFlush / 60).toFixed(2));
      const pagesDelta = Math.max(unflushedPagesRef.current, 0);
      unflushedPagesRef.current = 0;

      if (!supabase || !isNetworkOnline()) {
        offlineSyncService.enqueueOfflineMutation(userId, {
          type: 'reading_session',
          bookId: book.id,
          pagesRead: pagesDelta,
          durationMinutes: durMins,
          durationSeconds: secondsToFlush,
          isCompleted: isDone,
          createdAt: nowIso
        });
        offlineSyncService.enqueueOfflineMutation(userId, {
          type: 'reading_progress',
          bookId: book.id,
          lastReadPage: curPage,
          lastReadAt: nowIso
        });
        return;
      }

      supabase.from('reading_sessions').insert({
        user_id: userId,
        book_id: book.id,
        pages_read: pagesDelta,
        duration_minutes: durMins,
        duration_seconds: secondsToFlush,
        is_completed: isDone,
        created_at: nowIso
      }).then(({ error: sessErr }) => {
        if (sessErr) {
          offlineSyncService.enqueueOfflineMutation(userId, {
            type: 'reading_session',
            bookId: book.id,
            pagesRead: pagesDelta,
            durationMinutes: durMins,
            durationSeconds: secondsToFlush,
            isCompleted: isDone,
            createdAt: nowIso
          });
        }
      });

      supabase.from('my_library').upsert({
        user_id: userId,
        book_id: book.id,
        last_read_page: curPage,
        last_read_at: nowIso
      }, { onConflict: 'user_id,book_id' }).then(({ error: libErr }) => {
        if (libErr) {
          offlineSyncService.enqueueOfflineMutation(userId, {
            type: 'reading_progress',
            bookId: book.id,
            lastReadPage: curPage,
            lastReadAt: nowIso
          });
        }
      });

      readingStreakService.syncCloudLiteracySnapshot(userId).catch(() => {});
    };

    const interval = setInterval(() => {
      unflushedSecondsRef.current += 1;
      readingStreakService.recordReadingSession({
        userId,
        bookId: book.id,
        bookTitle: book.title,
        ddcCode: book.ddc_number || undefined,
        coverPath: book.cover_path || null,
        author: book.author || null,
        pagesRead: 0,
        durationSeconds: 1,
        skipSupabaseSync: true
      });

      // Flush batch ke Supabase setiap 30 detik
      if (unflushedSecondsRef.current >= 30) {
        const toFlush = unflushedSecondsRef.current;
        unflushedSecondsRef.current = 0;
        flushToCloud(toFlush);
      }
    }, 1000);

    return () => {
      clearInterval(interval);
      // Flush sisa durasi saat pembaca ditutup/unmount
      if (unflushedSecondsRef.current > 0) {
        const remaining = unflushedSecondsRef.current;
        unflushedSecondsRef.current = 0;
        flushToCloud(remaining);
      } else if (userId && userId !== 'default_user' && userId !== 'demo_user' && userId !== 'guest') {
        readingStreakService.syncCloudLiteracySnapshot(userId).catch(() => {});
      }
    };
  }, [loading, errorMessage, totalPages, book.id, book.title, book.ddc_number, userId]);

  // 2. Background Auto-Renewal untuk Tiket Baca Signed URL (mencegah expired jika dibaca lama)
  useEffect(() => {
    const rawPath = book.pdf_path?.trim();
    if (!rawPath) return;
    if (
      rawPath.startsWith('http://') ||
      rawPath.startsWith('https://') ||
      rawPath.startsWith('blob:') ||
      rawPath.startsWith('data:')
    ) {
      return;
    }

    const cleanStoragePath = rawPath.replace(/^\/?(ebooks-private\/)?/, '');
    if (!cleanStoragePath) return;

    let cancelled = false;
    const scheduleRenewal = () => {
      const delay = calculateNextRenewalDelay(tokenIssuedAtRef.current || Date.now(), 3600, 300);
      renewalTimerRef.current = setTimeout(async () => {
        if (cancelled) return;
        // Hanya perbarui Signed URL jika sesi pembaca ini memang sedang membuka stream PDF jaringan
        if (activeSignedUrlRef.current) {
          try {
            const freshUrl = await catalogService.getSignedMediaUrl('ebooks-private', cleanStoragePath, 3600);
            if (!cancelled && freshUrl) {
              activeSignedUrlRef.current = freshUrl;
              tokenIssuedAtRef.current = Date.now();
            }
          } catch (e) {
            console.warn('Gagal memperbarui tiket baca latar belakang:', e);
          }
        }
        if (!cancelled) {
          scheduleRenewal();
        }
      }, delay);
    };

    scheduleRenewal();

    return () => {
      cancelled = true;
      if (renewalTimerRef.current) {
        clearTimeout(renewalTimerRef.current);
        renewalTimerRef.current = null;
      }
      activeSignedUrlRef.current = null;
    };
  }, [book.pdf_path]);

  // 3. Listener Status Jaringan (Online/Offline)
  useEffect(() => {
    const handleOnline = () => {
      setIsOnline(true);
      if (errorMessage && !pdfDoc && totalPages <= 0) {
        loadPdfDocument();
      }
    };

    const handleOffline = () => {
      setIsOnline(false);
    };

    window.addEventListener('online', handleOnline);
    window.addEventListener('offline', handleOffline);

    return () => {
      window.removeEventListener('online', handleOnline);
      window.removeEventListener('offline', handleOffline);
    };
  }, [errorMessage, pdfDoc, totalPages, loadPdfDocument]);

  // 4. Keamanan Sesi & Session Expiry Gate (Bersihkan cache privat & tutup otomatis jika logout)
  useEffect(() => {
    const supabase = getSupabaseClient();
    if (!supabase) return;

    const { data: { subscription } } = supabase.auth.onAuthStateChange((event) => {
      if (event === 'SIGNED_OUT') {
        clearVolatileFlipbookRamCache();
        revokeLocalPdfBlobUrl();
        onClose();
      }
    });

    return () => {
      subscription?.unsubscribe();
    };
  }, [onClose, userId]);

  // Muat Bookmark Multi-Halaman untuk buku ini
  useEffect(() => {
    let active = true;
    setLoadingBookmarks(true);
    bookmarkService
      .listBookmarks(book.id, userId)
      .then((res) => {
        if (!active) return;
        setBookmarks(res.bookmarks);
        setBookmarksSyncedWithCloud(res.syncedWithCloud);
        setBookmarkError(res.error ? 'Tersimpan lokal sementara (migrasi bookmark belum dijalankan di server).' : null);
      })
      .finally(() => {
        if (active) setLoadingBookmarks(false);
      });
    return () => {
      active = false;
    };
  }, [book.id, userId]);

  // Ekstrak Daftar Isi (PDF Outline) dari dokumen PDF secara asinkron
  const extractPdfOutline = useCallback(async (doc: any) => {
    if (!doc || typeof doc.getOutline !== 'function') return;
    setLoadingOutline(true);
    try {
      const rawOutline = await doc.getOutline();
      if (!Array.isArray(rawOutline) || rawOutline.length === 0) {
        setOutlineItems([]);
        return;
      }

      const flattened: PdfOutlineNode[] = [];
      let counter = 0;

      const resolveDestPage = async (dest: any): Promise<number | null> => {
        if (!dest) return null;
        try {
          const destArray = typeof dest === 'string' ? await doc.getDestination(dest) : dest;
          if (!Array.isArray(destArray) || !destArray[0]) return null;
          const ref = destArray[0];
          const pageIndex = typeof ref === 'number' ? ref : await doc.getPageIndex(ref);
          return Number.isFinite(pageIndex) && pageIndex >= 0 ? pageIndex + 1 : null;
        } catch {
          return null;
        }
      };

      const walk = async (nodes: any[], level: number) => {
        for (const node of nodes) {
          const id = `toc-${counter++}`;
          const title = typeof node.title === 'string' && node.title.trim() ? node.title.trim() : 'Bagian Tanpa Judul';
          const pageNumber = await resolveDestPage(node.dest);
          flattened.push({ id, title, pageNumber, level });
          if (Array.isArray(node.items) && node.items.length > 0 && level < 4) {
            await walk(node.items, level + 1);
          }
        }
      };

      await walk(rawOutline, 0);
      setOutlineItems(flattened);
    } catch {
      setOutlineItems([]);
    } finally {
      setLoadingOutline(false);
    }
  }, []);

  useEffect(() => {
    if (pdfDoc) {
      extractPdfOutline(pdfDoc);
    }
  }, [pdfDoc, extractPdfOutline]);

  // Pastikan pdfDoc siap ketika pengguna membuka Daftar Isi / Cari Kata pada buku yang dibuka dari cache IndexedDB
  useEffect(() => {
    if (!navDrawerOpen || (navTab !== 'toc' && navTab !== 'search')) return;
    if (pdfDocRef.current || !book.pdf_path) return;

    let cancelled = false;
    setLoadingOutline(true);
    fetchAndParsePdfDocument()
      .then((doc) => {
        if (!cancelled && doc) {
          extractPdfOutline(doc);
        }
      })
      .catch(() => {
        if (!cancelled) setLoadingOutline(false);
      });

    return () => {
      cancelled = true;
    };
  }, [navDrawerOpen, navTab, book.pdf_path, fetchAndParsePdfDocument, extractPdfOutline]);

  // Ekstraksi & Pencocokan Teks Naskah Bertahap (Non-Blocking) saat Tab Cari Kata Aktif
  const recomputeSearchMatches = useCallback((query: string) => {
    const trimmed = query.trim();
    if (trimmed.length < 2) {
      setSearchMatches([]);
      return;
    }
    const matches: InBookSearchMatch[] = [];
    const maxTotalResults = 150;
    const total = totalPagesRef.current || pageTextCacheRef.current.size;

    for (let p = 1; p <= total; p++) {
      const pageText = pageTextCacheRef.current.get(p);
      if (!pageText) continue;
      const pageHits = extractSearchSnippets(pageText, trimmed, p, 4, 36);
      for (const hit of pageHits) {
        matches.push(hit);
        if (matches.length >= maxTotalResults) break;
      }
      if (matches.length >= maxTotalResults) break;
    }
    setSearchMatches(matches);
  }, []);

  useEffect(() => {
    recomputeSearchMatches(inBookSearchQuery);
  }, [inBookSearchQuery, recomputeSearchMatches]);

  useEffect(() => {
    const shouldIndex = navDrawerOpen && navTab === 'search';
    if (!shouldIndex || loading || errorMessage || totalPages <= 0) return;

    const alreadyIndexedAll = pageTextCacheRef.current.size >= totalPages;
    if (alreadyIndexedAll || textIndexingInFlightRef.current) {
      if (alreadyIndexedAll) {
        recomputeSearchMatches(inBookSearchQuery);
      }
      return;
    }

    textIndexAbortRef.current.aborted = false;
    const abortToken = textIndexAbortRef.current;
    textIndexingInFlightRef.current = true;
    setIsIndexingText(true);

    const runIncrementalIndexing = async () => {
      try {
        const doc = pdfDocRef.current || (await fetchAndParsePdfDocument());
        if (!doc || abortToken.aborted) return;

        let totalChars = 0;
        for (const cached of pageTextCacheRef.current.values()) {
          totalChars += cached.length;
        }

        for (let p = 1; p <= doc.numPages; p++) {
          if (abortToken.aborted) break;
          if (!pageTextCacheRef.current.has(p)) {
            try {
              const page = await doc.getPage(p);
              if (abortToken.aborted) break;
              const content = await page.getTextContent();
              const joined = Array.isArray(content?.items)
                ? content.items
                    .map((it: any) => (typeof it?.str === 'string' ? it.str : ''))
                    .join(' ')
                    .replace(/\s+/g, ' ')
                    .trim()
                : '';
              pageTextCacheRef.current.set(p, joined);
              totalChars += joined.length;
            } catch {
              pageTextCacheRef.current.set(p, '');
            }
          }

          if (p % 5 === 0 || p === doc.numPages) {
            setIndexedPageCount(pageTextCacheRef.current.size);
            recomputeSearchMatches(inBookSearchQuery);
            await new Promise((r) => setTimeout(r, 10));
          }
        }

        if (!abortToken.aborted) {
          setIndexedPageCount(pageTextCacheRef.current.size);
          setHasScannedNoText(pageTextCacheRef.current.size >= doc.numPages && totalChars === 0);
          recomputeSearchMatches(inBookSearchQuery);
        }
      } catch {
        // Abaikan jika gagal memuat dokumen saat menutup modal
      } finally {
        textIndexingInFlightRef.current = false;
        if (!abortToken.aborted) {
          setIsIndexingText(false);
        }
      }
    };

    runIncrementalIndexing();
  }, [navDrawerOpen, navTab, loading, errorMessage, totalPages, fetchAndParsePdfDocument, recomputeSearchMatches, inBookSearchQuery]);

  // Muat dokumen saat modal dibuka atau saat path naskah buku berubah
  useEffect(() => {
    pageTextCacheRef.current.clear();
    setIndexedPageCount(0);
    setHasScannedNoText(false);
    setOutlineItems([]);
    textIndexAbortRef.current.aborted = true;
    textIndexingInFlightRef.current = false;

    loadPdfDocument();

    return () => {
      bgPreloadAbortRef.current.aborted = true;
      textIndexAbortRef.current.aborted = true;
      textIndexingInFlightRef.current = false;
      renderSessionRef.current++;
      try { renderTaskLeftRef.current?.cancel(); } catch {}
      try { renderTaskRightRef.current?.cancel(); } catch {}
      try { renderTaskSingleRef.current?.cancel(); } catch {}
      renderTaskLeftRef.current = null;
      renderTaskRightRef.current = null;
      renderTaskSingleRef.current = null;

      if (pdfDocRef.current) {
        try {
          const destroyPromise = pdfDocRef.current.destroy?.();
          if (destroyPromise && typeof destroyPromise.catch === 'function') {
            destroyPromise.catch(() => {});
          }
        } catch {}
        pdfDocRef.current = null;
      }
      activeSignedUrlRef.current = null;
      revokeLocalPdfBlobUrl();
    };
  }, [loadPdfDocument, revokeLocalPdfBlobUrl]);

  // Pastikan pdfBlobUrl siap apabila pengguna beralih ke Mode PDF Standar
  useEffect(() => {
    if (viewMode === 'standard' && !pdfBlobUrl && !loading && book.pdf_path) {
      fetchAndParsePdfDocument({ requireBlobUrl: true }).catch((err) => {
        setErrorMessage(formatReaderError(err));
      });
    }
  }, [viewMode, pdfBlobUrl, loading, book.pdf_path, fetchAndParsePdfDocument]);

  // Otomatis sesuaikan ukuran bentangan buku dengan layar secara sinkron (0ms tanpa query ulang getPage ke PDF.js)
  const autoFitBookScale = useCallback(() => {
    if (!bookStageRef.current) return;
    const viewportWidth = window.innerWidth;
    const isMobileViewport = viewportWidth < 640;
    const isTabletViewport = viewportWidth >= 640 && viewportWidth < 1024;
    const availableWidth = bookStageRef.current.clientWidth;
    const availableHeight = bookStageRef.current.clientHeight;
    if (availableWidth <= 0 || availableHeight <= 0) return;

    const pdfPageWidth = basePageDimensionsRef.current.width || 595;
    const pdfPageHeight = basePageDimensionsRef.current.height || 842;

    const isSingleCoverView = viewMode === 'flipbook' && currentPage <= 1;

    if (viewMode === 'flipbook' && !isSingleCoverView) {
      // Bentangan 2 halaman terbuka (Halaman 2-3 dst.) tanpa bingkai hijau tebal
      const vertChrome = isMobileViewport ? 28 : isTabletViewport ? 44 : 52;
      const horizChrome = isMobileViewport ? 28 : isTabletViewport ? 56 : 96;

      const maxCanvasHeight = Math.max(120, availableHeight - vertChrome);
      const maxCanvasWidthPerPage = Math.max(90, (availableWidth - horizChrome) / 2);

      const scaleFromHeight = maxCanvasHeight / pdfPageHeight;
      const scaleFromWidth = maxCanvasWidthPerPage / pdfPageWidth;

      const computedScale = Math.min(scaleFromHeight, scaleFromWidth);
      const minScale = isMobileViewport ? 0.22 : 0.32;
      const maxScale = isMobileViewport ? 1.5 : 1.75;

      setScale(Math.max(minScale, Math.min(maxScale, Number(computedScale.toFixed(3)))));
    } else {
      // Mode halaman tunggal ATAU Sampul Depan (Halaman 1 berdiri sendiri di tengah panggung)
      const vertChrome = isMobileViewport ? 28 : isTabletViewport ? 44 : 52;
      const horizChrome = isMobileViewport ? 28 : isTabletViewport ? 52 : 88;

      const maxCanvasHeight = Math.max(120, availableHeight - vertChrome);
      const maxCanvasWidth = Math.max(120, availableWidth - horizChrome);

      const scaleFromHeight = maxCanvasHeight / pdfPageHeight;
      const scaleFromWidth = maxCanvasWidth / pdfPageWidth;

      const computedScale = Math.min(scaleFromHeight, scaleFromWidth);
      const minScale = isMobileViewport ? 0.28 : 0.35;
      const maxScale = isMobileViewport ? 2.0 : 2.25;

      setScale(Math.max(minScale, Math.min(maxScale, Number(computedScale.toFixed(3)))));
    }
  }, [viewMode, currentPage]);

  useEffect(() => {
    autoFitBookScale();
    const timer = setTimeout(autoFitBookScale, 80);
    const handleResize = () => { autoFitBookScale(); };
    window.addEventListener('resize', handleResize);

    let resizeObserver: ResizeObserver | null = null;
    if (bookStageRef.current && typeof ResizeObserver !== 'undefined') {
      resizeObserver = new ResizeObserver(() => {
        autoFitBookScale();
      });
      resizeObserver.observe(bookStageRef.current);
    }

    return () => {
      clearTimeout(timer);
      window.removeEventListener('resize', handleResize);
      if (resizeObserver) {
        resizeObserver.disconnect();
      }
    };
  }, [autoFitBookScale]);

  // Batalkan tugas render yang sedang berjalan pada suatu canvas dan tunggu hingga dihentikan sepenuhnya
  const cancelActiveTask = async (taskRef: React.MutableRefObject<any>) => {
    if (taskRef.current) {
      const activeTask = taskRef.current;
      taskRef.current = null;
      try {
        activeTask.cancel();
        await activeTask.promise.catch(() => {});
      } catch {
        // Abaikan galat pembatalan render
      }
    }
  };

  // 5. Render Halaman ke Canvas menggunakan L1 RAM / L2 IndexedDB WebP Cache + Direct Fallback
  const renderPageToCanvas = async (
    pageNum: number | null, 
    canvasRef: React.RefObject<HTMLCanvasElement | null>, 
    renderTaskRef: React.MutableRefObject<any>,
    sessionId: number,
    forceFreshRender = false
  ) => {
    await cancelActiveTask(renderTaskRef);

    if (renderSessionRef.current !== sessionId) return;

    if (!pageNum || pageNum < 1 || (totalPages > 0 && pageNum > totalPages)) {
      if (canvasRef.current) {
        const context = canvasRef.current.getContext('2d');
        if (context) {
          context.clearRect(0, 0, canvasRef.current.width, canvasRef.current.height);
        }
      }
      return;
    }

    let canvas = canvasRef.current;
    if (!canvas) {
      for (let attempt = 0; attempt < 6 && !canvas; attempt++) {
        await new Promise(resolve => setTimeout(resolve, 16));
        canvas = canvasRef.current;
      }
    }

    if (!canvas || renderSessionRef.current !== sessionId) return;

    if (!forceFreshRender) {
      // JALUR 1: L1 RAM Cache (0ms Sinkron — Tanpa Kedip Putih & 0% CPU PDF.js)
      const memImg = getMemoryCachedPageImage(bookCacheKey, pageNum);
      if (memImg) {
        drawCachedImageToCanvas(memImg, canvas);
        if (pageNum + 1 <= totalPages) getCachedPageImage(bookCacheKey, pageNum + 1);
        if (pageNum + 2 <= totalPages) getCachedPageImage(bookCacheKey, pageNum + 2);
        if (pageNum - 1 >= 1) getCachedPageImage(bookCacheKey, pageNum - 1);
        return;
      }

      // JALUR 2: L2 IndexedDB Cache (Ambil Blob WebP dari penyimpanan lokal tanpa render PDF)
      const idbImg = await getCachedPageImage(bookCacheKey, pageNum);
      if (renderSessionRef.current !== sessionId) return;
      if (idbImg && canvasRef.current) {
        drawCachedImageToCanvas(idbImg, canvasRef.current);
        if (pageNum + 1 <= totalPages) getCachedPageImage(bookCacheKey, pageNum + 1);
        if (pageNum + 2 <= totalPages) getCachedPageImage(bookCacheKey, pageNum + 2);
        if (pageNum - 1 >= 1) getCachedPageImage(bookCacheKey, pageNum - 1);
        return;
      }
    }

    // JALUR 3: On-Demand Render dari PDFDocumentProxy (tunggu fetchAndParsePdfDocument jika dokumen sedang diunduh)
    const doc = pdfDocRef.current || (await fetchAndParsePdfDocument().catch(() => null));
    if (!doc || renderSessionRef.current !== sessionId) return;

    const targetWidth = typeof window !== 'undefined' && window.innerWidth < 768 ? 960 : 1240;
    const newlyCachedImg = await renderAndCachePdfPage(doc, bookCacheKey, pageNum, targetWidth, forceFreshRender);
    if (renderSessionRef.current !== sessionId) return;

    if (newlyCachedImg && canvasRef.current) {
      drawCachedImageToCanvas(newlyCachedImg, canvasRef.current);
      return;
    }

    // JALUR 4: Direct Canvas Fallback (jika konversi WebP offscreen gagal atau halaman terdeteksi perlu direct render)
    if (canvasRef.current) {
      const baseWidth = basePageDimensionsRef.current.width || 595;
      const baseHeight = basePageDimensionsRef.current.height || 842;
      const cssWidth = Math.max(1, Math.floor(baseWidth * scale));
      const cssHeight = Math.max(1, Math.floor(baseHeight * scale));
      await renderPdfPageDirectlyToCanvas(doc, pageNum, canvasRef.current, cssWidth, cssHeight);
    }
  };

  // Render halaman sesuai mode tampilan
  const renderActivePages = useCallback(async (forceFreshRender = false) => {
    if (viewMode === 'standard') return;
    if (!pdfDoc && totalPages <= 0) return;
    const sessionId = ++renderSessionRef.current;
    setRendering(true);

    try {
      if (viewMode === 'flipbook') {
        const spread = getFlipbookSpread(currentPage, totalPages);
        if (spread.leftPage) {
          await renderPageToCanvas(spread.leftPage, canvasLeftRef, renderTaskLeftRef, sessionId, forceFreshRender);
        }
        if (renderSessionRef.current === sessionId) {
          await renderPageToCanvas(spread.rightPage, canvasRightRef, renderTaskRightRef, sessionId, forceFreshRender);
        }
      } else if (viewMode === 'single') {
        await renderPageToCanvas(currentPage, canvasSingleRef, renderTaskSingleRef, sessionId, forceFreshRender);
      }
    } finally {
      if (sessionId === renderSessionRef.current) {
        setRendering(false);
      }
    }
  }, [pdfDoc, totalPages, currentPage, scale, viewMode, bookCacheKey, drawCachedImageToCanvas, fetchAndParsePdfDocument]);

  // Aksi Pemulihan 1: Segarkan halaman yang sedang dibuka (bersihkan cache halaman aktif & render ulang dari PDF asli)
  const handleRefreshCurrentPages = useCallback(async () => {
    if (refreshingCache) return;
    setRefreshingCache(true);
    setShowRecoveryMenu(false);
    try {
      const spread = getFlipbookSpread(currentPage, totalPages);
      const pagesToRefresh = viewMode === 'flipbook'
        ? [spread.leftPage, spread.rightPage].filter((p): p is number => typeof p === 'number' && p >= 1)
        : [currentPage];

      for (const p of pagesToRefresh) {
        await evictCachedPage(bookCacheKey, p);
      }

      await renderActivePages(true);
      setCacheFeedbackMessage(
        isEn
          ? `Page ${pagesToRefresh.join(' & ')} refreshed from original PDF.`
          : `Halaman ${pagesToRefresh.join(' & ')} berhasil disegarkan dari PDF asli.`
      );
      setTimeout(() => setCacheFeedbackMessage(null), 3200);
    } finally {
      setRefreshingCache(false);
    }
  }, [refreshingCache, currentPage, totalPages, viewMode, bookCacheKey, renderActivePages, isEn]);

  // Aksi Pemulihan 2: Reset seluruh cache lokal untuk buku ini & muat ulang halaman
  const handleResetBookCache = useCallback(async () => {
    if (refreshingCache) return;
    setRefreshingCache(true);
    setShowRecoveryMenu(false);
    try {
      bgPreloadAbortRef.current.aborted = true;
      await invalidateBookFlipbookCache(book.id);
      await renderActivePages(true);
      if (pdfDocRef.current && totalPages > 0) {
        startSilentFullBookPreload(pdfDocRef.current, totalPages, currentPage);
      }
      setCacheFeedbackMessage(
        isEn
          ? 'Book local cache cleared and pages re-rendered.'
          : 'Cache buku berhasil dibersihkan dan halaman dimuat ulang.'
      );
      setTimeout(() => setCacheFeedbackMessage(null), 3500);
    } finally {
      setRefreshingCache(false);
    }
  }, [refreshingCache, book.id, renderActivePages, totalPages, currentPage, startSilentFullBookPreload, isEn]);

  useEffect(() => {
    if ((pdfDoc || totalPages > 0) && !loading) {
      renderActivePages(false);
      setPageInput(currentPage.toString());
    }
  }, [renderActivePages, currentPage, scale, viewMode, pdfDoc, totalPages, loading]);

  // Lanjutkan windowed prefetch (maks 4 halaman tetangga) hanya saat stream PDF sudah dibuka
  useEffect(() => {
    if (!loading && pdfDoc && pdfDocRef.current && totalPages > 0 && viewMode !== 'standard') {
      const timer = setTimeout(() => {
        if (pdfDocRef.current) {
          startSilentFullBookPreload(pdfDocRef.current, totalPages, currentPage);
        }
      }, 320);
      return () => clearTimeout(timer);
    }
  }, [currentPage, loading, pdfDoc, totalPages, viewMode, startSilentFullBookPreload]);

  // Reset posisi geser (pan) saat berpindah halaman atau mengganti mode baca
  useEffect(() => {
    setPanOffset({ x: 0, y: 0 });
  }, [currentPage, viewMode]);

  // Pastikan offset geser selalu berada di dalam batas frame tetap ketika level textZoom berubah
  useEffect(() => {
    const vp = zoomViewportRef.current;
    if (!vp || textZoom <= 1) {
      setPanOffset({ x: 0, y: 0 });
      return;
    }
    setPanOffset(prev => clampPanOffset(prev.x, prev.y, vp.clientWidth, vp.clientHeight, textZoom));
  }, [textZoom, scale, viewMode, currentPage]);

  // Penajaman Teks Vektor PDF.js Otomatis saat Zoom In (> 100%) tanpa mengubah ukuran/bentuk luar buku
  useEffect(() => {
    if (loading || errorMessage || textZoom <= 1.05 || !pdfDocRef.current) return;

    let cancelled = false;
    const timer = setTimeout(async () => {
      const doc = pdfDocRef.current;
      if (!doc || cancelled) return;

      const dpr = typeof window !== 'undefined' ? Math.min(2, window.devicePixelRatio || 1) : 1;
      const baseW = basePageDimensionsRef.current.width || 595;
      const cssPageWidth = Math.max(1, Math.floor(baseW * scale));
      const targetPixelWidth = Math.min(2600, Math.ceil(cssPageWidth * textZoom * dpr));

      const sharpenPageOnCanvas = async (pageNum: number | null, canvas: HTMLCanvasElement | null) => {
        if (!pageNum || !canvas || cancelled) return;
        if (canvas.width >= targetPixelWidth * 0.92) return;
        try {
          const page = await doc.getPage(pageNum);
          if (cancelled) return;
          const baseVp = page.getViewport({ scale: 1.0 });
          const renderScale = Math.min(3.5, Math.max(1.4, targetPixelWidth / Math.max(1, baseVp.width)));
          const vp = page.getViewport({ scale: renderScale });

          const offCanvas = document.createElement('canvas');
          offCanvas.width = Math.floor(vp.width);
          offCanvas.height = Math.floor(vp.height);
          const offCtx = offCanvas.getContext('2d', { alpha: false });
          if (!offCtx) return;

          offCtx.fillStyle = '#FFFFFF';
          offCtx.fillRect(0, 0, offCanvas.width, offCanvas.height);

          await page.render({
            canvasContext: offCtx,
            canvas: offCanvas,
            viewport: vp,
            background: '#ffffff'
          }).promise;

          if (cancelled) {
            offCanvas.width = 0;
            offCanvas.height = 0;
            return;
          }

          canvas.width = offCanvas.width;
          canvas.height = offCanvas.height;
          const ctx = canvas.getContext('2d', { alpha: false });
          if (ctx) {
            ctx.drawImage(offCanvas, 0, 0);
          }
          offCanvas.width = 0;
          offCanvas.height = 0;
        } catch {
          // Abaikan bila render hi-res dibatalkan saat pindah halaman
        }
      };

      if (viewMode === 'flipbook') {
        const spread = getFlipbookSpread(currentPage, totalPages);
        await sharpenPageOnCanvas(spread.leftPage, canvasLeftRef.current);
        await sharpenPageOnCanvas(spread.rightPage, canvasRightRef.current);
      } else {
        await sharpenPageOnCanvas(currentPage, canvasSingleRef.current);
      }
    }, 110);

    return () => {
      cancelled = true;
      clearTimeout(timer);
    };
  }, [textZoom, currentPage, viewMode, scale, totalPages, loading, errorMessage]);

  // 6. Navigasi Halaman dengan Animasi Balik Halaman Flipbook GPU-Accelerated (Smooth & Bebas Lag)
  const triggerPageFlip = (direction: 'next' | 'prev', targetPage: number) => {
    if (isFlipping || targetPage === currentPage) return;
    hasUserInteractedRef.current = true;

    // Pastikan halaman target sudah siap di L1 RAM sebelum animasi balik halaman 260ms selesai
    getCachedPageImage(bookCacheKey, targetPage);
    if (targetPage + 1 <= totalPages) getCachedPageImage(bookCacheKey, targetPage + 1);
    if (targetPage + 2 <= totalPages) getCachedPageImage(bookCacheKey, targetPage + 2);

    if (soundEnabled) {
      playPaperRustleSound(0.2);
    }

    if (flipTimerRef.current) {
      clearTimeout(flipTimerRef.current);
      flipTimerRef.current = null;
    }

    if (viewMode === 'flipbook') {
      setIsFlipping(true);
      setFlipDirection(direction);

      // Animasi balik halaman GPU 260ms yang ringan & responsif
      flipTimerRef.current = setTimeout(() => {
        flipTimerRef.current = null;
        setCurrentPage(targetPage);
        setIsFlipping(false);
        setFlipDirection(null);
      }, 260);
    } else {
      setFlipDirection(direction);
      setCurrentPage(targetPage);
      flipTimerRef.current = setTimeout(() => {
        flipTimerRef.current = null;
        setFlipDirection(null);
      }, 220);
    }
  };

  const handleNextPage = () => {
    if (isFlipping || currentPage >= totalPages) return;
    if (viewMode === 'flipbook') {
      const next = getNextFlipbookPage(currentPage, totalPages);
      triggerPageFlip('next', next);
    } else {
      const next = calculateNextPage(currentPage, totalPages, 1);
      triggerPageFlip('next', next);
    }
  };

  const handlePrevPage = () => {
    if (isFlipping || currentPage <= 1) return;
    if (viewMode === 'flipbook') {
      const prev = getPrevFlipbookPage(currentPage);
      triggerPageFlip('prev', prev);
    } else {
      const prev = calculatePrevPage(currentPage, 1);
      triggerPageFlip('prev', prev);
    }
  };

  const handleFirstPage = () => {
    if (isFlipping || currentPage <= 1) return;
    triggerPageFlip('prev', 1);
  };

  const handleLastPage = () => {
    if (isFlipping || currentPage >= totalPages) return;
    const target = viewMode === 'flipbook' 
      ? (totalPages % 2 === 0 ? totalPages : totalPages)
      : totalPages;
    triggerPageFlip('next', target);
  };

  const handlePageSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    const target = parseInt(pageInput, 10);
    if (!isNaN(target) && target >= 1 && target <= totalPages) {
      const dir = target > currentPage ? 'next' : 'prev';
      triggerPageFlip(dir, target);
    } else {
      setPageInput(currentPage.toString());
    }
  };

  // Navigasi Lompat Halaman Langsung (untuk Daftar Isi, Hasil Pencarian, & Bookmark)
  const handleJumpToPage = useCallback((targetPage: number) => {
    const clamped = Math.max(1, Math.min(totalPages || 1, Math.floor(targetPage)));
    if (clamped === currentPage) return;
    hasUserInteractedRef.current = true;
    const dir = clamped > currentPage ? 'next' : 'prev';
    if (isFlipping) return;
    setFlipDirection(dir);
    setCurrentPage(clamped);
    setTimeout(() => {
      setFlipDirection(null);
    }, 200);
  }, [totalPages, currentPage, isFlipping]);

  // Aksi Simpan & Hapus Bookmark Multi-Halaman
  const handleSaveBookmark = useCallback(async (pageNumber: number, label: string) => {
    const res = await bookmarkService.upsertBookmark(book.id, pageNumber, label, userId);
    setBookmarks(res.bookmarks);
    setBookmarksSyncedWithCloud(res.syncedWithCloud);
    setBookmarkError(
      res.error
        ? isEn
          ? 'Saved for this device session (server sync pending).'
          : 'Tersimpan di perangkat sesi ini (sinkronisasi server tertunda).'
        : null
    );
  }, [book.id, userId, isEn]);

  const handleDeleteBookmark = useCallback(async (pageNumber: number) => {
    const res = await bookmarkService.deleteBookmark(book.id, pageNumber, userId);
    setBookmarks(res.bookmarks);
    setBookmarksSyncedWithCloud(res.syncedWithCloud);
    setBookmarkError(
      res.error
        ? isEn
          ? 'Changes saved for this device session.'
          : 'Perubahan disimpan di perangkat sesi ini.'
        : null
    );
  }, [book.id, userId, isEn]);

  const openNavigationTab = useCallback((tab: ReaderNavTab) => {
    setNavTab(tab);
    setNavDrawerOpen(true);
  }, []);

  // Zoom Controls: hanya memfokuskan & memperjelas teks di dalam frame buku (ukuran & bentuk buku tetap sama)
  const handleZoomIn = useCallback(() => {
    setTextZoom(prev => calculateZoom(prev, 0.25, 1.0, 3.0));
  }, []);

  const handleZoomOut = useCallback(() => {
    setTextZoom(prev => calculateZoom(prev, -0.25, 1.0, 3.0));
  }, []);

  const handleResetZoom = useCallback(() => {
    setTextZoom(1.0);
    setPanOffset({ x: 0, y: 0 });
    autoFitBookScale();
  }, [autoFitBookScale]);

  // Panning & Pinch-to-Zoom Dua Jari Controls di dalam frame buku tetap
  const handleZoomPointerDown = (e: React.PointerEvent<HTMLDivElement>) => {
    if (pinchStateRef.current?.active || Date.now() < pinchCooldownUntilRef.current) return;
    if (textZoom <= 1.0) return;
    if (e.button !== 0 && e.pointerType === 'mouse') return;
    try {
      e.currentTarget.setPointerCapture(e.pointerId);
    } catch {}
    panDragRef.current = {
      active: true,
      startX: e.clientX,
      startY: e.clientY,
      originX: panOffset.x,
      originY: panOffset.y,
      moved: false,
    };
    setIsPanning(true);
  };

  const handleZoomPointerMove = (e: React.PointerEvent<HTMLDivElement>) => {
    if (pinchStateRef.current?.active) return;
    if (!panDragRef.current.active || textZoom <= 1.0) return;
    const dx = e.clientX - panDragRef.current.startX;
    const dy = e.clientY - panDragRef.current.startY;
    if (Math.abs(dx) > 4 || Math.abs(dy) > 4) {
      panDragRef.current.moved = true;
    }
    const vp = zoomViewportRef.current;
    const vpW = vp ? vp.clientWidth : 0;
    const vpH = vp ? vp.clientHeight : 0;
    setPanOffset(
      clampPanOffset(
        panDragRef.current.originX + dx,
        panDragRef.current.originY + dy,
        vpW,
        vpH,
        textZoom
      )
    );
  };

  const handleZoomPointerEnd = (e: React.PointerEvent<HTMLDivElement>) => {
    if (!panDragRef.current.active) return;
    panDragRef.current.active = false;
    setIsPanning(false);
    try {
      if (e.currentTarget.hasPointerCapture(e.pointerId)) {
        e.currentTarget.releasePointerCapture(e.pointerId);
      }
    } catch {}
    // Tunda reset flag `moved` sekejap agar click handler tidak salah mengira akhir drag sebagai klik balik halaman
    if (panDragRef.current.moved) {
      setTimeout(() => {
        panDragRef.current.moved = false;
      }, 60);
    }
  };

  // Gestur Pinch-to-Zoom Dua Jari + Double-Tap Quick Focus Zoom (Mobile & Tablet)
  const handleViewportTouchStart = (e: React.TouchEvent<HTMLDivElement>) => {
    const vp = zoomViewportRef.current;
    if (!vp) return;

    if (e.touches.length === 2) {
      const t1 = e.touches[0];
      const t2 = e.touches[1];
      const dist = Math.hypot(t2.clientX - t1.clientX, t2.clientY - t1.clientY);
      const midX = (t1.clientX + t2.clientX) / 2;
      const midY = (t1.clientY + t2.clientY) / 2;
      const rect = vp.getBoundingClientRect();

      // Batalkan single-finger drag & swipe-to-flip agar tidak konflik dengan cubitan dua jari
      panDragRef.current.active = false;
      touchStartXRef.current = null;
      lastTapRef.current = null;

      pinchStateRef.current = {
        active: true,
        startDistance: Math.max(1, dist),
        startZoom: textZoom,
        startPan: panOffset,
        focalOffsetX: midX - (rect.left + rect.width / 2),
        focalOffsetY: midY - (rect.top + rect.height / 2),
      };
      setIsPanning(true);
      return;
    }

    if (e.touches.length === 1 && !pinchStateRef.current?.active) {
      const t = e.touches[0];
      const now = Date.now();
      const prevTap = lastTapRef.current;

      // Double-Tap Quick Focus Zoom (di mode Tunggal selalu aktif; di Flipbook aktif saat sedang zoom > 100% untuk reset cepat)
      const allowDoubleTapToggle = viewMode === 'single' || textZoom > 1.0;
      if (
        allowDoubleTapToggle &&
        prevTap &&
        now - prevTap.time < 280 &&
        Math.hypot(t.clientX - prevTap.x, t.clientY - prevTap.y) < 26
      ) {
        lastTapRef.current = null;
        const rect = vp.getBoundingClientRect();
        const focalX = t.clientX - (rect.left + rect.width / 2);
        const focalY = t.clientY - (rect.top + rect.height / 2);
        const targetZoom = textZoom > 1.05 ? 1.0 : 2.0;
        const nextPan = calculateFocalPanOffset(
          panOffset.x,
          panOffset.y,
          textZoom,
          targetZoom,
          focalX,
          focalY,
          vp.clientWidth,
          vp.clientHeight
        );
        setTextZoom(targetZoom);
        setPanOffset(nextPan);
        pinchCooldownUntilRef.current = now + 180;
        return;
      }

      lastTapRef.current = { time: now, x: t.clientX, y: t.clientY };
    }
  };

  const handleViewportTouchMove = (e: React.TouchEvent<HTMLDivElement>) => {
    const pinch = pinchStateRef.current;
    const vp = zoomViewportRef.current;
    if (!pinch || !pinch.active || e.touches.length < 2 || !vp) return;

    const t1 = e.touches[0];
    const t2 = e.touches[1];
    const currentDistance = Math.hypot(t2.clientX - t1.clientX, t2.clientY - t1.clientY);
    const nextZoom = calculatePinchZoom(pinch.startZoom, pinch.startDistance, currentDistance, 1.0, 3.0);
    const nextPan = calculateFocalPanOffset(
      pinch.startPan.x,
      pinch.startPan.y,
      pinch.startZoom,
      nextZoom,
      pinch.focalOffsetX,
      pinch.focalOffsetY,
      vp.clientWidth,
      vp.clientHeight
    );

    setTextZoom(nextZoom);
    setPanOffset(nextPan);
  };

  const handleViewportTouchEnd = (e: React.TouchEvent<HTMLDivElement>) => {
    if (pinchStateRef.current?.active && e.touches.length < 2) {
      pinchStateRef.current = null;
      pinchCooldownUntilRef.current = Date.now() + 200;
      touchStartXRef.current = null;
      setIsPanning(false);
    }
  };

  const handleZoomWheel = (e: React.WheelEvent<HTMLDivElement>) => {
    if (e.ctrlKey || e.metaKey) {
      e.preventDefault();
      if (e.deltaY < 0) handleZoomIn();
      else if (e.deltaY > 0) handleZoomOut();
      return;
    }
    if (textZoom <= 1.0) return;
    const vp = zoomViewportRef.current;
    const vpW = vp ? vp.clientWidth : 0;
    const vpH = vp ? vp.clientHeight : 0;
    setPanOffset(prev =>
      clampPanOffset(prev.x - e.deltaX, prev.y - e.deltaY, vpW, vpH, textZoom)
    );
  };

  // Fullscreen Handler (kompatibel Web Browser, Desktop Tauri v2, & Mobile WebView)
  useEffect(() => {
    const syncFullscreen = () => {
      setIsFullscreen(Boolean(document.fullscreenElement));
    };
    document.addEventListener('fullscreenchange', syncFullscreen);
    return () => document.removeEventListener('fullscreenchange', syncFullscreen);
  }, []);

  const toggleFullscreen = () => {
    if (!document.fullscreenElement) {
      Promise.resolve(containerRef.current?.requestFullscreen?.())
        .then(() => setIsFullscreen(true))
        .catch(() => {
          // Fallback aman di WebView mobile yang membatasi Fullscreen API
          setIsFullscreen(Boolean(document.fullscreenElement));
        });
    } else {
      Promise.resolve(document.exitFullscreen?.())
        .then(() => setIsFullscreen(false))
        .catch(() => setIsFullscreen(false));
    }
  };

  // Keyboard Shortcuts Lengkap (Aksesibilitas)
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'f') {
        e.preventDefault();
        openNavigationTab('search');
        return;
      }

      if (e.key === 'Escape') {
        if (showShortcutsModal) {
          e.preventDefault();
          setShowShortcutsModal(false);
        } else if (showEyeRestReminder) {
          e.preventDefault();
          handleDismissEyeRest();
        } else if (showEyeRestMenu) {
          e.preventDefault();
          setShowEyeRestMenu(false);
        } else if (showRecoveryMenu) {
          e.preventDefault();
          setShowRecoveryMenu(false);
        } else if (navDrawerOpen) {
          e.preventDefault();
          setNavDrawerOpen(false);
        } else if (focusMode) {
          e.preventDefault();
          setFocusMode(false);
        } else if (!document.fullscreenElement) {
          onClose();
        }
        return;
      }

      const activeTag = document.activeElement?.tagName;
      if (activeTag === 'INPUT' || activeTag === 'TEXTAREA') return;

      if (e.key === '?') {
        e.preventDefault();
        setShowShortcutsModal(prev => !prev);
        return;
      }

      if (showEyeRestReminder || showShortcutsModal) return;

      if (e.key === 'ArrowRight' || e.key === 'PageDown' || e.key === ' ') {
        e.preventDefault();
        handleNextPage();
      } else if (e.key === 'ArrowLeft' || e.key === 'PageUp') {
        e.preventDefault();
        handlePrevPage();
      } else if (e.key === 'Home') {
        e.preventDefault();
        handleFirstPage();
      } else if (e.key === 'End') {
        e.preventDefault();
        handleLastPage();
      } else if (e.key === '+' || e.key === '=') {
        e.preventDefault();
        handleZoomIn();
      } else if (e.key === '-') {
        e.preventDefault();
        handleZoomOut();
      } else if (e.key === '0') {
        e.preventDefault();
        handleResetZoom();
      } else if (e.key === 'f' || e.key === 'F') {
        e.preventDefault();
        toggleFullscreen();
      } else if (e.key === 'z' || e.key === 'Z') {
        e.preventDefault();
        handleToggleFocusMode();
      } else if (e.key === 'm' || e.key === 'M') {
        e.preventDefault();
        setViewMode(prev => prev === 'flipbook' ? 'single' : 'flipbook');
      } else if (e.key === 's' || e.key === 'S') {
        e.preventDefault();
        setSoundEnabled(prev => !prev);
      } else if (e.key === '/') {
        e.preventDefault();
        openNavigationTab('search');
      } else if (e.key === 't' || e.key === 'T') {
        e.preventDefault();
        openNavigationTab('toc');
      } else if (e.key === 'b' || e.key === 'B') {
        e.preventDefault();
        openNavigationTab('bookmarks');
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [
    totalPages,
    viewMode,
    currentPage,
    isFlipping,
    navDrawerOpen,
    focusMode,
    showShortcutsModal,
    showEyeRestReminder,
    showEyeRestMenu,
    showRecoveryMenu,
    onClose,
    handleZoomIn,
    handleZoomOut,
    handleResetZoom,
    openNavigationTab,
    handleToggleFocusMode,
    handleDismissEyeRest
  ]);

  // Touch Swipe & Immersive Tap Handlers untuk Smartphone & Tablet
  // Nonaktif saat Zoom In atau Pinch Dua Jari agar panning & pinch tetap mulus
  const handleTouchStart = (e: React.TouchEvent) => {
    if (
      textZoom > 1.0 ||
      e.touches.length >= 2 ||
      pinchStateRef.current?.active ||
      Date.now() < pinchCooldownUntilRef.current
    ) {
      touchStartXRef.current = null;
      touchStartYRef.current = null;
      return;
    }
    const targetEl = e.target as HTMLElement | null;
    touchStartInteractiveRef.current = Boolean(
      targetEl?.closest('button, a, input, select, textarea, header, footer, [role="button"], [data-reader-nav-drawer]')
    );
    touchStartXRef.current = e.touches[0].clientX;
    touchStartYRef.current = e.touches[0].clientY;
  };

  const handleTouchEnd = (e: React.TouchEvent) => {
    if (
      touchStartXRef.current === null ||
      touchStartYRef.current === null ||
      e.changedTouches.length === 0
    ) {
      touchStartXRef.current = null;
      touchStartYRef.current = null;
      return;
    }

    const action = resolveMobileSwipeAction({
      startX: touchStartXRef.current,
      startY: touchStartYRef.current,
      endX: e.changedTouches[0].clientX,
      endY: e.changedTouches[0].clientY,
      textZoom,
      isPinching: Boolean(pinchStateRef.current?.active),
      inPinchCooldown: Date.now() < pinchCooldownUntilRef.current
    });

    touchStartXRef.current = null;
    touchStartYRef.current = null;

    if (action === 'next') {
      if (immersiveTapTimerRef.current) {
        clearTimeout(immersiveTapTimerRef.current);
        immersiveTapTimerRef.current = null;
      }
      handleNextPage();
    } else if (action === 'prev') {
      if (immersiveTapTimerRef.current) {
        clearTimeout(immersiveTapTimerRef.current);
        immersiveTapTimerRef.current = null;
      }
      handlePrevPage();
    } else if (
      action === 'tap' &&
      !touchStartInteractiveRef.current &&
      typeof window !== 'undefined' &&
      window.innerWidth < 768 &&
      viewMode !== 'standard' &&
      !loading &&
      !errorMessage &&
      !navDrawerOpen
    ) {
      // Tunda singkat agar tidak bentrok dengan double-tap zoom (280ms)
      if (immersiveTapTimerRef.current) {
        clearTimeout(immersiveTapTimerRef.current);
        immersiveTapTimerRef.current = null;
        return;
      }
      immersiveTapTimerRef.current = setTimeout(() => {
        immersiveTapTimerRef.current = null;
        if (Date.now() >= pinchCooldownUntilRef.current) {
          setImmersiveUi((prev) => !prev);
        }
      }, 250);
    }
  };

  // Palet & Tema Visual Pembaca (Sesuai Referensi Buku Tanpa Pembatas Hijau Tebal)
  const currentSpread = getFlipbookSpread(currentPage, totalPages);
  const isCoverSpread = currentPage <= 1;
  const activeSpreadPages = viewMode === 'flipbook'
    ? [currentSpread.leftPage, currentSpread.rightPage].filter((p): p is number => typeof p === 'number')
    : [currentPage];
  const isCurrentSpreadBookmarked = bookmarks.some((b) => activeSpreadPages.includes(b.page_number));

  const themeConfig = {
    sepia: {
      appBg: 'bg-[#2B2520]',
      stageBg: 'bg-[#36302A]',
      pageBg: 'bg-[#FAF4E4]',
      pageBorder: 'border-[#DFD2B8]',
      pageFilter: 'sepia(0.18) brightness(0.99) contrast(1.02)',
      headerBg: 'bg-[#1D1915] border-[#332B24] text-[#EADFCB]',
      toolbarBg: 'bg-[#1D1915] border-[#332B24] text-[#EADFCB]',
      btnActive: 'bg-[#166554] text-[#2EAF90] border border-[#2EAF90]/35 font-semibold',
      btnHover: 'hover:bg-white/10 text-[#D6CBB7]',
      timerCard: 'bg-[#121614] border border-[#2EAF90]/40',
      timerIcon: 'text-[#F5D77F]',
      timerText: 'text-[#F5D77F] font-bold',
    },
    light: {
      appBg: 'bg-[#484848]',
      stageBg: 'bg-[#484848]',
      pageBg: 'bg-[#FFFFFF]',
      pageBorder: 'border-gray-300',
      pageFilter: 'none',
      headerBg: 'bg-[#FAFAFA] border-gray-200 text-gray-900',
      toolbarBg: 'bg-[#FAFAFA] border-gray-200 text-gray-900',
      btnActive: 'bg-[#166554] text-white font-semibold',
      btnHover: 'hover:bg-gray-200/70 text-gray-700',
      timerCard: 'bg-[#0D3222] border border-[#2EAF90]/45',
      timerIcon: 'text-[#F5D77F]',
      timerText: 'text-[#F5D77F] font-bold',
    },
    dark: {
      appBg: 'bg-[#111215]',
      stageBg: 'bg-[#16181C]',
      pageBg: 'bg-[#FFFFFF]',
      pageBorder: 'border-neutral-700',
      pageFilter: 'brightness(0.95) contrast(1.03)',
      headerBg: 'bg-[#141518] border-neutral-800 text-neutral-100',
      toolbarBg: 'bg-[#141518] border-neutral-800 text-neutral-100',
      btnActive: 'bg-[#2EAF90] text-[#0D3222] font-bold',
      btnHover: 'hover:bg-neutral-800 text-neutral-300',
      timerCard: 'bg-[#F5D77F] border border-[#E5C158]',
      timerIcon: 'text-[#0D3222]',
      timerText: 'text-[#0D3222] font-bold',
    },
  }[theme];

  const progressPercentage = calculateReadingProgress(currentPage, totalPages);
  const fitPageWidth = Math.max(1, Math.floor((basePageDimensionsRef.current.width || 595) * scale));
  const fitPageHeight = Math.max(1, Math.floor((basePageDimensionsRef.current.height || 842) * scale));
  const zoomLayerStyle: React.CSSProperties = {
    transform: `translate3d(${panOffset.x}px, ${panOffset.y}px, 0) scale(${textZoom})`,
    transformOrigin: 'center center',
    transition: isPanning ? 'none' : 'transform 160ms cubic-bezier(0.22, 1, 0.36, 1)',
    willChange: textZoom > 1 ? 'transform' : 'auto',
  };

  useEffect(() => {
    const prevBodyOverflow = document.body.style.overflow;
    const prevHtmlOverflow = document.documentElement.style.overflow;
    document.body.style.overflow = 'hidden';
    document.documentElement.style.overflow = 'hidden';
    return () => {
      document.body.style.overflow = prevBodyOverflow;
      document.documentElement.style.overflow = prevHtmlOverflow;
    };
  }, []);

  return (
    <div 
      ref={containerRef}
      role="dialog"
      aria-modal="true"
      aria-label={`Pembaca Naskah Digital: ${book.title}`}
      onTouchStart={handleTouchStart}
      onTouchEnd={handleTouchEnd}
      className={`fixed inset-0 z-50 flex flex-col select-none overscroll-contain ${themeConfig.appBg} transition-colors duration-200`}
    >
      {/* Tombol Pulihkan Kontrol Imersif (Hanya tampil di mobile saat mode layar penuh imersif aktif & bukan Mode Fokus) */}
      {immersiveUi && !focusMode && (
        <button
          type="button"
          data-no-3d="true"
          data-testid="reader-exit-immersive-btn"
          onClick={() => setImmersiveUi(false)}
          className="md:hidden fixed top-3 right-3 z-30 pt-safe px-3 py-1.5 rounded-full bg-black/70 text-white border border-white/20 text-[11px] font-semibold backdrop-blur-sm cursor-pointer"
        >
          {isEn ? 'Show Controls' : 'Tampilkan Kontrol'} · {currentPage}/{totalPages || 1}
        </button>
      )}

      {/* 1. Header Pembaca Flipbook HTML5 (Responsif Mobile, Tablet, Desktop — Tombol X Selalu Terlihat) */}
      <header className={`${themeConfig.headerBg} pt-safe border-b z-20 shrink-0 transition-all duration-200 ${focusMode ? 'hidden' : immersiveUi ? 'hidden md:block' : ''}`}>
        {/* Baris Utama Header */}
        <div className="px-3 sm:px-4 py-2 flex items-center justify-between gap-2">
          {/* Kiri: Logo 3D Transparan (Tanpa Bungkus Kotak) + Judul & Penulis Buku */}
          <div className="flex items-center space-x-2.5 sm:space-x-3.5 min-w-0 flex-1">
            <MaktabahLogo
              size="xs"
              imageClassName="h-10 sm:h-11 w-auto"
              interactive={false}
            />
            <div className="min-w-0 flex-1">
              <h2 className="text-xs sm:text-sm font-bold truncate leading-tight">{book.title}</h2>
              <div className="flex items-center space-x-1.5 text-[10px] opacity-75 truncate">
                <span className="truncate">{book.author}</span>
                <span className="hidden sm:inline">&middot;</span>
                <span className="hidden sm:inline-flex text-[#2EAF90] font-semibold items-center gap-1 shrink-0">
                  <Layers className="w-3 h-3" />
                  Flipbook HTML5
                </span>
              </div>
            </div>
          </div>

          {/* Kanan: Timer Card, Kontrol Desktop, & Tombol Tutup (X) yang Selalu Terlihat di Semua Ukuran Layar */}
          <div className="flex items-center space-x-1 sm:space-x-1.5 2xl:space-x-2 shrink-0">
            {/* Mode Switcher Desktop/Tablet */}
            <div className="hidden md:flex items-center bg-black/10 p-0.5 rounded-lg border border-current/10">
              <button
                onClick={() => setViewMode('flipbook')}
                title={isEn ? '3D Flipbook Mode (Open Book & Page Flip) [Press M]' : 'Mode Flipbook 3D (Buku Terbuka & Efek Balik Halaman) [Tekan M]'}
                className={`px-1.5 2xl:px-2 py-1 rounded-md text-[10px] font-semibold flex items-center gap-1 transition-colors cursor-pointer ${
                  viewMode === 'flipbook' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <BookText className="w-3 h-3" />
                <span>Flipbook<span className="hidden 2xl:inline"> 3D</span></span>
              </button>
              <button
                onClick={() => setViewMode('single')}
                title={isEn ? 'Single Page Mode (Focus View) [Press M]' : 'Mode Halaman Tunggal (Fokus Baca) [Tekan M]'}
                className={`px-1.5 2xl:px-2 py-1 rounded-md text-[10px] font-semibold flex items-center gap-1 transition-colors cursor-pointer ${
                  viewMode === 'single' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <Square className="w-3 h-3" />
                <span>{isEn ? 'Single' : 'Tunggal'}</span>
              </button>
              <button
                onClick={() => setViewMode('standard')}
                data-testid="reader-mode-standard-btn"
                title={isEn ? 'Standard PDF Viewer (Fallback for complex scanned PDFs)' : 'Mode PDF Standar (Solusi cadangan untuk PDF hasil scan kompleks)'}
                className={`px-1.5 2xl:px-2 py-1 rounded-md text-[10px] font-semibold flex items-center gap-1 transition-colors cursor-pointer ${
                  viewMode === 'standard' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <FileText className="w-3 h-3" />
                <span>PDF<span className="hidden 2xl:inline"> {isEn ? 'Standard' : 'Standar'}</span></span>
              </button>
            </div>

            {/* Status & Tombol Simpan Offline Terenkripsi di Header Pembaca */}
            {userId && (
              vaultEntry ? (
                <span
                  data-testid="reader-offline-saved-badge"
                  title={
                    isEn
                      ? `Stored encrypted in Local Vault (${formatBytesLabel(vaultEntry.encryptedSizeBytes)}) — 0 KB Egress`
                      : `Tersimpan terenkripsi di Brankas Lokal (${formatBytesLabel(vaultEntry.encryptedSizeBytes)}) — 0 KB Egress`
                  }
                  className="hidden sm:inline-flex items-center space-x-1 px-2 py-1.5 rounded-lg border border-emerald-500/35 bg-emerald-500/10 text-emerald-400 text-[10px] font-semibold"
                >
                  <Lock className="w-3 h-3 shrink-0" />
                  <span className="hidden 2xl:inline">{isEn ? 'Offline Ready' : 'Siap Offline'}</span>
                </span>
              ) : (
                <button
                  type="button"
                  onClick={handleSaveBookOfflineInReader}
                  disabled={savingToVault || !isOnline}
                  data-testid="reader-save-offline-btn"
                  title={
                    isEn
                      ? 'Save encrypted copy to Local Vault for offline reading'
                      : 'Simpan salinan terenkripsi ke Brankas Lokal untuk dibaca offline'
                  }
                  className={`hidden sm:inline-flex items-center space-x-1 px-2 py-1.5 rounded-lg border border-current/15 text-[10px] font-semibold transition-colors cursor-pointer disabled:opacity-50 ${themeConfig.btnHover}`}
                >
                  {savingToVault ? (
                    <Loader2 className="w-3.5 h-3.5 animate-spin text-[#2EAF90]" />
                  ) : (
                    <Download className="w-3.5 h-3.5 text-[#2EAF90]" />
                  )}
                  <span className="hidden 2xl:inline">
                    {savingToVault
                      ? isEn
                        ? 'Saving...'
                        : 'Menyimpan...'
                      : isEn
                      ? 'Save Offline'
                      : 'Simpan Offline'}
                  </span>
                </button>
              )
            )}

            {/* Tombol Segarkan Halaman & Reset Cache Buku (Solusi Halaman Putih/Kosong) */}
            <div className="relative">
              <button
                type="button"
                onClick={() => setShowRecoveryMenu((prev) => !prev)}
                disabled={loading || refreshingCache}
                data-testid="reader-recovery-menu-btn"
                title={
                  isEn
                    ? 'Page Recovery: Refresh blank page or reset book cache'
                    : 'Pemulihan Halaman: Segarkan halaman kosong atau reset cache buku'
                }
                className={`flex items-center space-x-1 px-2 py-1.5 rounded-lg border border-current/15 text-[10px] font-semibold transition-colors cursor-pointer ${
                  showRecoveryMenu || refreshingCache ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <RefreshCw className={`w-3.5 h-3.5 ${refreshingCache ? 'animate-spin text-[#2EAF90]' : ''}`} />
                <span className="hidden 2xl:inline">{isEn ? 'Refresh' : 'Segarkan'}</span>
              </button>

              {showRecoveryMenu && (
                <div
                  data-testid="reader-recovery-dropdown"
                  className="absolute right-0 mt-2 w-64 rounded-xl bg-neutral-900 border border-[#2EAF90]/30 shadow-xl p-1.5 text-neutral-100 z-50 space-y-1"
                >
                  <div className="px-2.5 py-1 text-[10px] font-bold uppercase tracking-wider text-[#2EAF90] border-b border-white/10">
                    {isEn ? 'Blank Page Recovery' : 'Solusi Halaman Kosong'}
                  </div>
                  <button
                    type="button"
                    onClick={handleRefreshCurrentPages}
                    data-testid="reader-refresh-page-btn"
                    className="w-full text-left px-2.5 py-2 rounded-lg hover:bg-white/10 text-xs flex items-start gap-2 transition-colors cursor-pointer"
                  >
                    <RefreshCw className="w-3.5 h-3.5 text-[#2EAF90] shrink-0 mt-0.5" />
                    <div>
                      <div className="font-semibold text-white">
                        {isEn ? 'Refresh Current Page' : 'Segarkan Halaman Ini'}
                      </div>
                      <div className="text-[10px] text-neutral-400 leading-snug">
                        {isEn
                          ? 'Re-render active page directly from original PDF'
                          : 'Render ulang halaman aktif langsung dari PDF asli'}
                      </div>
                    </div>
                  </button>
                  <button
                    type="button"
                    onClick={handleResetBookCache}
                    data-testid="reader-reset-book-cache-btn"
                    className="w-full text-left px-2.5 py-2 rounded-lg hover:bg-white/10 text-xs flex items-start gap-2 transition-colors cursor-pointer"
                  >
                    <RotateCw className="w-3.5 h-3.5 text-amber-400 shrink-0 mt-0.5" />
                    <div>
                      <div className="font-semibold text-amber-300">
                        {isEn ? 'Reset Book Cache' : 'Reset Cache Buku Ini'}
                      </div>
                      <div className="text-[10px] text-neutral-400 leading-snug">
                        {isEn
                          ? 'Clear all cached pages for this book in browser'
                          : 'Bersihkan seluruh cache halaman buku ini di browser'}
                      </div>
                    </div>
                  </button>
                  {viewMode !== 'standard' && (
                    <button
                      type="button"
                      onClick={() => {
                        setViewMode('standard');
                        setShowRecoveryMenu(false);
                      }}
                      className="w-full text-left px-2.5 py-2 rounded-lg hover:bg-white/10 text-xs flex items-start gap-2 transition-colors cursor-pointer border-t border-white/10 pt-2"
                    >
                      <FileText className="w-3.5 h-3.5 text-emerald-400 shrink-0 mt-0.5" />
                      <div>
                        <div className="font-semibold text-emerald-300">
                          {isEn ? 'Open in Standard PDF Mode' : 'Gunakan Mode PDF Standar'}
                        </div>
                        <div className="text-[10px] text-neutral-400 leading-snug">
                          {isEn
                            ? 'Use native scroll viewer for heavy scanned e-books'
                            : 'Gunakan penampil PDF standar untuk e-book scan berat'}
                        </div>
                      </div>
                    </button>
                  )}
                </div>
              )}
            </div>

            {/* Active Reading Session Timer Card */}
            <div
              data-testid="reader-timer-card"
              className={`flex items-center space-x-1.5 px-2.5 sm:px-3 py-1 rounded-lg font-mono tabular-nums text-[11px] sm:text-xs transition-colors duration-200 shrink-0 ${themeConfig.timerCard}`}
              title={isEn ? 'Active reading session time (Resets on exit)' : 'Waktu sesi baca aktif (Reset saat keluar)'}
            >
              <Clock className={`w-3.5 h-3.5 shrink-0 ${themeConfig.timerIcon}`} />
              <span className={`tracking-wider ${themeConfig.timerText}`}>
                {formatTimerDisplay(readingTimerSeconds)}
              </span>
            </div>

            {/* Pengingat Istirahat Mata 20-20-20 (Desktop/Tablet) */}
            <div className="relative hidden md:block">
              <button
                type="button"
                onClick={() => {
                  setShowRecoveryMenu(false);
                  setShowEyeRestMenu(prev => !prev);
                }}
                data-testid="reader-eye-rest-menu-btn"
                title={
                  eyeRestPref.enabled
                    ? isEn
                      ? `Eye Rest Reminder 20-20-20 active (every ${eyeRestPref.intervalMinutes}m · next in ${formatCountdownSeconds(eyeRestRemainingSeconds)})`
                      : `Pengingat Istirahat Mata 20-20-20 aktif (setiap ${eyeRestPref.intervalMinutes}m · berikutnya ${formatCountdownSeconds(eyeRestRemainingSeconds)})`
                    : isEn
                    ? 'Eye Rest Reminder 20-20-20 (Off)'
                    : 'Pengingat Istirahat Mata 20-20-20 (Nonaktif)'
                }
                className={`flex items-center space-x-1 px-2 py-1.5 rounded-lg border border-current/15 text-[10px] font-semibold transition-colors cursor-pointer ${
                  showEyeRestMenu
                    ? themeConfig.btnActive
                    : eyeRestPref.enabled
                    ? 'text-[#2EAF90] bg-[#166554]/25 border-[#2EAF90]/35 hover:bg-[#166554]/40'
                    : themeConfig.btnHover
                }`}
              >
                {eyeRestPref.enabled ? (
                  <Eye className="w-3.5 h-3.5 shrink-0" />
                ) : (
                  <EyeOff className="w-3.5 h-3.5 shrink-0 opacity-70" />
                )}
                {eyeRestPref.enabled && (
                  <span className="hidden 2xl:inline font-mono tabular-nums">
                    {formatCountdownSeconds(eyeRestRemainingSeconds)}
                  </span>
                )}
              </button>

              {showEyeRestMenu && (
                <div
                  data-testid="reader-eye-rest-dropdown"
                  className="absolute right-0 mt-2 w-64 rounded-xl bg-neutral-900 border border-[#C5A059]/35 shadow-xl p-3 text-neutral-100 z-50 space-y-3"
                >
                  <div className="flex items-center justify-between gap-2 border-b border-white/10 pb-2">
                    <div>
                      <div className="text-[11px] font-bold text-[#F5D77F]">
                        {isEn ? 'Eye Rest Reminder (20-20-20)' : 'Istirahat Mata (20-20-20)'}
                      </div>
                      <div className="text-[10px] text-neutral-400">
                        {eyeRestPref.enabled
                          ? isEn
                            ? `Next break in ${formatCountdownSeconds(eyeRestRemainingSeconds)}`
                            : `Istirahat berikutnya ${formatCountdownSeconds(eyeRestRemainingSeconds)}`
                          : isEn
                          ? 'Currently turned off'
                          : 'Sedang dinonaktifkan'}
                      </div>
                    </div>
                    <button
                      type="button"
                      role="switch"
                      aria-checked={eyeRestPref.enabled}
                      onClick={() =>
                        handleUpdateEyeRestPref({
                          enabled: !eyeRestPref.enabled,
                          intervalMinutes: eyeRestPref.intervalMinutes
                        })
                      }
                      className={`px-2.5 py-1 rounded-md text-[10px] font-bold transition-colors cursor-pointer ${
                        eyeRestPref.enabled
                          ? 'bg-[#2EAF90] text-[#0D2B22]'
                          : 'bg-white/10 text-neutral-300 hover:bg-white/15'
                      }`}
                    >
                      {eyeRestPref.enabled ? (isEn ? 'ON' : 'AKTIF') : (isEn ? 'OFF' : 'MATI')}
                    </button>
                  </div>

                  <div className="space-y-1.5">
                    <div className="text-[10px] font-semibold uppercase tracking-wider text-neutral-400">
                      {isEn ? 'Reminder Interval' : 'Interval Pengingat'}
                    </div>
                    <div className="grid grid-cols-3 gap-1.5">
                      {EYE_REST_INTERVAL_OPTIONS_MINUTES.map((minutes) => {
                        const selected = eyeRestPref.intervalMinutes === minutes;
                        return (
                          <button
                            key={minutes}
                            type="button"
                            onClick={() =>
                              handleUpdateEyeRestPref({
                                enabled: true,
                                intervalMinutes: minutes as EyeRestIntervalMinutes
                              })
                            }
                            className={`px-2 py-1.5 rounded-lg text-[11px] font-semibold border transition-colors cursor-pointer ${
                              selected
                                ? 'bg-[#163F31] border-[#C5A059] text-[#F5D77F]'
                                : 'bg-white/5 border-white/10 text-neutral-300 hover:bg-white/10'
                            }`}
                          >
                            {minutes} {isEn ? 'min' : 'mnt'}
                          </button>
                        );
                      })}
                    </div>
                  </div>

                  <button
                    type="button"
                    onClick={handleStartEyeRestBreak}
                    className="w-full py-2 px-3 rounded-lg bg-[#163F31] hover:bg-[#1F5442] border border-[#2EAF90]/40 text-xs font-semibold text-white transition-colors cursor-pointer"
                  >
                    {isEn ? 'Take 20s Eye Break Now' : 'Mulai Istirahat 20 Detik Sekarang'}
                  </button>
                </div>
              )}
            </div>

            {/* Audio Effect Toggle (Desktop/Tablet) */}
            <button
              onClick={() => setSoundEnabled(prev => !prev)}
              title={soundEnabled ? (isEn ? 'Page Flip Sound On [Press S]' : 'Suara Desiran Kertas Aktif [Tekan S]') : (isEn ? 'Page Flip Sound Muted [Press S]' : 'Suara Desiran Kertas Senyap [Tekan S]')}
              className={`hidden md:flex p-1.5 rounded-lg border border-current/10 transition-colors cursor-pointer ${
                soundEnabled ? 'text-[#2EAF90] bg-[#166554]' : themeConfig.btnHover
              }`}
            >
              {soundEnabled ? <Volume2 className="w-4 h-4" /> : <VolumeX className="w-4 h-4" />}
            </button>

            {/* Theme Selector (Desktop/Tablet) */}
            <div className="hidden md:flex items-center bg-black/10 p-0.5 rounded-lg border border-current/10">
              <button
                onClick={() => setTheme('sepia')}
                title={isEn ? 'Classic Sepia Paper' : 'Kertas Klasik Sepia'}
                className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-colors cursor-pointer ${
                  theme === 'sepia' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                Sepia
              </button>
              <button
                onClick={() => setTheme('light')}
                title={isEn ? 'Bright White Paper' : 'Kertas Putih Terang'}
                className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-colors cursor-pointer ${
                  theme === 'light' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                {isEn ? 'Light' : 'Terang'}
              </button>
              <button
                onClick={() => setTheme('dark')}
                title={isEn ? 'Dark Night Paper' : 'Kertas Malam Gelap'}
                className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-colors cursor-pointer ${
                  theme === 'dark' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                {isEn ? 'Dark' : 'Gelap'}
              </button>
            </div>

            {/* Alat Navigasi Naskah: Daftar Isi, Cari Kata, & Bookmark (Desktop/Tablet) */}
            <div className="hidden md:flex items-center bg-black/10 p-0.5 rounded-lg border border-current/10">
              <button
                type="button"
                onClick={() => openNavigationTab('toc')}
                title={isEn ? 'Table of Contents [Press T]' : 'Daftar Isi Naskah [Tekan T]'}
                aria-label={isEn ? 'Open Table of Contents' : 'Buka Daftar Isi'}
                className={`p-1.5 rounded-md transition-colors cursor-pointer ${
                  navDrawerOpen && navTab === 'toc' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <ListTree className="w-3.5 h-3.5" />
              </button>
              <button
                type="button"
                onClick={() => openNavigationTab('search')}
                title={isEn ? 'Search Inside Book [Ctrl+F or /]' : 'Cari Kata di Dalam Naskah [Ctrl+F atau /]'}
                aria-label={isEn ? 'Search Inside Book' : 'Cari Kata di Dalam Naskah'}
                className={`p-1.5 rounded-md transition-colors cursor-pointer ${
                  navDrawerOpen && navTab === 'search' ? themeConfig.btnActive : themeConfig.btnHover
                }`}
              >
                <Search className="w-3.5 h-3.5" />
              </button>
              <button
                type="button"
                onClick={() => openNavigationTab('bookmarks')}
                title={isEn ? 'Page Bookmarks [Press B]' : 'Bookmark Multi-Halaman [Tekan B]'}
                aria-label={isEn ? 'Open Page Bookmarks' : 'Buka Bookmark Halaman'}
                className={`px-1.5 py-1 rounded-md text-[10px] font-mono tabular-nums font-bold flex items-center gap-1 transition-colors cursor-pointer ${
                  navDrawerOpen && navTab === 'bookmarks'
                    ? themeConfig.btnActive
                    : isCurrentSpreadBookmarked
                    ? 'text-[#F5D77F] bg-[#166554]/50'
                    : themeConfig.btnHover
                }`}
              >
                <Bookmark
                  className={`w-3.5 h-3.5 ${isCurrentSpreadBookmarked ? 'fill-current text-[#F5D77F]' : ''}`}
                />
                {bookmarks.length > 0 && <span>{bookmarks.length}</span>}
              </button>
            </div>

            {/* Tombol Kutip Naskah Akademik (Desktop/Tablet) */}
            <button
              onClick={() => setShowCitationModal(true)}
              data-testid="reader-citation-btn"
              className={`hidden md:flex p-1.5 rounded-lg transition-colors cursor-pointer ${themeConfig.btnHover} items-center space-x-1`}
              title={isEn ? 'Cite this page (APA, Chicago, MLA, Turats, BibTeX)' : 'Kutip naskah ilmiah / salin sitasi halaman ini (APA, Chicago, MLA, Turats, BibTeX)'}
            >
              <Quote className="w-4 h-4 text-[#2EAF90]" />
              <span className="hidden 2xl:inline text-[11px] font-semibold text-[#2EAF90]">{isEn ? 'Cite' : 'Kutip'}</span>
            </button>

            {/* Mode Fokus Bebas Gangguan (Desktop/Tablet) */}
            <button
              type="button"
              onClick={handleToggleFocusMode}
              data-testid="reader-focus-mode-btn"
              className={`hidden sm:flex items-center space-x-1 px-2 py-1.5 rounded-lg border border-current/15 text-[10px] font-semibold transition-colors cursor-pointer ${
                focusMode ? themeConfig.btnActive : themeConfig.btnHover
              }`}
              title={isEn ? 'Focus Mode (Hide toolbars) [Press Z]' : 'Mode Fokus (Sembunyikan toolbar) [Tekan Z]'}
            >
              <Focus className="w-3.5 h-3.5 text-[#C5A059]" />
              <span className="hidden 2xl:inline">{isEn ? 'Focus' : 'Fokus'}</span>
            </button>

            {/* Panduan Pintasan Keyboard (?) */}
            <button
              type="button"
              onClick={() => setShowShortcutsModal(prev => !prev)}
              data-testid="reader-shortcuts-btn"
              className={`hidden md:flex p-1.5 rounded-lg transition-colors cursor-pointer ${
                showShortcutsModal ? themeConfig.btnActive : themeConfig.btnHover
              }`}
              title={isEn ? 'Keyboard Shortcuts [Press ?]' : 'Pintasan Keyboard [Tekan ?]'}
              aria-label={isEn ? 'Keyboard Shortcuts' : 'Pintasan Keyboard'}
            >
              <Keyboard className="w-4 h-4" />
            </button>

            {/* Fullscreen Toggle (Desktop/Tablet) */}
            <button
              onClick={toggleFullscreen}
              className={`hidden sm:flex p-1.5 sm:p-2 rounded-lg transition-colors cursor-pointer ${themeConfig.btnHover}`}
              title={isFullscreen ? (isEn ? 'Exit Fullscreen [Press F]' : 'Keluar Layar Penuh [Tekan F]') : (isEn ? 'Fullscreen [Press F]' : 'Layar Penuh [Tekan F]')}
            >
              {isFullscreen ? <Minimize className="w-4 h-4" /> : <Maximize className="w-4 h-4" />}
            </button>

            {/* Tombol Tutup (X) — Selalu Terlihat Jelas di Mobile, Tablet, & Desktop */}
            <button
              type="button"
              onClick={onClose}
              data-testid="reader-close-btn"
              aria-label={isEn ? 'Close Reader' : 'Tutup Pembaca'}
              className="flex items-center space-x-1 px-2.5 py-1.5 sm:p-2 rounded-lg bg-red-500/15 hover:bg-red-500/25 border border-red-500/35 text-red-500 dark:text-red-400 hover:text-red-600 transition-colors shrink-0 cursor-pointer"
              title={isEn ? 'Close Reader [Esc]' : 'Tutup Pembaca [Esc]'}
            >
              <X className="w-4 h-4 sm:w-5 sm:h-5 stroke-[2.5]" />
              <span className="text-[11px] font-bold sm:hidden">{isEn ? 'Close' : 'Tutup'}</span>
            </button>
          </div>
        </div>

        {/* Baris Kontrol Ringkas Khusus Mobile (< 768px) — swipeable horizontal agar tidak terpotong di layar sempit Android/Web */}
        <div className="md:hidden px-2.5 py-1.5 border-t border-current/10 flex items-center justify-between gap-2 text-[10px] overflow-x-auto [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
          {/* Mode Flipbook vs Tunggal vs PDF Standar */}
          <div className="flex items-center bg-black/10 p-0.5 rounded-lg border border-current/10 shrink-0">
            <button
              type="button"
              onClick={() => setViewMode('flipbook')}
              className={`px-1.5 py-0.5 rounded-md font-semibold flex items-center gap-1 transition-all cursor-pointer ${
                viewMode === 'flipbook' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              <BookText className="w-3 h-3" />
              <span>Flipbook</span>
            </button>
            <button
              type="button"
              onClick={() => setViewMode('single')}
              className={`px-1.5 py-0.5 rounded-md font-semibold flex items-center gap-1 transition-all cursor-pointer ${
                viewMode === 'single' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              <Square className="w-3 h-3" />
              <span>{isEn ? 'Single' : 'Tunggal'}</span>
            </button>
            <button
              type="button"
              onClick={() => setViewMode('standard')}
              className={`px-1.5 py-0.5 rounded-md font-semibold flex items-center gap-1 transition-all cursor-pointer ${
                viewMode === 'standard' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              <FileText className="w-3 h-3" />
              <span>PDF</span>
            </button>
          </div>

          {/* Pilihan Tema Sepia / Terang / Gelap */}
          <div className="flex items-center bg-black/15 p-0.5 rounded-lg border border-current/10 shrink-0">
            <button
              type="button"
              onClick={() => setTheme('sepia')}
              className={`px-2 py-0.5 rounded-md font-semibold transition-all cursor-pointer ${
                theme === 'sepia' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              Sepia
            </button>
            <button
              type="button"
              onClick={() => setTheme('light')}
              className={`px-2 py-0.5 rounded-md font-semibold transition-all cursor-pointer ${
                theme === 'light' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              {isEn ? 'Light' : 'Terang'}
            </button>
            <button
              type="button"
              onClick={() => setTheme('dark')}
              className={`px-2 py-0.5 rounded-md font-semibold transition-all cursor-pointer ${
                theme === 'dark' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              {isEn ? 'Dark' : 'Gelap'}
            </button>
          </div>

          {/* Daftar Isi, Cari, Bookmark, Audio & Sitasi Mobile */}
          <div className="flex items-center space-x-1 shrink-0">
            <button
              type="button"
              onClick={() => openNavigationTab('toc')}
              aria-label={isEn ? 'Table of Contents' : 'Daftar Isi'}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                navDrawerOpen && navTab === 'toc' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
              title={isEn ? 'Table of Contents' : 'Daftar Isi'}
            >
              <ListTree className="w-3.5 h-3.5" />
            </button>
            <button
              type="button"
              onClick={() => openNavigationTab('search')}
              aria-label={isEn ? 'Search Inside Book' : 'Cari Kata'}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                navDrawerOpen && navTab === 'search' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
              title={isEn ? 'Search Inside Book' : 'Cari Kata dalam Naskah'}
            >
              <Search className="w-3.5 h-3.5" />
            </button>
            <button
              type="button"
              onClick={() => openNavigationTab('bookmarks')}
              aria-label={isEn ? 'Page Bookmarks' : 'Bookmark Halaman'}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                navDrawerOpen && navTab === 'bookmarks'
                  ? themeConfig.btnActive
                  : isCurrentSpreadBookmarked
                  ? 'text-[#F5D77F] bg-[#166554]/50'
                  : themeConfig.btnHover
              }`}
              title={isEn ? 'Page Bookmarks' : 'Bookmark Halaman'}
            >
              <Bookmark className={`w-3.5 h-3.5 ${isCurrentSpreadBookmarked ? 'fill-current text-[#F5D77F]' : ''}`} />
            </button>
            <button
              type="button"
              onClick={() => setSoundEnabled(prev => !prev)}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                soundEnabled ? 'text-[#2EAF90] bg-[#166554]' : themeConfig.btnHover
              }`}
              title={isEn ? 'Page Flip Sound' : 'Suara Lembaran'}
            >
              {soundEnabled ? <Volume2 className="w-3.5 h-3.5" /> : <VolumeX className="w-3.5 h-3.5" />}
            </button>
            <button
              type="button"
              onClick={() => {
                setShowEyeRestReminder(true);
                setEyeRestBreakRemaining(0);
              }}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                eyeRestPref.enabled ? 'text-[#2EAF90] bg-[#166554]/30' : themeConfig.btnHover
              }`}
              title={isEn ? 'Eye Rest 20-20-20 Settings & Break' : 'Pengaturan & Istirahat Mata 20-20-20'}
              aria-label={isEn ? 'Eye Rest 20-20-20' : 'Istirahat Mata 20-20-20'}
            >
              {eyeRestPref.enabled ? <Eye className="w-3.5 h-3.5" /> : <EyeOff className="w-3.5 h-3.5 opacity-70" />}
            </button>
            <button
              type="button"
              onClick={handleToggleFocusMode}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${
                focusMode ? themeConfig.btnActive : themeConfig.btnHover
              }`}
              title={isEn ? 'Focus Mode' : 'Mode Fokus'}
              aria-label={isEn ? 'Focus Mode' : 'Mode Fokus'}
            >
              <Focus className="w-3.5 h-3.5 text-[#C5A059]" />
            </button>
            <button
              type="button"
              onClick={() => setShowCitationModal(true)}
              className={`p-1 rounded-lg border border-current/10 cursor-pointer ${themeConfig.btnHover}`}
              title={isEn ? 'Cite Book' : 'Kutip Naskah'}
            >
              <Quote className="w-3.5 h-3.5 text-[#2EAF90]" />
            </button>
          </div>
        </div>
      </header>

      {/* Banner Konfirmasi Segarkan Halaman / Reset Cache Buku */}
      {cacheFeedbackMessage && (
        <div
          data-testid="reader-cache-feedback-banner"
          className="bg-[#0D3222] border-b border-[#2EAF90]/35 px-4 py-1.5 flex items-center justify-between text-emerald-100 text-xs shrink-0 z-30"
        >
          <div className="flex items-center space-x-2">
            <RefreshCw className="w-3.5 h-3.5 text-[#2EAF90] shrink-0" />
            <span>{cacheFeedbackMessage}</span>
          </div>
          <button
            type="button"
            onClick={() => setCacheFeedbackMessage(null)}
            className="text-emerald-300 hover:text-white p-0.5 cursor-pointer transition-colors"
          >
            <X className="w-3.5 h-3.5" />
          </button>
        </div>
      )}

      {/* Offline Status Alert Banner */}
      {!isOnline && (
        <div className="bg-amber-950 border-b border-amber-600/40 px-4 py-2 flex items-center justify-between text-amber-100 text-xs shrink-0 z-30">
          <div className="flex items-center space-x-2">
            <WifiOff className="w-4 h-4 text-amber-400 shrink-0" />
            <span>
              {isEn
                ? 'Internet connection lost. Currently open pages remain safely stored in memory.'
                : 'Koneksi internet terputus. Naskah yang sedang dibaca tetap aman tersimpan di memori layar.'}
            </span>
          </div>
          <button 
            onClick={() => {
              if (navigator.onLine) {
                setIsOnline(true);
                if (errorMessage) loadPdfDocument();
              }
            }}
            className="px-2.5 py-1 rounded-lg bg-amber-800 hover:bg-amber-700 text-[11px] font-semibold text-white flex items-center space-x-1 transition-colors cursor-pointer"
          >
            <RefreshCw className="w-3 h-3" />
            <span>{isEn ? 'Check Network' : 'Periksa Jaringan'}</span>
          </button>
        </div>
      )}

      {/* Banner Lanjutkan Membaca (Resume Reading Memory) */}
      {resumePrompt && !loading && (
        <div 
          data-testid="resume-reading-banner"
          className="bg-[#0D3222] border-b border-[#2EAF90]/30 px-4 py-2 flex flex-wrap items-center justify-between text-white text-xs shrink-0 z-30"
        >
          <div className="flex items-center space-x-2">
            <div className="w-6 h-6 rounded-lg bg-[#2EAF90]/15 border border-[#2EAF90]/35 flex items-center justify-center text-[#2EAF90] shrink-0">
              <BookmarkCheck className="w-3.5 h-3.5" />
            </div>
            <div className="tabular-nums">
              <span className="font-bold text-[#2EAF90]">{isEn ? 'Resume Reading:' : 'Lanjutkan Membaca:'}</span>
              <span className="text-neutral-200 ml-1.5 hidden sm:inline">
                {isEn ? (
                  <>Previous session saved at <strong>Page {resumePrompt.page}</strong> ({resumePrompt.progressPercent}% read).</>
                ) : (
                  <>Sesi sebelumnya tersimpan di <strong>Halaman {resumePrompt.page}</strong> ({resumePrompt.progressPercent}% naskah).</>
                )}
              </span>
              <span className="text-neutral-200 ml-1 sm:hidden">
                {isEn ? `P. ${resumePrompt.page} (${resumePrompt.progressPercent}%)` : `Hal. ${resumePrompt.page} (${resumePrompt.progressPercent}%)`}
              </span>
            </div>
          </div>
          <div className="flex items-center space-x-2 mt-1 sm:mt-0">
            <button
              onClick={() => {
                hasUserInteractedRef.current = true;
                triggerPageFlip('next', resumePrompt.page);
                setResumePrompt(null);
              }}
              data-testid="resume-reading-jump-btn"
              className="px-3 py-1 rounded-lg bg-[#2EAF90] hover:bg-[#38C5A3] text-[#0D3222] text-[11px] font-bold flex items-center space-x-1 transition-colors cursor-pointer tabular-nums"
            >
              <span>{isEn ? `Jump to P. ${resumePrompt.page}` : `Lompat ke Hal. ${resumePrompt.page}`}</span>
            </button>
            <button
              onClick={() => {
                hasUserInteractedRef.current = true;
                lastRecordedPageRef.current = Math.max(
                  lastRecordedPageRef.current,
                  resumePrompt.page,
                  readingStreakService.getBookHighestPage(book.id, userId)
                );
                readingProgressService.saveProgress(
                  book.id,
                  1,
                  totalPages,
                  userId,
                  book.title,
                  book.ddc_number || undefined,
                  book.cover_path || null,
                  book.author || null
                );
                setResumePrompt(null);
              }}
              data-testid="resume-reading-start-btn"
              className="px-2 py-1 rounded-lg bg-white/10 hover:bg-white/20 text-neutral-200 text-[11px] transition-colors cursor-pointer"
            >
              {isEn ? 'Start Over' : 'Awal'}
            </button>
            <button
              onClick={() => {
                hasUserInteractedRef.current = false;
                setResumePrompt(null);
              }}
              className="p-1 rounded-md text-neutral-400 hover:text-white transition-colors cursor-pointer"
              title={isEn ? 'Dismiss notice' : 'Tutup pemberitahuan'}
            >
              <X className="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      )}

      {/* Progress Bar Baca */}
      <div className="w-full bg-black/30 h-1 relative shrink-0">
        <div 
          className="bg-[#2EAF90] h-1 transition-all duration-300" 
          style={{ width: `${progressPercentage}%` }} 
        />
      </div>

      {/* 2. Panggung Flipbook HTML5 Interaktif (Tanpa Bingkai Hijau Tebal — Sesuai Referensi Buku Asli) */}
      <div 
        ref={bookStageRef}
        onClick={() => {
          if (showRecoveryMenu) setShowRecoveryMenu(false);
          if (showEyeRestMenu) setShowEyeRestMenu(false);
        }}
        className={`flex-1 min-h-0 overflow-hidden p-1.5 sm:p-4 lg:p-6 flex items-center justify-center relative ${themeConfig.stageBg}`}
        style={{ perspective: '2200px' }}
      >
        {/* Indikator halus ketika halaman baru sedang di-decode dari PDF besar */}
        {!loading && (rendering || refreshingCache) && viewMode !== 'standard' && (
          <div className="absolute top-3 left-1/2 -translate-x-1/2 z-30 px-3 py-1 rounded-lg bg-neutral-900/90 border border-[#2EAF90]/30 text-neutral-100 text-[11px] font-medium flex items-center gap-2 shadow-sm pointer-events-none tabular-nums">
            <Loader2 className="w-3.5 h-3.5 animate-spin text-[#2EAF90]" />
            <span>
              {refreshingCache
                ? (isEn ? 'Refreshing page from original PDF...' : 'Menyegarkan halaman dari PDF asli...')
                : (isEn ? `Rendering page ${currentPage}...` : `Memuat halaman ${currentPage}...`)}
            </span>
          </div>
        )}

        {/* Loading Spinner */}
        {loading && (
          <div className="absolute inset-0 flex items-center justify-center bg-black/65 z-30">
            <div className="flex flex-col items-center justify-center space-y-3 p-8 rounded-2xl bg-neutral-900 border border-[#2EAF90]/25 shadow-xl">
              <Loader2 className="w-8 h-8 animate-spin text-[#2EAF90]" />
              <p className="text-xs font-medium text-neutral-200">
                {isEn ? 'Opening digital manuscript...' : 'Membuka naskah digital Maktabah Elektronik...'}
              </p>
            </div>
          </div>
        )}

        {/* Error Notification */}
        {errorMessage && (
          <div className="max-w-md p-6 rounded-2xl bg-neutral-900 border border-red-800/50 shadow-xl text-center space-y-4 z-30">
            <div className="w-12 h-12 rounded-xl bg-red-950/80 border border-red-800/40 flex items-center justify-center mx-auto text-red-400">
              <AlertCircle className="w-6 h-6" />
            </div>
            <h3 className="text-sm font-bold text-red-200">{isEn ? 'Failed to Open Manuscript' : 'Gagal Membuka Naskah'}</h3>
            <p className="text-xs text-neutral-400 leading-relaxed">
              {errorMessage}
            </p>
            <div className="flex justify-center space-x-3 pt-2">
              <button
                onClick={loadPdfDocument}
                className="px-4 py-2 rounded-lg bg-[#166554] border border-[#2EAF90]/35 text-[#2EAF90] text-xs font-semibold flex items-center space-x-1.5 hover:bg-[#0D3222] transition-colors cursor-pointer"
              >
                <RotateCw className="w-3.5 h-3.5" />
                <span>{isEn ? 'Retry' : 'Coba Lagi'}</span>
              </button>
              <button
                onClick={onClose}
                className="px-4 py-2 rounded-lg border border-neutral-700 text-xs font-semibold text-neutral-300 hover:bg-neutral-800 transition-colors cursor-pointer"
              >
                {isEn ? 'Close' : 'Tutup'}
              </button>
            </div>
          </div>
        )}

        {/* ========================================================================= */}
        {/* MODE 1: FLIPBOOK 3D REALISTIS (Tanpa Pembatas Hijau Tebal)                */}
        {/* ========================================================================= */}
        {!loading && !errorMessage && viewMode === 'flipbook' && (
          <div 
            className="relative flex items-center justify-center max-w-full max-h-full gpu-smooth"
            style={{ transformStyle: 'preserve-3d' }}
          >
            {isCoverSpread ? (
              /* ---- SAMPUL DEPAN (HALAMAN 1): Tampil Berdiri Sendiri di Tengah Sesuai Referensi 1 ---- */
              <div
                onClick={() => {
                  if (textZoom > 1.0 || panDragRef.current.moved || Date.now() < pinchCooldownUntilRef.current) return;
                  handleNextPage();
                }}
                title={textZoom > 1.0 ? (isEn ? 'Drag to pan zoomed text' : 'Geser untuk membaca teks yang diperbesar') : (isEn ? 'Click to open book page' : 'Klik untuk membuka halaman buku')}
                className={`relative flex items-stretch select-none animate-slide-smooth ${
                  textZoom > 1.0 ? (isPanning ? 'cursor-grabbing' : 'cursor-grab') : 'cursor-pointer group'
                }`}
                style={{
                  boxShadow: '0 24px 60px -12px rgba(0, 0, 0, 0.7), 0 4px 16px rgba(0, 0, 0, 0.35)',
                }}
              >
                {/* Kertas Sampul Depan (Ukuran & Bentuk Frame Tetap Konstan Saat Zoom In/Out & Pinch) */}
                <div
                  ref={zoomViewportRef}
                  onPointerDown={handleZoomPointerDown}
                  onPointerMove={handleZoomPointerMove}
                  onPointerUp={handleZoomPointerEnd}
                  onPointerCancel={handleZoomPointerEnd}
                  onTouchStart={handleViewportTouchStart}
                  onTouchMove={handleViewportTouchMove}
                  onTouchEnd={handleViewportTouchEnd}
                  onTouchCancel={handleViewportTouchEnd}
                  onWheel={handleZoomWheel}
                  className={`relative shrink-0 ${themeConfig.pageBg} overflow-hidden`}
                  style={{
                    width: `${fitPageWidth}px`,
                    height: `${fitPageHeight}px`,
                    touchAction: 'none',
                  }}
                >
                  <div className="relative w-full h-full" style={zoomLayerStyle}>
                    <canvas
                      ref={canvasRightRef}
                      className="block bg-white"
                      style={{
                        backgroundColor: '#ffffff',
                        filter: themeConfig.pageFilter,
                      }}
                    />
                    {/* Lipatan Engsel Sampul Kiri Halus */}
                    <div
                      className="absolute inset-y-0 left-0 w-3 sm:w-4 pointer-events-none"
                      style={{
                        background: 'linear-gradient(to right, rgba(0,0,0,0.16) 0%, rgba(255,255,255,0.28) 35%, rgba(0,0,0,0.05) 70%, transparent 100%)',
                      }}
                    />
                  </div>
                </div>

                {/* Ketebalan Tumpukan Kertas Samping Kanan (3D Page Block Edge) */}
                <div
                  className="w-1.5 sm:w-2.5 shrink-0 rounded-r-[2px]"
                  style={{
                    background: 'repeating-linear-gradient(to right, #f5f5f4 0px, #ffffff 1px, #d6d3d1 2px, #e7e5e4 3px)',
                    boxShadow: 'inset 1px 0 2px rgba(0,0,0,0.18), 2px 0 6px rgba(0,0,0,0.35)',
                  }}
                />

                {/* Daun Lembar Animasi Balik Halaman 3D saat membuka sampul */}
                {isFlipping && flipDirection === 'next' && (
                  <div
                    className="absolute inset-0 pointer-events-none z-30 origin-left animate-page-flip-next"
                    style={{
                      background: theme === 'sepia' ? '#FAF4E4' : '#FFFFFF',
                      boxShadow: '-12px 0 32px rgba(0,0,0,0.4)',
                    }}
                  />
                )}
              </div>
            ) : (
              /* ---- BENTANGAN DUA HALAMAN TERBUKA (HALAMAN 2-3 DST.): Sesuai Referensi 2 ---- */
              <div
                className="relative flex items-stretch max-w-full select-none animate-slide-smooth"
                style={{
                  transformStyle: 'preserve-3d',
                  boxShadow: '0 26px 65px -12px rgba(0, 0, 0, 0.72), 0 4px 18px rgba(0, 0, 0, 0.4)',
                }}
              >
                {/* Ketebalan Tumpukan Kertas Samping Kiri */}
                <div
                  className="w-1 sm:w-2 shrink-0 rounded-l-[2px]"
                  style={{
                    background: 'repeating-linear-gradient(to left, #f5f5f4 0px, #ffffff 1px, #d6d3d1 2px, #e7e5e4 3px)',
                    boxShadow: 'inset -1px 0 2px rgba(0,0,0,0.18), -2px 0 6px rgba(0,0,0,0.35)',
                  }}
                />

                {/* Bentangan Kertas Kiri & Kanan Menyatu (Ukuran & Bentuk Frame Tetap Konstan Saat Zoom In/Out & Pinch) */}
                <div
                  ref={zoomViewportRef}
                  onPointerDown={handleZoomPointerDown}
                  onPointerMove={handleZoomPointerMove}
                  onPointerUp={handleZoomPointerEnd}
                  onPointerCancel={handleZoomPointerEnd}
                  onTouchStart={handleViewportTouchStart}
                  onTouchMove={handleViewportTouchMove}
                  onTouchEnd={handleViewportTouchEnd}
                  onTouchCancel={handleViewportTouchEnd}
                  onWheel={handleZoomWheel}
                  className={`relative shrink-0 overflow-hidden ${
                    textZoom > 1.0 ? (isPanning ? 'cursor-grabbing' : 'cursor-grab') : ''
                  }`}
                  style={{
                    transformStyle: 'preserve-3d',
                    width: `${currentSpread.rightPage ? fitPageWidth * 2 + 1 : fitPageWidth}px`,
                    height: `${fitPageHeight}px`,
                    touchAction: 'none',
                  }}
                >
                  <div className="relative flex items-stretch w-full h-full" style={zoomLayerStyle}>
                    {/* ----------------- HALAMAN KIRI ----------------- */}
                    <div
                      onClick={() => {
                        if (textZoom > 1.0 || panDragRef.current.moved || Date.now() < pinchCooldownUntilRef.current) return;
                        handlePrevPage();
                      }}
                      title={textZoom > 1.0 ? (isEn ? 'Drag to pan zoomed text' : 'Geser untuk membaca teks yang diperbesar') : (isEn ? 'Click to turn to previous page' : 'Klik untuk membalik ke halaman sebelumnya')}
                      className={`relative flex flex-col items-center justify-center shrink-0 ${
                        textZoom > 1.0 ? '' : 'cursor-pointer group'
                      } ${themeConfig.pageBg}`}
                      style={{ width: `${fitPageWidth}px`, height: `${fitPageHeight}px` }}
                    >
                      <canvas
                        ref={canvasLeftRef}
                        className="block bg-white"
                        style={{
                          backgroundColor: '#ffffff',
                          filter: themeConfig.pageFilter,
                        }}
                      />

                      {/* Bayangan Sudut Kiri Atas & Lipatan Tengah Kiri (Sesuai Referensi 2) */}
                      <div
                        className="absolute inset-0 pointer-events-none"
                        style={{
                          background:
                            'radial-gradient(circle at top left, rgba(0,0,0,0.10) 0%, transparent 32%), linear-gradient(to left, rgba(0,0,0,0.20) 0%, rgba(0,0,0,0.07) 8%, rgba(0,0,0,0.015) 20%, transparent 45%)',
                        }}
                      />
                    </div>

                    {/* ----------------- GARIS LIPATAN TENGAH KERTAS HALUS (REALISTIC PAPER CREASE) ----------------- */}
                    {currentSpread.rightPage && (
                      <div
                        className="w-[1px] shrink-0 z-10 pointer-events-none"
                        style={{
                          background: 'rgba(0, 0, 0, 0.22)',
                          boxShadow: '0 0 12px 1px rgba(0, 0, 0, 0.28)',
                        }}
                      />
                    )}

                    {/* ----------------- HALAMAN KANAN ----------------- */}
                    <div
                      onClick={() => {
                        if (textZoom > 1.0 || panDragRef.current.moved || Date.now() < pinchCooldownUntilRef.current) return;
                        handleNextPage();
                      }}
                      title={textZoom > 1.0 ? (isEn ? 'Drag to pan zoomed text' : 'Geser untuk membaca teks yang diperbesar') : (isEn ? 'Click to turn to next page' : 'Klik untuk membalik ke halaman berikutnya')}
                      className={`relative flex flex-col items-center justify-center shrink-0 ${
                        textZoom > 1.0 ? '' : 'cursor-pointer group'
                      } ${themeConfig.pageBg} ${currentSpread.rightPage ? '' : 'hidden'}`}
                      style={{ width: `${fitPageWidth}px`, height: `${fitPageHeight}px` }}
                    >
                      <canvas
                        ref={canvasRightRef}
                        className="block bg-white"
                        style={{
                          backgroundColor: '#ffffff',
                          filter: themeConfig.pageFilter,
                        }}
                      />

                      {/* Bayangan Lipatan Tengah Kanan & Highlight Kertas Melengkung (Sesuai Referensi 2) */}
                      <div
                        className="absolute inset-0 pointer-events-none"
                        style={{
                          background:
                            'linear-gradient(to right, rgba(0,0,0,0.20) 0%, rgba(0,0,0,0.06) 6%, rgba(255,255,255,0.35) 12%, rgba(0,0,0,0.01) 24%, transparent 50%)',
                        }}
                      />
                    </div>
                  </div>

                  {/* ----------------- DAUN LEMBAR ANIMASI BALIK HALAMAN 3D SMOOTH ----------------- */}
                  {isFlipping && flipDirection === 'next' && (
                    <div
                      className="absolute inset-y-0 right-0 w-1/2 pointer-events-none z-30 origin-left animate-page-flip-next"
                      style={{
                        boxShadow: '-12px 0 30px rgba(0,0,0,0.32)',
                        background: theme === 'sepia' ? '#FAF4E4' : '#FFFFFF',
                      }}
                    >
                      <div
                        className="absolute inset-0"
                        style={{
                          background: 'linear-gradient(to right, rgba(0,0,0,0.28) 0%, rgba(0,0,0,0.04) 40%, transparent 100%)',
                        }}
                      />
                    </div>
                  )}

                  {isFlipping && flipDirection === 'prev' && (
                    <div
                      className="absolute inset-y-0 left-0 w-1/2 pointer-events-none z-30 origin-right animate-page-flip-prev"
                      style={{
                        boxShadow: '12px 0 30px rgba(0,0,0,0.32)',
                        background: theme === 'sepia' ? '#FAF4E4' : '#FFFFFF',
                      }}
                    >
                      <div
                        className="absolute inset-0"
                        style={{
                          background: 'linear-gradient(to left, rgba(0,0,0,0.28) 0%, rgba(0,0,0,0.04) 40%, transparent 100%)',
                        }}
                      />
                    </div>
                  )}
                </div>

                {/* Ketebalan Tumpukan Lembaran Kertas Samping Kanan (Sesuai Referensi 2) */}
                <div
                  className="w-2 sm:w-3.5 shrink-0 rounded-r-[2px]"
                  style={{
                    background: 'repeating-linear-gradient(to right, #f5f5f4 0px, #ffffff 1.2px, #c7c4c1 2.2px, #e7e5e4 3.2px)',
                    boxShadow: 'inset 1px 0 3px rgba(0,0,0,0.22), 3px 0 8px rgba(0,0,0,0.4)',
                  }}
                />
              </div>
            )}

            {/* Tombol Panah Mengambang Kiri & Kanan di Samping Buku */}
            <button
              type="button"
              onClick={handlePrevPage}
              disabled={currentPage <= 1 || isFlipping}
              className="absolute left-1 sm:-left-11 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/65 hover:bg-[#166554] text-white border border-[#2EAF90]/35 flex items-center justify-center shadow-md disabled:opacity-20 transition-colors z-20 cursor-pointer"
              title={isEn ? 'Previous Page (Left Arrow)' : 'Balik ke Halaman Sebelumnya (Panah Kiri)'}
            >
              <ChevronLeft className="w-4 h-4 sm:w-5 sm:h-5 text-[#2EAF90]" />
            </button>

            <button
              type="button"
              onClick={handleNextPage}
              disabled={currentPage >= totalPages || isFlipping}
              className="absolute right-1 sm:-right-11 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/65 hover:bg-[#166554] text-white border border-[#2EAF90]/35 flex items-center justify-center shadow-md disabled:opacity-20 transition-colors z-20 cursor-pointer"
              title={isEn ? 'Next Page (Right Arrow)' : 'Balik ke Halaman Berikutnya (Panah Kanan)'}
            >
              <ChevronRight className="w-4 h-4 sm:w-5 sm:h-5 text-[#2EAF90]" />
            </button>
          </div>
        )}

        {/* ========================================================================= */}
        {/* MODE 2: HALAMAN TUNGGAL (Tanpa Pembatas Hijau Tebal — Sesuai Referensi 1) */}
        {/* ========================================================================= */}
        {!loading && !errorMessage && viewMode === 'single' && (
          <div className="relative flex flex-col items-center justify-center max-w-full max-h-full overflow-hidden p-1.5 sm:p-3">
            <div
              className={`relative flex items-stretch ${ flipDirection ? 'animate-slide-smooth' : '' }`}
              style={{
                boxShadow: '0 24px 60px -12px rgba(0, 0, 0, 0.7), 0 4px 16px rgba(0, 0, 0, 0.35)',
              }}
            >
              <div
                ref={zoomViewportRef}
                onPointerDown={handleZoomPointerDown}
                onPointerMove={handleZoomPointerMove}
                onPointerUp={handleZoomPointerEnd}
                onPointerCancel={handleZoomPointerEnd}
                onTouchStart={handleViewportTouchStart}
                onTouchMove={handleViewportTouchMove}
                onTouchEnd={handleViewportTouchEnd}
                onTouchCancel={handleViewportTouchEnd}
                onWheel={handleZoomWheel}
                className={`relative shrink-0 overflow-hidden ${themeConfig.pageBg} ${
                  textZoom > 1.0 ? (isPanning ? 'cursor-grabbing' : 'cursor-grab') : ''
                }`}
                style={{
                  width: `${fitPageWidth}px`,
                  height: `${fitPageHeight}px`,
                  touchAction: 'none',
                }}
              >
                <div className="relative w-full h-full" style={zoomLayerStyle}>
                  <canvas 
                    ref={canvasSingleRef} 
                    className="block bg-white" 
                    style={{
                      backgroundColor: '#ffffff',
                      filter: themeConfig.pageFilter,
                    }}
                  />
                  {/* Shading halus tepi kiri buku */}
                  <div
                    className="absolute inset-y-0 left-0 w-3 pointer-events-none"
                    style={{
                      background: 'linear-gradient(to right, rgba(0,0,0,0.14) 0%, rgba(255,255,255,0.22) 40%, transparent 100%)',
                    }}
                  />
                </div>
              </div>
              {/* Ketebalan Tumpukan Kertas Kanan */}
              <div
                className="w-1.5 sm:w-2.5 shrink-0 rounded-r-[2px]"
                style={{
                  background: 'repeating-linear-gradient(to right, #f5f5f4 0px, #ffffff 1px, #d6d3d1 2px, #e7e5e4 3px)',
                  boxShadow: 'inset 1px 0 2px rgba(0,0,0,0.18), 2px 0 6px rgba(0,0,0,0.35)',
                }}
              />
            </div>

            {/* Tombol Panah Kiri & Kanan untuk Mode Halaman Tunggal */}
            <button
              type="button"
              onClick={handlePrevPage}
              disabled={currentPage <= 1}
              className="absolute left-2 sm:left-6 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/65 hover:bg-[#166554] text-white border border-[#2EAF90]/35 flex items-center justify-center shadow-md disabled:opacity-20 transition-colors z-20 cursor-pointer"
              title={isEn ? 'Previous Page' : 'Halaman Sebelumnya'}
            >
              <ChevronLeft className="w-4 h-4 sm:w-5 sm:h-5 text-[#2EAF90]" />
            </button>
            <button
              type="button"
              onClick={handleNextPage}
              disabled={currentPage >= totalPages}
              className="absolute right-2 sm:right-6 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/65 hover:bg-[#166554] text-white border border-[#2EAF90]/35 flex items-center justify-center shadow-md disabled:opacity-20 transition-colors z-20 cursor-pointer"
              title={isEn ? 'Next Page' : 'Halaman Berikutnya'}
            >
              <ChevronRight className="w-4 h-4 sm:w-5 sm:h-5 text-[#2EAF90]" />
            </button>
          </div>
        )}

        {/* ========================================================================= */}
        {/* MODE 3: PENAMPIL PDF STANDAR (Solusi Cadangan untuk PDF Hasil Scan Berat) */}
        {/* ========================================================================= */}
        {!loading && !errorMessage && viewMode === 'standard' && (
          <div
            data-testid="reader-standard-pdf-container"
            className="w-full h-full max-w-5xl flex flex-col rounded-xl overflow-hidden border border-white/15 bg-neutral-900 shadow-xl"
          >
            <div className="px-3 py-2 bg-neutral-900 border-b border-white/10 flex items-center justify-between text-xs text-neutral-300">
              <div className="flex items-center gap-2">
                <FileText className="w-4 h-4 text-[#2EAF90]" />
                <span>
                  {isEn
                    ? 'Standard PDF Viewer Mode (Direct browser PDF rendering)'
                    : 'Mode Penampil PDF Standar (Rendering PDF langsung oleh browser)'}
                </span>
              </div>
              <button
                type="button"
                onClick={() => setViewMode('flipbook')}
                className="px-2.5 py-1 rounded-lg bg-[#166554] hover:bg-[#0D3222] text-[#2EAF90] text-[11px] font-semibold transition-colors cursor-pointer"
              >
                {isEn ? 'Back to 3D Flipbook' : 'Kembali ke Flipbook 3D'}
              </button>
            </div>
            {pdfBlobUrl ? (
              <iframe
                key={`${pdfBlobUrl}#page=${currentPage}`}
                src={`${pdfBlobUrl}#page=${currentPage}&view=FitH`}
                title={`PDF Standar: ${book.title}`}
                className="w-full flex-1 bg-white border-0"
              />
            ) : (
              <div className="flex-1 flex flex-col items-center justify-center space-y-3 p-8 text-neutral-300">
                <Loader2 className="w-7 h-7 animate-spin text-[#2EAF90]" />
                <p className="text-xs">
                  {isEn
                    ? 'Preparing authenticated PDF stream...'
                    : 'Menyiapkan dokumen PDF terautentikasi untuk penampil standar...'}
                </p>
              </div>
            )}
          </div>
        )}
      </div>

      {/* 3. Toolbar Bawah Navigasi & Zoom Lengkap (Responsif Mobile, Tablet, Desktop) */}
      <footer className={`px-3 sm:px-4 py-2 pb-safe shrink-0 ${themeConfig.toolbarBg} border-t flex items-center justify-between gap-2 z-20 transition-all duration-200 ${focusMode ? 'hidden' : immersiveUi ? 'hidden md:flex' : ''}`}>
        {/* Kontrol Zoom Fokus Teks & Segarkan Cepat */}
        <div className="flex items-center space-x-1 sm:space-x-1.5 shrink-0">
          <button
            onClick={handleZoomOut}
            disabled={textZoom <= 1.0 || viewMode === 'standard'}
            className={`p-1 sm:p-1.5 rounded-lg border border-current/15 disabled:opacity-40 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Zoom Out (-25%) [Press -]' : 'Perkecil Fokus Teks (-25%) [Tekan -]'}
          >
            <ZoomOut className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
          </button>
          
          <button
            onClick={handleResetZoom}
            disabled={viewMode === 'standard'}
            className={`px-2 sm:px-2.5 py-1 rounded-lg border border-current/15 text-[11px] sm:text-xs font-mono tabular-nums font-bold transition-colors cursor-pointer ${
              textZoom > 1.0 ? themeConfig.btnActive : themeConfig.btnHover
            }`}
            title={isEn ? 'Reset Zoom to 100% [Press 0]' : 'Kembalikan Fokus Teks ke 100% [Tekan 0]'}
          >
            {Math.round(textZoom * 100)}%
          </button>

          <button
            onClick={handleZoomIn}
            disabled={textZoom >= 3.0 || viewMode === 'standard'}
            className={`p-1 sm:p-1.5 rounded-lg border border-current/15 disabled:opacity-40 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Zoom In (+25%) [Press +]' : 'Perbesar & Fokuskan Teks (+25%) [Tekan +]'}
          >
            <ZoomIn className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
          </button>

          <button
            type="button"
            onClick={handleRefreshCurrentPages}
            disabled={loading || refreshingCache}
            data-testid="footer-refresh-page-btn"
            className={`p-1 sm:p-1.5 rounded-lg border border-current/15 disabled:opacity-40 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Refresh current page if blank' : 'Segarkan halaman ini jika tampak putih/kosong'}
          >
            <RefreshCw className={`w-3.5 h-3.5 sm:w-4 sm:h-4 ${refreshingCache ? 'animate-spin text-[#2EAF90]' : ''}`} />
          </button>
        </div>

        {/* Kontrol Navigasi Halaman Flipbook */}
        <div className="flex items-center space-x-1 sm:space-x-2">
          <button
            onClick={handleFirstPage}
            disabled={currentPage <= 1 || loading || isFlipping}
            className={`p-1 sm:p-1.5 rounded-lg border border-current/15 disabled:opacity-30 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'First Page [Home]' : 'Sampul Depan [Home]'}
          >
            <ChevronsLeft className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
          </button>

          <button
            onClick={handlePrevPage}
            disabled={currentPage <= 1 || loading || isFlipping}
            className={`px-2 sm:px-3 py-1 sm:py-1.5 rounded-lg border border-current/15 text-xs font-semibold flex items-center space-x-1 disabled:opacity-30 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Previous Page [Left Arrow]' : 'Balik Halaman Sebelumnya [Panah Kiri]'}
          >
            <ChevronLeft className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
            <span className="hidden sm:inline">{isEn ? 'Previous' : 'Sebelumnya'}</span>
          </button>

          {/* Form Lompat ke Halaman */}
          <form onSubmit={handlePageSubmit} className="flex items-center space-x-1 text-[11px] sm:text-xs font-medium tabular-nums">
            <span className="hidden xs:inline">{isEn ? 'P.' : 'Hal.'}</span>
            <input
              type="text"
              value={pageInput}
              onChange={(e) => setPageInput(e.target.value)}
              className="w-10 sm:w-12 px-1 py-0.5 sm:py-1 rounded-lg text-center font-mono tabular-nums font-bold bg-black/20 border border-current/20 text-[11px] sm:text-xs focus:outline-none focus:border-[#2EAF90]"
            />
            <span className="opacity-70 tabular-nums">/ {totalPages || '-'}</span>
          </form>

          <button
            onClick={handleNextPage}
            disabled={currentPage >= totalPages || loading || isFlipping}
            className={`px-2 sm:px-3 py-1 sm:py-1.5 rounded-lg border border-current/15 text-xs font-semibold flex items-center space-x-1 disabled:opacity-30 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Next Page [Right Arrow / Space]' : 'Balik Halaman Berikutnya [Panah Kanan / Spasi]'}
          >
            <span className="hidden sm:inline">{isEn ? 'Next' : 'Berikutnya'}</span>
            <ChevronRight className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
          </button>

          <button
            onClick={handleLastPage}
            disabled={currentPage >= totalPages || loading || isFlipping}
            className={`p-1 sm:p-1.5 rounded-lg border border-current/15 disabled:opacity-30 transition-colors cursor-pointer ${themeConfig.btnHover}`}
            title={isEn ? 'Last Page [End]' : 'Halaman Terakhir [End]'}
          >
            <ChevronsRight className="w-3.5 h-3.5 sm:w-4 sm:h-4" />
          </button>
        </div>

        {/* Indikator Posisi Baca Persentase */}
        <div className="hidden lg:flex items-center text-xs font-mono tabular-nums">
          {currentPage >= totalPages && totalPages > 0 ? (
            <span className="text-amber-400 font-semibold flex items-center gap-1.5 bg-amber-500/15 px-2.5 py-1 rounded-md border border-amber-400/35 tabular-nums">
              <span>{isEn ? '100% Book Completed' : '100% Naskah Tamat Sempurna'}</span>
            </span>
          ) : (
            <span className="opacity-75 tabular-nums">{progressPercentage}% {isEn ? 'Read' : 'Telah Dibaca'}</span>
          )}
        </div>
      </footer>

      {/* Panel Navigasi Pembaca: Daftar Isi, Pencarian Kata, & Bookmark Multi-Halaman */}
      <ReaderNavigationDrawer
        isOpen={navDrawerOpen}
        activeTab={navTab}
        onTabChange={setNavTab}
        onClose={() => setNavDrawerOpen(false)}
        theme={theme}
        currentPage={currentPage}
        spreadPages={activeSpreadPages}
        totalPages={totalPages}
        onJumpToPage={handleJumpToPage}
        outlineItems={outlineItems}
        loadingOutline={loadingOutline}
        searchQuery={inBookSearchQuery}
        onSearchQueryChange={setInBookSearchQuery}
        searchMatches={searchMatches}
        isIndexingText={isIndexingText}
        indexedPageCount={indexedPageCount}
        hasScannedNoText={hasScannedNoText}
        bookmarks={bookmarks}
        loadingBookmarks={loadingBookmarks}
        bookmarksSyncedWithCloud={bookmarksSyncedWithCloud}
        bookmarkError={bookmarkError}
        onSaveBookmark={handleSaveBookmark}
        onDeleteBookmark={handleDeleteBookmark}
      />

      {/* Mode Fokus Melayang, Pengingat Istirahat Mata 20-20-20, & Panduan Pintasan Keyboard */}
      <ReaderFocusAndEyeRestOverlay
        isEn={isEn}
        theme={theme}
        focusMode={focusMode}
        currentPage={currentPage}
        totalPages={totalPages}
        loading={loading}
        isFlipping={isFlipping}
        onPrevPage={handlePrevPage}
        onNextPage={handleNextPage}
        onExitFocusMode={() => setFocusMode(false)}
        eyeRestEnabled={eyeRestPref.enabled}
        eyeRestIntervalMinutes={eyeRestPref.intervalMinutes}
        eyeRestRemainingSeconds={eyeRestRemainingSeconds}
        showEyeRestReminder={showEyeRestReminder}
        breakRemainingSeconds={eyeRestBreakRemaining}
        onOpenEyeRestNow={() => {
          setShowEyeRestReminder(true);
          setEyeRestBreakRemaining(0);
        }}
        onStartBreak={handleStartEyeRestBreak}
        onSnoozeBreak={handleSnoozeEyeRest}
        onDismissReminder={handleDismissEyeRest}
        onFinishBreakEarly={handleDismissEyeRest}
        onDisableEyeRest={handleDisableEyeRest}
        onToggleEyeRestEnabled={() =>
          handleUpdateEyeRestPref({
            enabled: !eyeRestPref.enabled,
            intervalMinutes: eyeRestPref.intervalMinutes
          })
        }
        onChangeEyeRestInterval={(minutes) =>
          handleUpdateEyeRestPref({
            enabled: true,
            intervalMinutes: minutes
          })
        }
        showShortcutsModal={showShortcutsModal}
        onCloseShortcutsModal={() => setShowShortcutsModal(false)}
      />

      {/* Modal Sitasi Akademik Otomatis */}
      {showCitationModal && (
        <CitationModal
          book={book}
          page={currentPage}
          onClose={() => setShowCitationModal(false)}
        />
      )}
    </div>
  );
}
