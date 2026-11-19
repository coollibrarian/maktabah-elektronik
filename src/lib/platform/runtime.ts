/**
 * Maktabah Elektronik — Runtime Platform Bridge (Web Vercel + Desktop Tauri v2)
 * Mendeteksi lingkungan eksekusi secara aman tanpa ketergantungan statis pada paket @tauri-apps/api,
 * sehingga build Web (Vercel Hobby) tetap ringan dan 100% kompatibel.
 */

export type AppPlatformKind = 'desktop_tauri' | 'web';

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
 * Mengembalikan true hanya ketika aplikasi berjalan di dalam shell native Desktop Tauri v2.
 */
export function isDesktopTauri(): boolean {
  const win = getWindowRecord();
  if (!win) return false;
  return Boolean(win.__TAURI_INTERNALS__?.invoke || win.__TAURI__?.core?.invoke);
}

export function isWebRuntime(): boolean {
  return !isDesktopTauri();
}

export function getPlatformKind(): AppPlatformKind {
  return isDesktopTauri() ? 'desktop_tauri' : 'web';
}

export function getPlatformDisplayLabel(isIndonesian = true): string {
  if (isDesktopTauri()) {
    return isIndonesian ? 'Desktop Native (Tauri)' : 'Native Desktop (Tauri)';
  }
  return isIndonesian ? 'Web Browser (PWA)' : 'Web Browser (PWA)';
}

export function isNetworkOnline(): boolean {
  if (typeof navigator === 'undefined') return true;
  return navigator.onLine !== false;
}

/**
 * Redirect URL OAuth Google yang tepat untuk masing-masing platform:
 * - Desktop Tauri v2: custom deep-link scheme `maktabah://auth-callback`
 * - Web Browser: origin web aktif (`window.location.origin`)
 */
export function getOAuthRedirectUrl(): string {
  if (isDesktopTauri()) {
    return 'maktabah://auth-callback';
  }
  if (typeof window !== 'undefined' && window.location?.origin) {
    return window.location.origin;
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
