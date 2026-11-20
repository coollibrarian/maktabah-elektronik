export interface PointerPercent {
  x: number;
  y: number;
}

export interface RectLike {
  left: number;
  top: number;
  width: number;
  height: number;
}

export interface ResolvedInteractiveTargets {
  button: HTMLElement | null;
  card: HTMLElement | null;
  isButtonInsideCard: boolean;
}

const EXCLUDED_SELECTOR = [
  '[data-no-3d="true"]',
  '#digital-member-card',
  '#digital-member-card-render',
  '.react-pdf__Page',
  '.react-pdf__Document',
  'canvas',
].join(',');

const SMALL_BADGE_OR_ICON_RE =
  /\b(w-[1-9]|w-10|h-[1-9]|h-10|min-w-\[|inline-flex\s+items-center\s+gap-1\s+px-2)\b/;

/**
 * Menghitung posisi relatif kursor / sentuhan dalam persentase (0..100).
 */
export function computePointerPercent(
  rect: RectLike,
  clientX: number,
  clientY: number
): PointerPercent {
  if (!Number.isFinite(rect.width) || !Number.isFinite(rect.height) || rect.width <= 0 || rect.height <= 0) {
    return { x: 50, y: 50 };
  }

  const rawX = ((clientX - rect.left) / rect.width) * 100;
  const rawY = ((clientY - rect.top) / rect.height) * 100;

  const clampedX = Math.max(0, Math.min(100, rawX));
  const clampedY = Math.max(0, Math.min(100, rawY));

  return {
    x: Math.round(clampedX * 10) / 10,
    y: Math.round(clampedY * 10) / 10,
  };
}

/**
 * Mengecek apakah elemen dikecualikan dari efek 3D/touch global.
 */
export function isExcludedInteractiveElement(el: Element | null): boolean {
  if (!el) return true;

  if (el.hasAttribute('disabled') || el.getAttribute('aria-disabled') === 'true') {
    return true;
  }

  if (typeof el.matches === 'function' && el.matches(EXCLUDED_SELECTOR)) {
    return true;
  }

  if (typeof el.closest === 'function') {
    const excludedAncestor = el.closest('[data-no-3d="true"], #digital-member-card, #digital-member-card-render');
    if (excludedAncestor) return true;
  }

  return false;
}

/**
 * Mengecek apakah elemen merupakan card UI yang layak menerima efek kedalaman 3D dan sentuh.
 */
export function isCardElement(el: Element | null): boolean {
  if (!el || isExcludedInteractiveElement(el)) return false;

  const tag = el.tagName?.toUpperCase() || '';
  if (
    tag === 'BUTTON' ||
    tag === 'INPUT' ||
    tag === 'TEXTAREA' ||
    tag === 'SELECT' ||
    tag === 'OPTION' ||
    tag === 'SVG' ||
    tag === 'PATH'
  ) {
    return false;
  }

  if (el.getAttribute('data-ui-card') === 'false') return false;
  if (el.hasAttribute('data-ui-card')) return true;

  const cls = typeof el.className === 'string' ? el.className : '';
  if (!cls) return false;

  // Abaikan overlay backdrop fullscreen, floating fixed toast/toolbar, dan frame gambar dalam kartu
  if (/\bfixed\b/.test(cls) && /\binset-0\b/.test(cls)) return false;
  if (/\bfixed\b/.test(cls) && !/\brounded-3xl\b/.test(cls)) return false;
  if (/\baspect-\[3\/4\]\b/.test(cls) && !/\bcursor-pointer\b/.test(cls)) return false;
  if (/\brounded-full\b/.test(cls)) return false;

  const hasCardRadius = /\brounded-(?:xl|2xl|3xl|\[24px\]|\[28px\])\b/.test(cls);
  if (!hasCardRadius) return false;

  // Hindari ikon box kecil (misal badge w-7 h-7 rounded-lg/xl)
  if (SMALL_BADGE_OR_ICON_RE.test(cls) && !/\bw-full\b/.test(cls) && !/\bmax-w-/.test(cls)) {
    return false;
  }

  const isInteractiveSemantic =
    tag === 'ARTICLE' ||
    el.getAttribute('role') === 'button' ||
    /\bcursor-pointer\b/.test(cls);

  const hasCardSurface =
    /\bborder\b/.test(cls) ||
    /\bbg-white\b/.test(cls) ||
    /\bbg-\[#FAF7F0\]\b/.test(cls) ||
    /\bbg-\[#0D3222\]\b/.test(cls) ||
    /\bbg-\[#0E2E20\]\b/.test(cls) ||
    /\bbg-gradient-to-/.test(cls);

  return isInteractiveSemantic || (hasCardSurface && /\bp-\d|\bp-\[|\bmin-h-|\bmax-w-|\boverflow-hidden/.test(cls));
}

/**
 * Mengecek apakah elemen card bersifat interaktif (dapat diklik/sentuh sebagai aksi).
 */
export function isInteractiveCardElement(el: Element | null): boolean {
  if (!el || !isCardElement(el)) return false;
  const tag = el.tagName?.toUpperCase() || '';
  const cls = typeof el.className === 'string' ? el.className : '';

  return (
    el.getAttribute('data-ui-card') === 'interactive' ||
    tag === 'ARTICLE' ||
    el.getAttribute('role') === 'button' ||
    /\bcursor-pointer\b/.test(cls) ||
    tag === 'A'
  );
}

/**
 * Menentukan target tombol & kartu dari target pointer event.
 */
export function resolveInteractiveTargets(target: EventTarget | null): ResolvedInteractiveTargets {
  if (!target || typeof (target as Element).closest !== 'function') {
    return { button: null, card: null, isButtonInsideCard: false };
  }

  const startEl = target as Element;
  const matchedButton = startEl.closest('button') as HTMLElement | null;
  const button =
    matchedButton && !isExcludedInteractiveElement(matchedButton) ? matchedButton : null;

  const docBody = typeof document !== 'undefined' ? document.body : null;
  const docEl = typeof document !== 'undefined' ? document.documentElement : null;

  let cursor: Element | null = button ? button.parentElement : startEl;
  let card: HTMLElement | null = null;

  while (cursor && cursor !== docBody && cursor !== docEl) {
    if (isCardElement(cursor)) {
      card = cursor as HTMLElement;
      break;
    }
    cursor = cursor.parentElement;
  }

  return {
    button,
    card,
    isButtonInsideCard: Boolean(button && card),
  };
}

export function isCoarsePointerDevice(): boolean {
  if (typeof window === 'undefined' || typeof window.matchMedia !== 'function') {
    return false;
  }
  try {
    return window.matchMedia('(hover: none), (pointer: coarse)').matches;
  } catch {
    return false;
  }
}

/**
 * Menginisialisasi sistem efek 3D & mikro-interaksi sentuh global tanpa re-render React.
 * Mengembalikan fungsi cleanup untuk unmount.
 */
export function initGlobalInteractive3DEffects(doc: Document = document): () => void {
  if (typeof window === 'undefined' || !doc?.documentElement) {
    return () => {};
  }

  const pulseTimers = new WeakMap<HTMLElement, number>();
  let pressedTarget: HTMLElement | null = null;
  let hoveredCard: HTMLElement | null = null;
  let hoveredButton: HTMLElement | null = null;
  let rafId = 0;
  let pendingPointerEvent: PointerEvent | null = null;

  const isTouchLikeEvent = (ev: PointerEvent): boolean =>
    ev.pointerType === 'touch' || isCoarsePointerDevice();

  const prefersReducedMotion = (): boolean => {
    try {
      return window.matchMedia?.('(prefers-reduced-motion: reduce)').matches ?? false;
    } catch {
      return false;
    }
  };

  const updateSpotVars = (el: HTMLElement, clientX: number, clientY: number, enableTilt: boolean) => {
    const rect = el.getBoundingClientRect();
    const { x, y } = computePointerPercent(rect, clientX, clientY);
    el.style.setProperty('--ui-mx', `${x}%`);
    el.style.setProperty('--ui-my', `${y}%`);

    if (enableTilt && !prefersReducedMotion() && !el.style.transform) {
      // Maksimal sudut tilt halus ±2.2 derajat agar tetap tenang & mudah dibaca
      const rx = ((50 - y) / 50) * 2.2;
      const ry = ((x - 50) / 50) * 2.2;
      el.style.setProperty('--ui-rx', `${rx.toFixed(2)}deg`);
      el.style.setProperty('--ui-ry', `${ry.toFixed(2)}deg`);
    }
  };

  const clearHoverCard = () => {
    if (hoveredCard) {
      hoveredCard.removeAttribute('data-ui-hover');
      hoveredCard.style.removeProperty('--ui-rx');
      hoveredCard.style.removeProperty('--ui-ry');
      hoveredCard = null;
    }
  };

  const clearHoverButton = () => {
    if (hoveredButton) {
      hoveredButton.removeAttribute('data-ui-hover');
      hoveredButton = null;
    }
  };

  const clearPressed = () => {
    if (pressedTarget) {
      pressedTarget.removeAttribute('data-ui-pressed');
      pressedTarget = null;
    }
  };

  const triggerTouchPulse = (el: HTMLElement) => {
    if (prefersReducedMotion()) return;
    const prevTimer = pulseTimers.get(el);
    if (prevTimer) {
      window.clearTimeout(prevTimer);
    }
    el.removeAttribute('data-touch-pulse');
    // Force reflow ringan khusus pointer mouse desktop
    void el.offsetWidth;
    el.setAttribute('data-touch-pulse', 'true');

    const timerId = window.setTimeout(() => {
      el.removeAttribute('data-touch-pulse');
      pulseTimers.delete(el);
    }, 360);
    pulseTimers.set(el, timerId);
  };

  const flushPointerMove = () => {
    rafId = 0;
    const ev = pendingPointerEvent;
    pendingPointerEvent = null;
    if (!ev || isTouchLikeEvent(ev)) return;

    const { button, card } = resolveInteractiveTargets(ev.target);

    if (button !== hoveredButton) {
      clearHoverButton();
      if (button) {
        hoveredButton = button;
        button.setAttribute('data-ui-hover', 'true');
      }
    }
    if (button) {
      updateSpotVars(button, ev.clientX, ev.clientY, false);
    }

    if (card !== hoveredCard) {
      clearHoverCard();
      if (card) {
        hoveredCard = card;
        card.setAttribute('data-ui-hover', 'true');
      }
    }
    if (card) {
      const canTilt = isInteractiveCardElement(card);
      updateSpotVars(card, ev.clientX, ev.clientY, canTilt);
    }
  };

  const handlePointerMove = (ev: PointerEvent) => {
    if (isTouchLikeEvent(ev)) return;
    pendingPointerEvent = ev;
    if (!rafId) {
      rafId = window.requestAnimationFrame(flushPointerMove);
    }
  };

  const handlePointerDown = (ev: PointerEvent) => {
    clearPressed();
    const touchOnly = isTouchLikeEvent(ev);
    const { button, card, isButtonInsideCard } = resolveInteractiveTargets(ev.target);

    if (button) {
      pressedTarget = button;
      button.setAttribute('data-ui-pressed', 'true');
      if (!touchOnly) {
        updateSpotVars(button, ev.clientX, ev.clientY, false);
        triggerTouchPulse(button);
        if (isButtonInsideCard && card) {
          // Tetap perbarui koordinat sorotan kartu tanpa menekan badan kartu
          updateSpotVars(card, ev.clientX, ev.clientY, false);
        }
      }
      return;
    }

    if (card) {
      pressedTarget = card;
      card.setAttribute('data-ui-pressed', 'true');
      if (!touchOnly) {
        updateSpotVars(card, ev.clientX, ev.clientY, false);
        triggerTouchPulse(card);
      }
    }
  };

  const handlePointerRelease = () => {
    clearPressed();
  };

  const handleDocumentLeave = () => {
    clearPressed();
    clearHoverButton();
    clearHoverCard();
  };

  doc.documentElement.dataset.ui3dActive = 'true';
  doc.addEventListener('pointermove', handlePointerMove, { passive: true });
  doc.addEventListener('pointerdown', handlePointerDown, { passive: true });
  doc.addEventListener('pointerup', handlePointerRelease, { passive: true });
  doc.addEventListener('pointercancel', handlePointerRelease, { passive: true });
  doc.addEventListener('scroll', clearPressed, { passive: true, capture: true });
  doc.addEventListener('pointerleave', handleDocumentLeave, { passive: true });
  window.addEventListener('blur', handleDocumentLeave, { passive: true });

  return () => {
    if (rafId) {
      window.cancelAnimationFrame(rafId);
      rafId = 0;
    }
    pendingPointerEvent = null;
    handleDocumentLeave();
    delete doc.documentElement.dataset.ui3dActive;
    doc.removeEventListener('pointermove', handlePointerMove);
    doc.removeEventListener('pointerdown', handlePointerDown);
    doc.removeEventListener('pointerup', handlePointerRelease);
    doc.removeEventListener('pointercancel', handlePointerRelease);
    doc.removeEventListener('scroll', clearPressed, true);
    doc.removeEventListener('pointerleave', handleDocumentLeave);
    window.removeEventListener('blur', handleDocumentLeave);
  };
}
