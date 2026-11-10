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
  Volume2,
  VolumeX,
  Layers,
  WifiOff,
  RefreshCw,
  BookmarkCheck,
  Quote,
  Clock
} from 'lucide-react';
import * as pdfjsLib from 'pdfjs-dist';
import { useTheme } from '../../contexts/ThemeContext';
import { Book } from '../../types/database';
import { catalogService } from '../../services/catalogService';
import { getSupabaseClient } from '../../lib/supabase';
import { readingProgressService } from '../../services/readingProgressService';
import { readingStreakService } from '../../services/readingStreakService';
import { CitationModal } from '../common/CitationModal';
import { 
  calculateNextPage, 
  calculatePrevPage, 
  calculateZoom, 
  calculateReadingProgress,
  getFlipbookSpread,
  getNextFlipbookPage,
  getPrevFlipbookPage,
  playPaperRustleSound
} from '../../lib/reader-helpers';
import {
  calculateNextRenewalDelay,
  executeWithRetry,
  isOnlineStatus,
  formatReaderError
} from '../../lib/pdf-resilience';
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
type ViewMode = 'flipbook' | 'single';

export function PdfReaderModal({ book, onClose, userId, initialPage }: PdfReaderModalProps) {
  const { theme: appTheme } = useTheme();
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

  // Resume Reading State
  const [resumePrompt, setResumePrompt] = useState<{ page: number; progressPercent: number } | null>(null);

  // Citation Modal State
  const [showCitationModal, setShowCitationModal] = useState(false);

  // Network State
  const [isOnline, setIsOnline] = useState<boolean>(isOnlineStatus());

  // View Settings
  const [scale, setScale] = useState<number>(1.0);
  const [theme, setTheme] = useState<ReaderTheme>(initialReaderTheme);
  const isMobileInitial = typeof window !== 'undefined' && window.innerWidth < 768;
  const [isMobile, setIsMobile] = useState<boolean>(isMobileInitial);
  const [viewMode, setViewMode] = useState<ViewMode>('flipbook');
  const [isFullscreen, setIsFullscreen] = useState<boolean>(false);
  const [pageInput, setPageInput] = useState<string>('1');
  const [soundEnabled, setSoundEnabled] = useState<boolean>(true);

  // Active Reading Session Timer (resets on exit, runs while open)
  const [readingTimerSeconds, setReadingTimerSeconds] = useState<number>(0);

  useEffect(() => {
    const timerInterval = setInterval(() => {
      setReadingTimerSeconds(prev => prev + 1);
    }, 1000);
    return () => clearInterval(timerInterval);
  }, []);

  const formatTimerDisplay = (totalSecs: number) => {
    const hrs = Math.floor(totalSecs / 3600);
    const mins = Math.floor((totalSecs % 3600) / 60);
    const secs = totalSecs % 60;
    if (hrs > 0) {
      return `${hrs}:${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
    }
    return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  };

  useEffect(() => {
    const handleResize = () => setIsMobile(window.innerWidth < 768);
    window.addEventListener('resize', handleResize);
    return () => window.removeEventListener('resize', handleResize);
  }, []);
  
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
  const renderCountRef = useRef<number>(0);

  const activeSignedUrlRef = useRef<string | null>(null);
  const tokenIssuedAtRef = useRef<number>(0);
  const renewalTimerRef = useRef<any>(null);
  const hasUserInteractedRef = useRef<boolean>(false);

  // Sinkronkan ref pdfDoc agar aman dipanggil saat unmount
  useEffect(() => {
    pdfDocRef.current = pdfDoc;
  }, [pdfDoc]);

  // 1. Muat Berkas PDF dari Private Storage Supabase menggunakan Signed URL atau Unduhan Terautentikasi
  const loadPdfDocument = useCallback(async () => {
    if (!book.pdf_path) {
      setErrorMessage('Naskah PDF untuk buku ini belum diunggah ke repositori privat.');
      setLoading(false);
      return;
    }

    setLoading(true);
    setErrorMessage(null);

    try {
      let arrayBuffer: ArrayBuffer | null = null;
      const rawPath = book.pdf_path.trim();

      // Jalur 1: Jika merupakan direct URL eksternal (blob/data/http)
      if (rawPath.startsWith('http://') || rawPath.startsWith('https://') || rawPath.startsWith('blob:') || rawPath.startsWith('data:')) {
        const response = await fetch(rawPath);
        if (!response.ok) {
          throw new Error(`Gagal mengunduh berkas naskah dari sumber eksternal (HTTP ${response.status}).`);
        }
        arrayBuffer = await response.arrayBuffer();
      } else {
        // Normalisasi path storage: hapus slash di awal dan prefix bucket 'ebooks-private/' jika ada
        const cleanStoragePath = rawPath.replace(/^\/?(ebooks-private\/)?/, '');

        // Jalur A: Unduh naskah menggunakan signed URL berumur pendek
        try {
          const signedUrl = await executeWithRetry(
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

            const response = await fetch(signedUrl);
            if (response.ok) {
              arrayBuffer = await response.arrayBuffer();
            }
          }
        } catch (signedErr) {
          console.warn('Percobaan tiket baca bertanda tangan dialihkan ke unduhan terautentikasi:', signedErr);
        }

        // Jalur B: Jika Jalur A belum berhasil, gunakan unduhan langsung terautentikasi Supabase Client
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

      // Muat berkas ke worker PDF.js menggunakan Uint8Array murni di memori (bebas isu blokir iframe & blob URL)
      // Nonaktifkan native ImageDecoder browser agar penanganan colorspace CMYK, matriks Decode terbalik,
      // dan masking gambar monokrom/pindai dilakukan akurat oleh engine bawaan PDF.js (mencegah halaman/gambar hitam)
      const loadingTask = pdfjsLib.getDocument({
        data: new Uint8Array(arrayBuffer),
        cMapUrl: `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/cmaps/`,
        cMapPacked: true,
        standardFontDataUrl: `https://unpkg.com/pdfjs-dist@${pdfjsLib.version}/standard_fonts/`,
        isImageDecoderSupported: false,
        isOffscreenCanvasSupported: false,
      });

      const doc = await loadingTask.promise;
      pdfDocRef.current = doc;
      setPdfDoc(doc);
      setTotalPages(doc.numPages);
      autoFitBookScale();

      // Cek apakah ada parameter initialPage atau riwayat memori bacaan tersimpan
      const savedProgress = readingProgressService.getProgress(book.id, userId);
      if (initialPage && initialPage >= 1 && initialPage <= doc.numPages) {
        hasUserInteractedRef.current = true;
        setCurrentPage(initialPage);
        setPageInput(initialPage.toString());
      } else if (savedProgress && savedProgress.page > 1 && savedProgress.page <= doc.numPages) {
        hasUserInteractedRef.current = false;
        setResumePrompt({ page: savedProgress.page, progressPercent: savedProgress.progressPercent });
        setCurrentPage(1);
        setPageInput('1');
      } else {
        hasUserInteractedRef.current = false;
        setCurrentPage(1);
        setPageInput('1');
      }
    } catch (err) {
      console.error('Error memuat PDF:', err);
      setErrorMessage(formatReaderError(err));
    } finally {
      setLoading(false);
    }
  }, [book.pdf_path, book.id, userId, initialPage]);

  // Simpan progres membaca secara persisten ke LocalStorage dan Supabase (debounced 350ms)
  useEffect(() => {
    // Jangan overwrite memori tersimpan jika pengguna belum berinteraksi atau jika banner resume sedang aktif
    if (!hasUserInteractedRef.current || resumePrompt) return;

    if (pdfDoc && !loading && totalPages > 0 && currentPage >= 1) {
      const timer = setTimeout(() => {
        readingProgressService.saveProgress(book.id, currentPage, totalPages, userId, book.title);
      }, 350);
      return () => clearTimeout(timer);
    }
  }, [book.id, book.title, currentPage, totalPages, loading, pdfDoc, userId, resumePrompt]);

  // Record active reading session duration:
  // - Every 1s: in-memory / local storage update (skipSupabaseSync: true) for smooth real-time dashboard progress
  // - Every 30s & on unmount: batch flush to Supabase reading_sessions (skipSupabaseSync: false)
  const unflushedSecondsRef = useRef<number>(0);

  useEffect(() => {
    if (loading || errorMessage || !pdfDoc) return;

    const interval = setInterval(() => {
      unflushedSecondsRef.current += 1;
      readingStreakService.recordReadingSession({
        userId,
        bookId: book.id,
        bookTitle: book.title,
        ddcCode: book.ddc_number || undefined,
        pagesRead: 0,
        durationSeconds: 1,
        skipSupabaseSync: true
      });

      // Flush batch ke Supabase setiap 30 detik
      if (unflushedSecondsRef.current >= 30) {
        const toFlush = unflushedSecondsRef.current;
        unflushedSecondsRef.current = 0;
        // Panggil sinkronisasi ke Supabase secara terisolasi tanpa menambah durasi lokal lagi
        if (userId && userId !== 'default_user' && userId !== 'demo_user') {
          const supabase = getSupabaseClient();
          if (supabase) {
            const durMins = Math.max(1, Math.round(toFlush / 60));
            supabase.from('reading_sessions').insert({
              user_id: userId,
              book_id: book.id,
              pages_read: 0,
              duration_minutes: durMins,
              duration_seconds: toFlush,
              created_at: new Date().toISOString()
            }).then(() => {});
          }
        }
      }
    }, 1000);

    return () => {
      clearInterval(interval);
      // Flush sisa durasi saat pembaca ditutup/unmount
      if (unflushedSecondsRef.current > 0 && userId && userId !== 'default_user' && userId !== 'demo_user') {
        const remaining = unflushedSecondsRef.current;
        unflushedSecondsRef.current = 0;
        const supabase = getSupabaseClient();
        if (supabase) {
          const durMins = Math.max(1, Math.round(remaining / 60));
          supabase.from('reading_sessions').insert({
            user_id: userId,
            book_id: book.id,
            pages_read: 0,
            duration_minutes: durMins,
            duration_seconds: remaining,
            created_at: new Date().toISOString()
          }).then(() => {});
        }
      }
    };
  }, [loading, errorMessage, pdfDoc, book.id, book.title, book.ddc_number, userId]);

  // 2. Background Auto-Renewal untuk Tiket Baca Signed URL (mencegah expired jika dibaca lama)
  useEffect(() => {
    if (!book.pdf_path) return;

    const scheduleRenewal = () => {
      const delay = calculateNextRenewalDelay(tokenIssuedAtRef.current || Date.now(), 3600, 300);
      renewalTimerRef.current = setTimeout(async () => {
        try {
          const freshUrl = await catalogService.getSignedMediaUrl('ebooks-private', book.pdf_path!, 3600);
          if (freshUrl) {
            activeSignedUrlRef.current = freshUrl;
            tokenIssuedAtRef.current = Date.now();
          }
        } catch (e) {
          console.warn('Gagal memperbarui tiket baca latar belakang:', e);
        }
        scheduleRenewal();
      }, delay);
    };

    scheduleRenewal();

    return () => {
      if (renewalTimerRef.current) {
        clearTimeout(renewalTimerRef.current);
      }
    };
  }, [book.pdf_path]);

  // 3. Listener Status Jaringan (Online/Offline)
  useEffect(() => {
    const handleOnline = () => {
      setIsOnline(true);
      if (errorMessage && !pdfDoc) {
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
  }, [errorMessage, pdfDoc, loadPdfDocument]);

  // 4. Keamanan Sesi & Session Expiry Gate (Tutup otomatis jika logout / sesi kedaluwarsa)
  useEffect(() => {
    const supabase = getSupabaseClient();
    if (!supabase) return;

    const { data: { subscription } } = supabase.auth.onAuthStateChange((event) => {
      if (event === 'SIGNED_OUT') {
        onClose();
      }
    });

    return () => {
      subscription?.unsubscribe();
    };
  }, [onClose]);

  // Muat dokumen saat modal dibuka atau saat path naskah buku berubah
  useEffect(() => {
    loadPdfDocument();

    return () => {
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
    };
  }, [loadPdfDocument]);

  // Otomatis sesuaikan ukuran bentangan buku dengan layar (responsif presisi tanpa terpotong / terlalu lebar)
  const autoFitBookScale = useCallback(async () => {
    if (!bookStageRef.current) return;
    const isMobileViewport = window.innerWidth < 768;
    const availableWidth = bookStageRef.current.clientWidth;
    const availableHeight = bookStageRef.current.clientHeight;
    if (availableWidth <= 0 || availableHeight <= 0) return;

    // Dapatkan proporsi & ukuran halaman PDF asli secara akurat dari dokumen
    let pdfPageWidth = 595;
    let pdfPageHeight = 842;

    if (pdfDocRef.current) {
      try {
        const page1 = await pdfDocRef.current.getPage(1);
        const vp = page1.getViewport({ scale: 1.0 });
        if (vp.width > 0 && vp.height > 0) {
          pdfPageWidth = vp.width;
          pdfPageHeight = vp.height;
        }
      } catch {
        // Gunakan ukuran A4 default jika gagal membaca halaman
      }
    }

    const pageAspectRatio = pdfPageWidth / pdfPageHeight;

    if (viewMode === 'flipbook') {
      // Kelonggaran chrome vertikal & horizontal di dalam panggung
      const vertChrome = isMobileViewport ? 36 : 64;
      const horizChrome = isMobileViewport ? 24 : 64;

      const maxCanvasHeight = Math.max(100, availableHeight - vertChrome);
      // Untuk 2 halaman side-by-side, tentukan batas lebar per halaman yang ideal dengan rasio tinggi
      const maxCanvasWidthPerPageFromStage = (availableWidth - horizChrome) / 2;
      const idealWidthFromHeight = maxCanvasHeight * pageAspectRatio;

      const maxCanvasWidthPerPage = isMobileViewport 
        ? Math.max(80, maxCanvasWidthPerPageFromStage)
        : Math.min(maxCanvasWidthPerPageFromStage, Math.max(260, idealWidthFromHeight));

      const scaleFromHeight = maxCanvasHeight / pdfPageHeight;
      const scaleFromWidth = maxCanvasWidthPerPage / pdfPageWidth;

      const computedScale = Math.min(scaleFromHeight, scaleFromWidth);
      const minScale = isMobileViewport ? 0.18 : 0.35;
      const maxScale = isMobileViewport ? 1.4 : 1.6;

      setScale(Math.max(minScale, Math.min(maxScale, Number(computedScale.toFixed(2)))));
    } else {
      // Mode halaman tunggal
      const vertChrome = isMobileViewport ? 44 : 70;
      const horizChrome = isMobileViewport ? 24 : 48;

      const maxCanvasHeight = Math.max(100, availableHeight - vertChrome);
      const maxCanvasWidth = Math.max(100, availableWidth - horizChrome);

      const scaleFromHeight = maxCanvasHeight / pdfPageHeight;
      const scaleFromWidth = maxCanvasWidth / pdfPageWidth;

      const computedScale = Math.min(scaleFromHeight, scaleFromWidth);
      const minScale = isMobileViewport ? 0.25 : 0.35;
      const maxScale = isMobileViewport ? 2.0 : 2.2;

      setScale(Math.max(minScale, Math.min(maxScale, Number(computedScale.toFixed(2)))));
    }
  }, [viewMode]);

  useEffect(() => {
    autoFitBookScale();
    const timer = setTimeout(autoFitBookScale, 100);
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

  // 5. Render Halaman ke Canvas dengan pembatalan aman & isolasi sesi render
  const renderPageToCanvas = async (
    pageNum: number | null, 
    canvasRef: React.RefObject<HTMLCanvasElement | null>, 
    renderTaskRef: React.MutableRefObject<any>,
    sessionId: number
  ) => {
    // Batalkan render sebelumnya pada canvas ini dan pastikan task sebelumnya selesai di worker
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

    // Beri waktu bagi canvas untuk terpasang sempurna di DOM
    let canvas = canvasRef.current;
    if (!canvas) {
      for (let attempt = 0; attempt < 8 && !canvas; attempt++) {
        await new Promise(resolve => setTimeout(resolve, 30));
        canvas = canvasRef.current;
      }
    }

    if (!canvas || !pdfDoc || renderSessionRef.current !== sessionId) return;

    try {
      const page = await pdfDoc.getPage(pageNum);
      if (renderSessionRef.current !== sessionId) return;

      const viewport = page.getViewport({ scale });
      const context = canvas.getContext('2d');
      if (!context) return;

      const outputScale = window.devicePixelRatio || 1;
      canvas.width = Math.floor(viewport.width * outputScale);
      canvas.height = Math.floor(viewport.height * outputScale);
      canvas.style.width = `${Math.floor(viewport.width)}px`;
      canvas.style.height = `${Math.floor(viewport.height)}px`;

      // Selalu inisialisasi kanvas dengan latar belakang putih bersih
      // sebelum PDF.js menggambar agar naskah transparan / peta pindaian tidak menjadi kotak hitam pekat
      context.save();
      context.setTransform(1, 0, 0, 1, 0, 0);
      context.fillStyle = '#FFFFFF';
      context.fillRect(0, 0, canvas.width, canvas.height);
      context.restore();

      const transform = outputScale !== 1 ? [outputScale, 0, 0, outputScale, 0, 0] : undefined;

      const renderContext = {
        canvasContext: context,
        canvas: canvas,
        transform,
        viewport,
        background: '#ffffff',
      };

      if (renderSessionRef.current !== sessionId) return;

      const renderTask = page.render(renderContext);
      renderTaskRef.current = renderTask;

      try {
        await renderTask.promise;
      } finally {
        if (renderTaskRef.current === renderTask) {
          renderTaskRef.current = null;
        }
      }
    } catch (err: any) {
      if (
        err?.name !== 'RenderingCancelledException' && 
        !err?.message?.includes('Rendering cancelled') &&
        !err?.message?.includes('startCleanup')
      ) {
        console.warn(`Gagal merender halaman ${pageNum}:`, err);
        // Fallback proteksi visual: pastikan kanvas tidak tertinggal hitam pekat
        if (canvasRef.current) {
          const fallbackCtx = canvasRef.current.getContext('2d');
          if (fallbackCtx) {
            fallbackCtx.save();
            fallbackCtx.setTransform(1, 0, 0, 1, 0, 0);
            fallbackCtx.fillStyle = '#FFFFFF';
            fallbackCtx.fillRect(0, 0, canvasRef.current.width, canvasRef.current.height);
            fallbackCtx.fillStyle = '#6b7280';
            fallbackCtx.font = '13px sans-serif';
            fallbackCtx.textAlign = 'center';
            fallbackCtx.fillText(`[Halaman ${pageNum}]`, canvasRef.current.width / 2, canvasRef.current.height / 2);
            fallbackCtx.restore();
          }
        }
      }
    }
  };

  // Render halaman sesuai mode tampilan
  const renderActivePages = useCallback(async () => {
    if (!pdfDoc) return;
    const sessionId = ++renderSessionRef.current;
    setRendering(true);

    try {
      if (viewMode === 'flipbook') {
        const spread = getFlipbookSpread(currentPage, totalPages);
        // Render berurutan (kiri lalu kanan) untuk mencegah perebutan memori worker
        // pada naskah dengan pindaian resolusi tinggi / peta berukuran besar
        await renderPageToCanvas(spread.leftPage, canvasLeftRef, renderTaskLeftRef, sessionId);
        if (renderSessionRef.current === sessionId) {
          await renderPageToCanvas(spread.rightPage, canvasRightRef, renderTaskRightRef, sessionId);
        }
      } else {
        await renderPageToCanvas(currentPage, canvasSingleRef, renderTaskSingleRef, sessionId);
      }
    } finally {
      if (sessionId === renderSessionRef.current) {
        setRendering(false);
      }
    }
  }, [pdfDoc, currentPage, scale, viewMode, totalPages]);

  useEffect(() => {
    if (pdfDoc && !loading) {
      renderActivePages();
      setPageInput(currentPage.toString());
    }
  }, [renderActivePages, currentPage, scale, viewMode, pdfDoc, loading]);

  // 6. Navigasi Halaman dengan Animasi Balik Halaman Flipbook
  const triggerPageFlip = (direction: 'next' | 'prev', targetPage: number) => {
    if (isFlipping || targetPage === currentPage) return;
    hasUserInteractedRef.current = true;

    if (soundEnabled) {
      playPaperRustleSound(0.2);
    }

    if (viewMode === 'flipbook') {
      setIsFlipping(true);
      setFlipDirection(direction);

      // Selesaikan animasi CSS 3D sebelum memperbarui nomor halaman
      setTimeout(() => {
        setCurrentPage(targetPage);
        setIsFlipping(false);
        setFlipDirection(null);
      }, 420);
    } else {
      setCurrentPage(targetPage);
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

  // Zoom Controls
  const handleZoomIn = () => setScale(prev => calculateZoom(prev, 0.15, isMobile ? 0.18 : 0.55));
  const handleZoomOut = () => setScale(prev => calculateZoom(prev, -0.15, isMobile ? 0.18 : 0.55));

  // Fullscreen Handler
  const toggleFullscreen = () => {
    if (!document.fullscreenElement) {
      containerRef.current?.requestFullscreen?.();
      setIsFullscreen(true);
    } else {
      document.exitFullscreen?.();
      setIsFullscreen(false);
    }
  };

  // Keyboard Shortcuts Lengkap (Aksesibilitas)
  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (document.activeElement?.tagName === 'INPUT') return;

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
      } else if (e.key === 'Escape' && !document.fullscreenElement) {
        onClose();
      } else if (e.key === '+' || e.key === '=') {
        e.preventDefault();
        handleZoomIn();
      } else if (e.key === '-') {
        e.preventDefault();
        handleZoomOut();
      } else if (e.key === '0') {
        e.preventDefault();
        autoFitBookScale();
      } else if (e.key === 'f' || e.key === 'F') {
        e.preventDefault();
        toggleFullscreen();
      } else if (e.key === 'm' || e.key === 'M') {
        e.preventDefault();
        setViewMode(prev => prev === 'flipbook' ? 'single' : 'flipbook');
      } else if (e.key === 's' || e.key === 'S') {
        e.preventDefault();
        setSoundEnabled(prev => !prev);
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [totalPages, viewMode, currentPage, isFlipping, onClose, autoFitBookScale]);

  // Touch Swipe Handlers untuk Tablet & Mobile
  const handleTouchStart = (e: React.TouchEvent) => {
    touchStartXRef.current = e.touches[0].clientX;
  };

  const handleTouchEnd = (e: React.TouchEvent) => {
    if (touchStartXRef.current === null) return;
    const deltaX = e.changedTouches[0].clientX - touchStartXRef.current;
    if (deltaX < -50) {
      handleNextPage();
    } else if (deltaX > 50) {
      handlePrevPage();
    }
    touchStartXRef.current = null;
  };

  // Palet & Tema Visual Pembaca
  const currentSpread = getFlipbookSpread(currentPage, totalPages);
  const isCoverSpread = currentPage <= 1;

  const themeConfig = {
    sepia: {
      appBg: 'bg-[#1C1814]',
      stageBg: 'bg-stone-900/60',
      bookHardcover: 'bg-[#1b3b2b] border-[#C9A84C]/40',
      pageBg: 'bg-[#FAF5E8]',
      pageBorder: 'border-[#E2D5BA]',
      pageShadow: 'shadow-[inset_0_0_20px_rgba(122,88,53,0.06)]',
      spineShadow: 'from-black/35 via-black/10 to-transparent',
      textMuted: 'text-[#8A7968]',
      headerBg: 'bg-[#181512] border-stone-800 text-[#EADFCB]',
      toolbarBg: 'bg-[#181512]/95 border-stone-800 text-[#EADFCB]',
      btnActive: 'bg-[#174B35] text-[#D9B76A] border border-[#D9B76A]/40 font-semibold',
      btnHover: 'hover:bg-white/10 text-stone-300',
    },
    light: {
      appBg: 'bg-stone-200',
      stageBg: 'bg-stone-300/60',
      bookHardcover: 'bg-[#174B35] border-[#D9B76A]/50',
      pageBg: 'bg-[#FFFFFF]',
      pageBorder: 'border-stone-200',
      pageShadow: 'shadow-[inset_0_0_18px_rgba(0,0,0,0.04)]',
      spineShadow: 'from-black/25 via-black/5 to-transparent',
      textMuted: 'text-stone-500',
      headerBg: 'bg-white border-stone-300 text-stone-900',
      toolbarBg: 'bg-white/95 border-stone-300 text-stone-900',
      btnActive: 'bg-[#174B35] text-white font-semibold',
      btnHover: 'hover:bg-stone-100 text-stone-700',
    },
    dark: {
      appBg: 'bg-[#0F1012]',
      stageBg: 'bg-black/70',
      bookHardcover: 'bg-[#13221b] border-emerald-900/50',
      pageBg: 'bg-[#1A1C1E]',
      pageBorder: 'border-neutral-800',
      pageShadow: 'shadow-[inset_0_0_25px_rgba(0,0,0,0.6)]',
      spineShadow: 'from-black/60 via-black/20 to-transparent',
      textMuted: 'text-neutral-500',
      headerBg: 'bg-[#141517] border-neutral-800 text-neutral-200',
      toolbarBg: 'bg-[#141517]/95 border-neutral-800 text-neutral-200',
      btnActive: 'bg-[#D9B76A] text-[#174B35] font-bold',
      btnHover: 'hover:bg-neutral-800 text-neutral-300',
    },
  }[theme];

  const progressPercentage = calculateReadingProgress(currentPage, totalPages);

  return (
    <div 
      ref={containerRef}
      role="dialog"
      aria-modal="true"
      aria-label={`Pembaca Naskah Digital: ${book.title}`}
      onTouchStart={handleTouchStart}
      onTouchEnd={handleTouchEnd}
      className={`fixed inset-0 z-50 flex flex-col select-none ${themeConfig.appBg} transition-colors duration-200`}
    >
      {/* 1. Header Pembaca Flipbook HTML5 */}
      <header className={`px-4 py-2.5 flex items-center justify-between shrink-0 ${themeConfig.headerBg} border-b shadow-sm z-20`}>
        <div className="flex items-center space-x-3 overflow-hidden">
          <div className="w-8 h-8 rounded-xl bg-[#174B35] flex items-center justify-center text-[#D9B76A] shrink-0 border border-[#D9B76A]/30 shadow-sm">
            <BookOpen className="w-4 h-4" />
          </div>
          <div className="truncate">
            <h2 className="text-xs sm:text-sm font-bold truncate">{book.title}</h2>
            <div className="flex items-center space-x-2 text-[10px] text-stone-400">
              <span className="truncate">{book.author}</span>
              <span>&bull;</span>
              <span className="text-[#D9B76A] font-medium flex items-center gap-1">
                <Layers className="w-3 h-3" />
                Flipbook HTML5
              </span>
            </div>
          </div>
        </div>

        {/* Pilihan Mode, Audio & Tema */}
        <div className="flex items-center space-x-1.5 sm:space-x-2 shrink-0">
          {/* Mode Switcher: Flipbook 3D vs Halaman Tunggal */}
          <div className="flex items-center bg-black/20 p-0.5 rounded-lg border border-white/10">
            <button
              onClick={() => setViewMode('flipbook')}
              title="Mode Flipbook 3D (Buku Terbuka & Efek Balik Halaman) [Tekan M]"
              className={`px-2 py-1 rounded-md text-[10px] font-semibold flex items-center gap-1 transition-all ${
                viewMode === 'flipbook' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              <BookText className="w-3 h-3" />
              <span className="hidden sm:inline">Flipbook 3D</span>
            </button>
            <button
              onClick={() => setViewMode('single')}
              title="Mode Halaman Tunggal (Fokus Baca) [Tekan M]"
              className={`px-2 py-1 rounded-md text-[10px] font-semibold flex items-center gap-1 transition-all ${
                viewMode === 'single' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              <Square className="w-3 h-3" />
              <span className="hidden sm:inline">Tunggal</span>
            </button>
          </div>

          {/* Active Reading Session Timer Badge */}
          <div className="flex items-center space-x-1.5 px-2.5 py-1 rounded-lg bg-black/30 border border-[#D9B76A]/40 text-[#D9B76A] font-mono text-xs font-bold shadow-inner" title="Waktu sesi baca aktif (Reset saat keluar)">
            <Clock className="w-3.5 h-3.5 text-amber-400 animate-pulse" />
            <span>{formatTimerDisplay(readingTimerSeconds)}</span>
          </div>

          {/* Audio Effect Toggle */}
          <button
            onClick={() => setSoundEnabled(prev => !prev)}
            title={soundEnabled ? 'Suara Desiran Kertas Aktif [Tekan S]' : 'Suara Desiran Kertas Senyap [Tekan S]'}
            className={`p-1.5 rounded-lg border border-white/10 transition-all ${
              soundEnabled ? 'text-[#D9B76A] bg-black/20' : 'text-stone-400 hover:text-stone-200'
            }`}
          >
            {soundEnabled ? <Volume2 className="w-4 h-4" /> : <VolumeX className="w-4 h-4" />}
          </button>

          {/* Theme Selector */}
          <div className="flex items-center bg-black/20 p-0.5 rounded-lg border border-white/10">
            <button
              onClick={() => setTheme('sepia')}
              title="Kertas Klasik Sepia"
              className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-all ${
                theme === 'sepia' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              Sepia
            </button>
            <button
              onClick={() => setTheme('light')}
              title="Kertas Putih Terang"
              className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-all ${
                theme === 'light' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              Terang
            </button>
            <button
              onClick={() => setTheme('dark')}
              title="Kertas Malam Gelap"
              className={`px-2 py-1 rounded-md text-[10px] font-semibold transition-all ${
                theme === 'dark' ? themeConfig.btnActive : themeConfig.btnHover
              }`}
            >
              Gelap
            </button>
          </div>

          {/* Tombol Kutip Naskah Akademik (Halaman Aktif) */}
          <button
            onClick={() => setShowCitationModal(true)}
            data-testid="reader-citation-btn"
            className={`p-2 rounded-xl transition-all ${themeConfig.btnHover} flex items-center space-x-1`}
            title="Kutip naskah ilmiah / salin sitasi halaman ini (APA, Chicago, MLA, Turats, BibTeX)"
          >
            <Quote className="w-4 h-4 text-[#D9B76A]" />
            <span className="hidden xl:inline text-[11px] font-semibold text-[#D9B76A]">Kutip</span>
          </button>

          {/* Fullscreen Toggle */}
          <button
            onClick={toggleFullscreen}
            className={`p-2 rounded-xl transition-all ${themeConfig.btnHover}`}
            title={isFullscreen ? 'Keluar Layar Penuh [Tekan F]' : 'Layar Penuh [Tekan F]'}
          >
            {isFullscreen ? <Minimize className="w-4 h-4" /> : <Maximize className="w-4 h-4" />}
          </button>

          {/* Tombol Tutup */}
          <button
            onClick={onClose}
            className="p-2 rounded-xl text-red-400 hover:bg-red-500/10 hover:text-red-300 transition-all ml-1"
            title="Tutup Pembaca [Esc]"
          >
            <X className="w-5 h-5" />
          </button>
        </div>
      </header>

      {/* Offline Status Alert Banner */}
      {!isOnline && (
        <div className="bg-amber-950/90 border-b border-amber-600/40 px-4 py-2 flex items-center justify-between text-amber-200 text-xs shrink-0 z-30 backdrop-blur-sm animate-pulse">
          <div className="flex items-center space-x-2">
            <WifiOff className="w-4 h-4 text-amber-400 shrink-0" />
            <span>Koneksi internet terputus. Naskah yang sedang dibaca tetap aman tersimpan di memori layar.</span>
          </div>
          <button 
            onClick={() => {
              if (navigator.onLine) {
                setIsOnline(true);
                if (errorMessage) loadPdfDocument();
              }
            }}
            className="px-2.5 py-1 rounded-lg bg-amber-800/80 hover:bg-amber-700 text-[11px] font-semibold text-white flex items-center space-x-1 shadow-sm transition-all"
          >
            <RefreshCw className="w-3 h-3" />
            <span>Periksa Jaringan</span>
          </button>
        </div>
      )}

      {/* Banner Lanjutkan Membaca (Resume Reading Memory) */}
      {resumePrompt && !loading && (
        <div 
          data-testid="resume-reading-banner"
          className="bg-gradient-to-r from-[#174B35] via-[#1b3b2b] to-[#122b1f] border-b border-[#D9B76A]/40 px-4 py-2 flex flex-wrap items-center justify-between text-white text-xs shrink-0 z-30 shadow-md"
        >
          <div className="flex items-center space-x-2">
            <div className="w-6 h-6 rounded-lg bg-[#D9B76A]/20 border border-[#D9B76A]/40 flex items-center justify-center text-[#D9B76A] shrink-0">
              <BookmarkCheck className="w-3.5 h-3.5" />
            </div>
            <div>
              <span className="font-bold text-[#D9B76A]">Lanjutkan Membaca:</span>
              <span className="text-stone-200 ml-1.5 hidden sm:inline">
                Sesi sebelumnya tersimpan di <strong>Halaman {resumePrompt.page}</strong> ({resumePrompt.progressPercent}% naskah).
              </span>
              <span className="text-stone-200 ml-1 sm:hidden">
                Hal. {resumePrompt.page} ({resumePrompt.progressPercent}%)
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
              className="px-3 py-1 rounded-lg bg-[#D9B76A] hover:bg-[#c9a759] text-[#174B35] text-[11px] font-bold flex items-center space-x-1 shadow-sm transition-all active:scale-95 cursor-pointer"
            >
              <span>Lompat ke Hal. {resumePrompt.page}</span>
            </button>
            <button
              onClick={() => {
                hasUserInteractedRef.current = true;
                readingProgressService.saveProgress(book.id, 1, totalPages, userId);
                setResumePrompt(null);
              }}
              data-testid="resume-reading-start-btn"
              className="px-2 py-1 rounded-lg bg-white/10 hover:bg-white/20 text-stone-300 text-[11px] transition-all cursor-pointer"
            >
              Awal
            </button>
            <button
              onClick={() => {
                hasUserInteractedRef.current = false;
                setResumePrompt(null);
              }}
              className="p-1 rounded-md text-stone-400 hover:text-white transition-all cursor-pointer"
              title="Tutup pemberitahuan"
            >
              <X className="w-3.5 h-3.5" />
            </button>
          </div>
        </div>
      )}

      {/* Progress Bar Baca */}
      <div className="w-full bg-black/30 h-1 relative">
        <div 
          className="bg-gradient-to-r from-[#174B35] to-[#D9B76A] h-1 transition-all duration-300" 
          style={{ width: `${progressPercentage}%` }} 
        />
      </div>

      {/* 2. Panggung Flipbook HTML5 Interaktif */}
      <div 
        ref={bookStageRef}
        className={`flex-1 overflow-hidden p-1 sm:p-6 flex items-center justify-center relative ${themeConfig.stageBg}`}
        style={{ perspective: '2000px' }}
      >
        {/* Loading Spinner */}
        {loading && (
          <div className="absolute inset-0 flex items-center justify-center bg-black/60 backdrop-blur-sm z-30">
            <div className="flex flex-col items-center justify-center space-y-3 p-8 rounded-2xl bg-neutral-900/90 border border-[#D9B76A]/20 shadow-2xl">
              <Loader2 className="w-8 h-8 animate-spin text-[#D9B76A]" />
              <p className="text-xs font-medium text-stone-200">
                Membuka naskah digital Maktabah Elektronik...
              </p>
            </div>
          </div>
        )}

        {/* Error Notification */}
        {errorMessage && (
          <div className="max-w-md p-6 rounded-3xl bg-neutral-900 border border-red-800/60 shadow-2xl text-center space-y-4 z-30">
            <div className="w-12 h-12 rounded-2xl bg-red-950/80 border border-red-800/40 flex items-center justify-center mx-auto text-red-400">
              <AlertCircle className="w-6 h-6" />
            </div>
            <h3 className="text-sm font-bold text-red-200">Gagal Membuka Naskah</h3>
            <p className="text-xs text-neutral-400 leading-relaxed">
              {errorMessage}
            </p>
            <div className="flex justify-center space-x-3 pt-2">
              <button
                onClick={loadPdfDocument}
                className="px-4 py-2 rounded-xl bg-[#174B35] border border-[#D9B76A]/40 text-[#D9B76A] text-xs font-semibold flex items-center space-x-1.5 shadow-sm hover:bg-[#123d2b]"
              >
                <RotateCw className="w-3.5 h-3.5" />
                <span>Coba Lagi</span>
              </button>
              <button
                onClick={onClose}
                className="px-4 py-2 rounded-xl border border-neutral-700 text-xs font-semibold text-neutral-300 hover:bg-neutral-800"
              >
                Tutup
              </button>
            </div>
          </div>
        )}

        {/* ========================================================================= */}
        {/* MODE 1: FLIPBOOK 3D (Buku Terbuka Dua Halaman dengan Animasi Halaman)     */}
        {/* ========================================================================= */}
        {!loading && !errorMessage && viewMode === 'flipbook' && (
          <div 
            className="relative flex items-center justify-center transition-transform duration-300 max-w-full"
            style={{ transformStyle: 'preserve-3d' }}
          >
            {/* Hardcover Casing & Tebal Buku (Book Spine & Page Edge Stacks) */}
            <div 
              className={`relative flex items-stretch p-1 sm:p-3.5 rounded-xl sm:rounded-2xl max-w-full ${themeConfig.bookHardcover} border shadow-[0_30px_70px_rgba(0,0,0,0.65)] transition-all`}
              style={{
                boxShadow: '0 25px 60px -15px rgba(0,0,0,0.7), 0 0 0 1px rgba(217,183,106,0.2)',
              }}
            >
              {/* Efek Garis Tumpukan Kertas Samping Kiri (Page Edge Thickness) */}
              <div className="absolute -left-2 top-4 bottom-4 w-2 rounded-l-sm bg-gradient-to-r from-stone-400 via-stone-200 to-stone-400 opacity-60 shadow-[-3px_0_6px_rgba(0,0,0,0.4)] hidden md:block" />
              {/* Efek Garis Tumpukan Kertas Samping Kanan */}
              <div className="absolute -right-2 top-4 bottom-4 w-2 rounded-r-sm bg-gradient-to-l from-stone-400 via-stone-200 to-stone-400 opacity-60 shadow-[3px_0_6px_rgba(0,0,0,0.4)] hidden md:block" />

              {/* Bentangan Dua Halaman Buku */}
              <div 
                className="relative flex items-stretch overflow-hidden rounded-lg shadow-2xl max-w-full"
                style={{ transformStyle: 'preserve-3d' }}
              >
                {/* ----------------- HALAMAN KIRI ----------------- */}
                <div 
                  onClick={handlePrevPage}
                  title="Klik untuk membalik ke halaman sebelumnya"
                  className={`relative flex flex-col items-center justify-center cursor-pointer group transition-all duration-300 ${themeConfig.pageBg} ${themeConfig.pageShadow} border-r ${themeConfig.pageBorder}`}
                  style={{
                    minWidth: 0,
                    width: isCoverSpread ? (isMobile ? '100px' : '220px') : 'auto',
                  }}
                >
                  {isCoverSpread ? (
                    // Halaman Dalam Sampul Depan (Tekstur Belakang Hardcover)
                    <div className="w-full h-full flex flex-col items-center justify-center p-2 sm:p-6 text-center bg-gradient-to-br from-[#122b1f] to-[#0c1c14] text-[#D9B76A]/80 border-r border-[#D9B76A]/20">
                      <div className="w-10 h-10 sm:w-16 sm:h-16 rounded-full border border-[#D9B76A]/30 flex items-center justify-center mb-2 sm:mb-4">
                        <BookOpen className="w-5 h-5 sm:w-8 sm:h-8 text-[#D9B76A]" />
                      </div>
                      <p className="font-arabic text-sm sm:text-xl text-[#D9B76A] mb-0.5 sm:mb-1">مَكْتَبَةٌ إِلِكْتُرُونِيَّةٌ</p>
                      <p className="text-[8px] sm:text-[11px] uppercase tracking-widest text-[#D9B76A]/60 font-semibold">Maktabah</p>
                      <span className="text-[8px] sm:text-[9px] text-stone-400 mt-2 sm:mt-6 font-mono">Sampul Depan</span>
                    </div>
                  ) : (
                    // Halaman Konten Kiri (Nomor Genap)
                    <div className="relative flex flex-col items-center justify-center p-0.5 sm:p-2">
                      <canvas 
                        ref={canvasLeftRef} 
                        className="rounded max-w-full block bg-white" 
                        style={{ backgroundColor: '#ffffff' }}
                      />
                      <div className="w-full flex justify-between items-center px-1.5 sm:px-3 pt-1 text-[9px] sm:text-[10px] text-stone-400 font-mono">
                        <span>Hal. {currentSpread.leftPage}</span>
                        <span className="hidden sm:inline text-[9px] uppercase tracking-wider">{book.title}</span>
                      </div>

                      {/* Dog-ear Page Curl Hint Kiri Bawah */}
                      <div 
                        className="absolute bottom-0 left-0 w-6 h-6 sm:w-8 sm:h-8 pointer-events-none opacity-0 group-hover:opacity-100 transition-opacity"
                        style={{
                          background: 'linear-gradient(135deg, rgba(217,183,106,0.3) 0%, rgba(217,183,106,0.05) 50%, transparent 50%)',
                        }}
                      />
                    </div>
                  )}

                  {/* Shading Lengkungan Lipatan Tulang Belakang (Spine Crease Shadow Kiri) */}
                  <div 
                    className="absolute inset-y-0 right-0 w-4 sm:w-12 pointer-events-none"
                    style={{
                      background: 'linear-gradient(to left, rgba(0,0,0,0.22) 0%, rgba(0,0,0,0.08) 40%, transparent 100%)',
                    }}
                  />
                </div>

                {/* ----------------- TULANG BUKU TENGAH (CENTRAL SPINE CREASE) ----------------- */}
                <div 
                  className="w-2 sm:w-3.5 relative shrink-0 z-10"
                  style={{
                    background: 'linear-gradient(to right, #0d1e16, #2d4536 20%, #173325 50%, #2d4536 80%, #0d1e16)',
                    boxShadow: 'inset 0 0 8px rgba(0,0,0,0.8)',
                  }}
                >
                  {/* Benang Jahitan Emas Halus (Bookbinding Stitch) */}
                  <div className="absolute inset-y-0 left-1/2 -translate-x-1/2 w-0.5 border-r border-dashed border-[#D9B76A]/40" />
                </div>

                {/* ----------------- HALAMAN KANAN ----------------- */}
                <div 
                  onClick={handleNextPage}
                  title="Klik untuk membalik ke halaman berikutnya"
                  className={`relative flex flex-col items-center justify-center cursor-pointer group transition-all duration-300 ${themeConfig.pageBg} ${themeConfig.pageShadow}`}
                  style={{
                    minWidth: 0,
                  }}
                >
                  <div className="relative flex flex-col items-center justify-center p-0.5 sm:p-2">
                    <canvas 
                      ref={canvasRightRef} 
                      className="rounded max-w-full block bg-white" 
                      style={{ backgroundColor: '#ffffff' }}
                    />
                    <div className="w-full flex justify-between items-center px-1.5 sm:px-3 pt-1 text-[9px] sm:text-[10px] text-stone-400 font-mono">
                      <span className="hidden sm:inline text-[9px] uppercase tracking-wider">{book.author}</span>
                      <span>Hal. {currentSpread.rightPage || '-'}</span>
                    </div>

                    {/* Dog-ear Page Curl Hint Kanan Bawah */}
                    <div 
                      className="absolute bottom-0 right-0 w-6 h-6 sm:w-8 sm:h-8 pointer-events-none opacity-0 group-hover:opacity-100 transition-opacity"
                      style={{
                        background: 'linear-gradient(315deg, rgba(217,183,106,0.3) 0%, rgba(217,183,106,0.05) 50%, transparent 50%)',
                      }}
                    />
                  </div>

                  {/* Shading Lengkungan Lipatan Tulang Belakang (Spine Crease Shadow Kanan) */}
                  <div 
                    className="absolute inset-y-0 left-0 w-4 sm:w-12 pointer-events-none"
                    style={{
                      background: 'linear-gradient(to right, rgba(0,0,0,0.22) 0%, rgba(0,0,0,0.08) 40%, transparent 100%)',
                    }}
                  />
                </div>

                {/* ----------------- DAUN LEMBAR ANIMASI BALIK HALAMAN 3D ----------------- */}
                {isFlipping && flipDirection === 'next' && (
                  <div 
                    className="absolute inset-y-0 right-0 w-1/2 pointer-events-none z-30 transition-transform ease-in-out duration-500 origin-left"
                    style={{
                      transform: 'rotateY(-180deg)',
                      transformStyle: 'preserve-3d',
                      boxShadow: '-10px 0 30px rgba(0,0,0,0.35)',
                      background: theme === 'sepia' ? '#FAF5E8' : theme === 'dark' ? '#1A1C1E' : '#FFFFFF',
                    }}
                  >
                    {/* Shadow Sweep Gradient saat membalik */}
                    <div 
                      className="absolute inset-0"
                      style={{
                        background: 'linear-gradient(to right, rgba(0,0,0,0.35) 0%, rgba(0,0,0,0.05) 40%, transparent 100%)',
                      }}
                    />
                  </div>
                )}

                {isFlipping && flipDirection === 'prev' && (
                  <div 
                    className="absolute inset-y-0 left-0 w-1/2 pointer-events-none z-30 transition-transform ease-in-out duration-500 origin-right"
                    style={{
                      transform: 'rotateY(180deg)',
                      transformStyle: 'preserve-3d',
                      boxShadow: '10px 0 30px rgba(0,0,0,0.35)',
                      background: theme === 'sepia' ? '#FAF5E8' : theme === 'dark' ? '#1A1C1E' : '#FFFFFF',
                    }}
                  >
                    <div 
                      className="absolute inset-0"
                      style={{
                        background: 'linear-gradient(to left, rgba(0,0,0,0.35) 0%, rgba(0,0,0,0.05) 40%, transparent 100%)',
                      }}
                    />
                  </div>
                )}
              </div>
            </div>

            {/* Tombol Panah Mengambang Kiri & Kanan di Samping Buku */}
            <button
              onClick={handlePrevPage}
              disabled={currentPage <= 1 || isFlipping}
              className="absolute left-0.5 sm:-left-12 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/75 hover:bg-[#174B35] text-white border border-[#D9B76A]/40 flex items-center justify-center shadow-xl disabled:opacity-20 transition-all hover:scale-105 z-20"
              title="Balik ke Halaman Sebelumnya (Panah Kiri)"
            >
              <ChevronLeft className="w-4 h-4 sm:w-5 sm:h-5 text-[#D9B76A]" />
            </button>

            <button
              onClick={handleNextPage}
              disabled={currentPage >= totalPages || isFlipping}
              className="absolute right-0.5 sm:-right-12 top-1/2 -translate-y-1/2 w-8 h-8 sm:w-10 sm:h-10 rounded-full bg-black/75 hover:bg-[#174B35] text-white border border-[#D9B76A]/40 flex items-center justify-center shadow-xl disabled:opacity-20 transition-all hover:scale-105 z-20"
              title="Balik ke Halaman Berikutnya (Panah Kanan)"
            >
              <ChevronRight className="w-4 h-4 sm:w-5 sm:h-5 text-[#D9B76A]" />
            </button>
          </div>
        )}

        {/* ========================================================================= */}
        {/* MODE 2: HALAMAN TUNGGAL (Mode Fokus Baca & Zoom Fleksibel)               */}
        {/* ========================================================================= */}
        {!loading && !errorMessage && viewMode === 'single' && (
          <div className="flex flex-col items-center justify-center max-w-full max-h-full overflow-auto p-4">
            <div className={`p-3 rounded-2xl ${themeConfig.bookHardcover} border shadow-2xl`}>
              <div className={`rounded-lg overflow-hidden ${themeConfig.pageBg} ${themeConfig.pageShadow} border ${themeConfig.pageBorder}`}>
                <canvas 
                  ref={canvasSingleRef} 
                  className="rounded block max-w-full bg-white" 
                  style={{ backgroundColor: '#ffffff' }}
                />
              </div>
            </div>
            <span className="text-[11px] text-stone-400 mt-3 font-mono">
              Halaman {currentPage} dari {totalPages}
            </span>
          </div>
        )}
      </div>

      {/* 3. Toolbar Bawah Navigasi & Zoom Lengkap */}
      <footer className={`px-4 py-2.5 shrink-0 ${themeConfig.toolbarBg} border-t flex flex-wrap items-center justify-between gap-3 shadow-lg z-20`}>
        {/* Kontrol Zoom & Fit */}
        <div className="flex items-center space-x-1.5">
          <button
            onClick={handleZoomOut}
            disabled={scale <= 0.20}
            className={`p-1.5 rounded-xl border border-white/10 disabled:opacity-40 transition-all ${themeConfig.btnHover}`}
            title="Perkecil (-15%) [Tekan -]"
          >
            <ZoomOut className="w-4 h-4" />
          </button>
          
          <button
            onClick={autoFitBookScale}
            className={`px-2.5 py-1 rounded-xl border border-white/10 text-xs font-semibold ${themeConfig.btnHover}`}
            title="Sesuaikan Ukuran Buku Otomatis [Tekan 0]"
          >
            {Math.round(scale * 100)}%
          </button>

          <button
            onClick={handleZoomIn}
            disabled={scale >= 2.0}
            className={`p-1.5 rounded-xl border border-white/10 disabled:opacity-40 transition-all ${themeConfig.btnHover}`}
            title="Perbesar (+15%) [Tekan +]"
          >
            <ZoomIn className="w-4 h-4" />
          </button>
        </div>

        {/* Kontrol Navigasi Halaman Flipbook */}
        <div className="flex items-center space-x-1 sm:space-x-2">
          <button
            onClick={handleFirstPage}
            disabled={currentPage <= 1 || loading || isFlipping}
            className={`p-1.5 rounded-xl border border-white/10 disabled:opacity-30 ${themeConfig.btnHover}`}
            title="Sampul Depan [Home]"
          >
            <ChevronsLeft className="w-4 h-4" />
          </button>

          <button
            onClick={handlePrevPage}
            disabled={currentPage <= 1 || loading || isFlipping}
            className={`px-3 py-1.5 rounded-xl border border-white/10 text-xs font-semibold flex items-center space-x-1 disabled:opacity-30 ${themeConfig.btnHover}`}
            title="Balik Halaman Sebelumnya [Panah Kiri]"
          >
            <ChevronLeft className="w-4 h-4" />
            <span className="hidden sm:inline">Sebelumnya</span>
          </button>

          {/* Form Lompat ke Halaman */}
          <form onSubmit={handlePageSubmit} className="flex items-center space-x-1.5 text-xs font-medium">
            <span>Hal.</span>
            <input
              type="text"
              value={pageInput}
              onChange={(e) => setPageInput(e.target.value)}
              className="w-12 px-1.5 py-1 rounded-lg text-center font-mono font-bold bg-black/30 border border-white/10 text-xs text-stone-100 focus:outline-none focus:border-[#D9B76A]"
            />
            <span className="text-stone-400">dari {totalPages || '-'}</span>
          </form>

          <button
            onClick={handleNextPage}
            disabled={currentPage >= totalPages || loading || isFlipping}
            className={`px-3 py-1.5 rounded-xl border border-white/10 text-xs font-semibold flex items-center space-x-1 disabled:opacity-30 ${themeConfig.btnHover}`}
            title="Balik Halaman Berikutnya [Panah Kanan / Spasi]"
          >
            <span className="hidden sm:inline">Berikutnya</span>
            <ChevronRight className="w-4 h-4" />
          </button>

          <button
            onClick={handleLastPage}
            disabled={currentPage >= totalPages || loading || isFlipping}
            className={`p-1.5 rounded-xl border border-white/10 disabled:opacity-30 ${themeConfig.btnHover}`}
            title="Halaman Terakhir [End]"
          >
            <ChevronsRight className="w-4 h-4" />
          </button>
        </div>

        {/* Indikator Posisi Baca Persentase */}
        <div className="hidden lg:flex items-center text-xs font-mono">
          {currentPage >= totalPages && totalPages > 0 ? (
            <span className="text-amber-300 font-bold flex items-center gap-1.5 bg-amber-500/20 px-3 py-1 rounded-full border border-amber-400/50 shadow-xs">
              <span>📜</span>
              <span>100% Naskah Tamat Sempurna</span>
            </span>
          ) : (
            <span className="text-stone-400">{progressPercentage}% Telah Dibaca</span>
          )}
        </div>
      </footer>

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
