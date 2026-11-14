export const LOGIN_ANIMATION_WEBM_NOBG_URL = '/assets/aistudio/login_animation_3d_nobg.webm';
export const LOGIN_ANIMATION_MP4_CLEAN_URL = '/assets/aistudio/Gemini_video_Loading_Login_Page_No_Background_6532fdf1.mp4';

export type LoginVideoFormat = 'webm' | 'mp4';

export interface CachedLoginVideo {
  blobUrl: string;
  format: LoginVideoFormat;
}

let cachedVideo: CachedLoginVideo | null = null;
let inflightPreload: Promise<CachedLoginVideo | null> | null = null;
let scheduledPreload = false;

export function selectPreferredVideoFormat(
  userAgent: string,
  canPlayWebmVp9: string
): LoginVideoFormat {
  const isSafariUa =
    /^((?!chrome|chromium|android|crios|fxios).)*safari/i.test(userAgent);
  if (isSafariUa) {
    return 'mp4';
  }
  return canPlayWebmVp9 === 'probably' || canPlayWebmVp9 === 'maybe' ? 'webm' : 'mp4';
}

export function detectBrowserLoginVideoFormat(): LoginVideoFormat {
  if (typeof document === 'undefined' || typeof navigator === 'undefined') {
    return 'webm';
  }
  try {
    const probe = document.createElement('video');
    const canPlayVp9 = probe.canPlayType('video/webm; codecs="vp9"');
    return selectPreferredVideoFormat(navigator.userAgent || '', canPlayVp9);
  } catch {
    return 'webm';
  }
}

export function getCachedLoginVideo(): CachedLoginVideo | null {
  return cachedVideo;
}

export function preloadLoginTransitionVideo(): Promise<CachedLoginVideo | null> {
  if (cachedVideo) {
    return Promise.resolve(cachedVideo);
  }
  if (inflightPreload) {
    return inflightPreload;
  }
  if (
    typeof window === 'undefined' ||
    typeof fetch !== 'function' ||
    typeof URL === 'undefined' ||
    typeof URL.createObjectURL !== 'function'
  ) {
    return Promise.resolve(null);
  }

  const format = detectBrowserLoginVideoFormat();
  const targetUrl =
    format === 'webm' ? LOGIN_ANIMATION_WEBM_NOBG_URL : LOGIN_ANIMATION_MP4_CLEAN_URL;

  inflightPreload = fetch(targetUrl, { credentials: 'same-origin' })
    .then(async (response) => {
      if (!response.ok) {
        return null;
      }
      const blob = await response.blob();
      if (!blob || blob.size === 0) {
        return null;
      }
      const blobUrl = URL.createObjectURL(blob);
      cachedVideo = { blobUrl, format };
      return cachedVideo;
    })
    .catch(() => null)
    .finally(() => {
      inflightPreload = null;
    });

  return inflightPreload;
}

export function scheduleLoginTransitionPreload(): void {
  if (cachedVideo || inflightPreload || scheduledPreload || typeof window === 'undefined') {
    return;
  }
  scheduledPreload = true;

  const run = () => {
    void preloadLoginTransitionVideo();
  };

  if (typeof window.requestIdleCallback === 'function') {
    window.requestIdleCallback(run, { timeout: 350 });
  } else {
    window.setTimeout(run, 100);
  }
}
