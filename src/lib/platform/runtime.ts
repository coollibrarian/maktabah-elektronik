/**
 * Maktabah Elektronik — Runtime Platform Bridge (Web Vercel + Desktop Tauri v2 + Android Tauri v2 Mobile)
 * Mendeteksi lingkungan eksekusi secara aman tanpa ketergantungan statis pada paket @tauri-apps/api,
 * sehingga build Web (Vercel Hobby) tetap ringan dan 100% kompatibel.
 */

export type AppPlatformKind = 'android_tauri' | 'desktop_tauri' | 'web';

export const APP_VERSION = '4.0.0';

interface TauriInternalsLike {
  invoke?: <T = unknown>(cmd: string, args?: Record<string, unknown>) => Promise<T>;
}

interface TauriGlobalLike {
  core?: {
    invoke?: <T = unknown>(cmd: string, args?: Record<string, unknown>) => Promise<T>;
  };
  event?: {
    listen?: <T = unknown>(
      event: string,
      handler: (event: { payload: T }) => void
    ) => Promise<() => void>;
  };
}

function getWindowRecord(): (Window & {
  __TAURI_INTERNALS__?: TauriInternalsLike;
  __TAURI__?: TauriGlobalLike;
}) | null {
  if (typeof window === 'undefined') return null;
  return window as Window & {
    __TAURI_INTERNALS__?: TauriInternalsLike;
    __TAURI__?: TauriGlobalLike;
  };
}

/**
 * Helper murni untuk mendeteksi jenis platform (dapat diuji unit test lintas platform).
 */
export function detectPlatformKind(options: {
  hasTauriBridge: boolean;
  userAgent?: string;
}): AppPlatformKind {
  if (!options.hasTauriBridge) return 'web';
  const ua = (options.userAgent || '').toLowerCase();
  if (ua.includes('android')) {
    return 'android_tauri';
  }
  return 'desktop_tauri';
}

/**
 * Mengembalikan true ketika aplikasi berjalan di dalam shell native Tauri v2
 * (baik Desktop Windows/macOS/Linux maupun Android Mobile APK).
 */
export function isTauriRuntime(): boolean {
  const win = getWindowRecord();
  if (!win) return false;
  return Boolean(win.__TAURI_INTERNALS__?.invoke || win.__TAURI__?.core?.invoke);
}

/**
 * Mengembalikan true hanya ketika aplikasi berjalan di Android Native (Tauri v2 Mobile).
 */
export function isAndroidTauri(): boolean {
  const ua = typeof navigator !== 'undefined' ? navigator.userAgent : '';
  return detectPlatformKind({ hasTauriBridge: isTauriRuntime(), userAgent: ua }) === 'android_tauri';
}

/**
 * Mengembalikan true hanya ketika aplikasi berjalan di Desktop Native (Tauri v2 Desktop).
 */
export function isDesktopTauri(): boolean {
  const ua = typeof navigator !== 'undefined' ? navigator.userAgent : '';
  return detectPlatformKind({ hasTauriBridge: isTauriRuntime(), userAgent: ua }) === 'desktop_tauri';
}

export function isWebRuntime(): boolean {
  return !isTauriRuntime();
}

export function getPlatformKind(): AppPlatformKind {
  const ua = typeof navigator !== 'undefined' ? navigator.userAgent : '';
  return detectPlatformKind({ hasTauriBridge: isTauriRuntime(), userAgent: ua });
}

export function isMobileViewport(viewportWidth?: number): boolean {
  const width =
    typeof viewportWidth === 'number'
      ? viewportWidth
      : typeof window !== 'undefined'
      ? window.innerWidth
      : 1024;
  return width < 768;
}

export function getPlatformDisplayLabel(isIndonesian = true, kind?: AppPlatformKind): string {
  const resolved = kind || getPlatformKind();
  if (resolved === 'android_tauri') {
    return isIndonesian ? 'Android Native (Tauri)' : 'Native Android (Tauri)';
  }
  if (resolved === 'desktop_tauri') {
    return isIndonesian ? 'Desktop Native (Tauri)' : 'Native Desktop (Tauri)';
  }
  return 'Web Browser (PWA)';
}

export function isNetworkOnline(): boolean {
  if (typeof navigator === 'undefined') return true;
  return navigator.onLine !== false;
}

/**
 * Redirect URL OAuth Google yang tepat untuk masing-masing platform:
 * - Tauri v2 (Desktop & Android): custom deep-link scheme `maktabah://auth-callback`
 * - Web Browser: origin web aktif (`window.location.origin`)
 */
export function getOAuthRedirectUrl(): string {
  if (isTauriRuntime()) {
    return 'maktabah://auth-callback';
  }
  if (typeof window !== 'undefined' && window.location?.origin) {
    return window.location.origin;
  }
  return '';
}

/**
 * Redirect URL pemulihan kata sandi (reset password) lintas platform.
 */
export function getPasswordResetRedirectUrl(): string {
  if (isTauriRuntime()) {
    return 'maktabah://auth-callback?type=recovery';
  }
  if (typeof window !== 'undefined' && window.location?.origin) {
    return `${window.location.origin}/?type=recovery`;
  }
  return '';
}

/**
 * Memanggil command Rust pada Tauri v2 secara aman melalui global bridge.
 */
export async function invokeTauriCommand<T = unknown>(
  command: string,
  args?: Record<string, unknown>
): Promise<T> {
  const win = getWindowRecord();
  const invoker = win?.__TAURI_INTERNALS__?.invoke || win?.__TAURI__?.core?.invoke;
  if (!invoker) {
    throw new Error(`Tauri command "${command}" tidak tersedia di lingkungan Web.`);
  }
  return invoker<T>(command, args);
}

/**
 * Mendengarkan event native Tauri (mis. `deep-link-oauth`) dengan fallback CustomEvent DOM.
 */
export async function listenTauriEvent<T = unknown>(
  eventName: string,
  handler: (payload: T) => void
): Promise<() => void> {
  const cleanups: Array<() => void> = [];
  const win = getWindowRecord();

  if (win?.__TAURI__?.event?.listen) {
    try {
      const unlisten = await win.__TAURI__.event.listen<T>(eventName, (evt) => {
        handler(evt.payload);
      });
      cleanups.push(unlisten);
    } catch {
      // Lanjut ke fallback DOM event
    }
  }

  if (typeof window !== 'undefined') {
    const domEventName = `maktabah:tauri:${eventName}`;
    const domListener = (evt: Event) => {
      const detail = (evt as CustomEvent<T>).detail;
      handler(detail);
    };
    window.addEventListener(domEventName, domListener);
    cleanups.push(() => window.removeEventListener(domEventName, domListener));
  }

  return () => {
    for (const fn of cleanups) {
      try {
        fn();
      } catch {}
    }
  };
}
