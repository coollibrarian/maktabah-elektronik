import { useEffect, useId, useRef } from 'react';
import { sharedMobileBackStack } from '../lib/mobileBackStack';

const HISTORY_MARKER_KEY = '__maktabahBackLayerId';
let popstateBound = false;

function ensurePopstateListener(): void {
  if (popstateBound || typeof window === 'undefined') return;
  popstateBound = true;
  window.addEventListener('popstate', () => {
    if (sharedMobileBackStack.size() > 0) {
      sharedMobileBackStack.handleBack();
    }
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
          if (window.history.state?.[HISTORY_MARKER_KEY] === layerId) {
            window.history.back();
          }
        } catch {
          // Abaikan error history saat unmount
        }
      }
    };
  }, [isOpen, layerId, priority]);
}
