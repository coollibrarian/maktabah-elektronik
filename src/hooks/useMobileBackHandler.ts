import { useEffect, useId, useRef } from 'react';
import { MobileBackStack, sharedMobileBackStack } from '../lib/mobileBackStack';

const HISTORY_MARKER_KEY = '__maktabahBackLayerId';

export interface MobileBackCoordinator {
  handlePopState: () => boolean;
  scheduleProgrammaticBack: (layerId: string, backFn: () => void, currentHistoryLayerId?: unknown) => void;
  getPendingProgrammaticBackCount: () => number;
  reset: () => void;
}

export function createMobileBackCoordinator(
  stack: MobileBackStack = sharedMobileBackStack
): MobileBackCoordinator {
  let pendingProgrammaticBackCount = 0;
  const pendingTimers: Array<ReturnType<typeof setTimeout>> = [];

  const clearOldestTimer = () => {
    const timer = pendingTimers.shift();
    if (timer !== undefined) {
      clearTimeout(timer);
    }
  };

  return {
    handlePopState: () => {
      if (pendingProgrammaticBackCount > 0) {
        pendingProgrammaticBackCount = Math.max(0, pendingProgrammaticBackCount - 1);
        clearOldestTimer();
        return false;
      }
      if (stack.size() > 0) {
        return stack.handleBack();
      }
      return false;
    },
    scheduleProgrammaticBack: (layerId, backFn, currentHistoryLayerId) => {
      if (currentHistoryLayerId !== layerId) return;
      pendingProgrammaticBackCount += 1;
      const timer = setTimeout(() => {
        pendingProgrammaticBackCount = Math.max(0, pendingProgrammaticBackCount - 1);
        const idx = pendingTimers.indexOf(timer);
        if (idx !== -1) pendingTimers.splice(idx, 1);
      }, 300);
      pendingTimers.push(timer);
      backFn();
    },
    getPendingProgrammaticBackCount: () => pendingProgrammaticBackCount,
    reset: () => {
      pendingProgrammaticBackCount = 0;
      while (pendingTimers.length > 0) {
        clearOldestTimer();
      }
    }
  };
}

const defaultBackCoordinator = createMobileBackCoordinator(sharedMobileBackStack);
let popstateBound = false;

function ensurePopstateListener(): void {
  if (popstateBound || typeof window === 'undefined') return;
  popstateBound = true;
  window.addEventListener('popstate', () => {
    defaultBackCoordinator.handlePopState();
  });
}

/**
 * Mendaftarkan modal, pembaca PDF, atau drawer mobile ke tumpukan tombol Back Android.
 * Prioritas lebih tinggi akan ditutup lebih dulu saat tombol/gestur Back ditekan:
 * - 10: Mobile Drawer Menu
 * - 20: Category Folder Modal / Book Detail Modal
 * - 30: PDF Reader Modal
 * - 40: Citation Modal / Reader Navigation Drawer
 */
export function useMobileBackHandler(
  isOpen: boolean,
  onClose: () => void,
  priority = 20
): void {
  const layerId = useId();
  const onCloseRef = useRef(onClose);
  onCloseRef.current = onClose;

  useEffect(() => {
    if (!isOpen || typeof window === 'undefined') return;
    ensurePopstateListener();

    let closedViaPopstate = false;

    sharedMobileBackStack.register(layerId, priority, () => {
      closedViaPopstate = true;
      onCloseRef.current();
    });

    try {
      const currentState =
        window.history.state && typeof window.history.state === 'object'
          ? window.history.state
          : {};
      window.history.pushState(
        { ...currentState, [HISTORY_MARKER_KEY]: layerId },
        ''
      );
    } catch {
      // Abaikan jika browser/WebView membatasi pushState
    }

    return () => {
      sharedMobileBackStack.unregister(layerId);
      if (!closedViaPopstate) {
        try {
          defaultBackCoordinator.scheduleProgrammaticBack(
            layerId,
            () => window.history.back(),
            window.history.state?.[HISTORY_MARKER_KEY]
          );
        } catch {
          // Abaikan error history saat unmount
        }
      }
    };
  }, [isOpen, layerId, priority]);
}
