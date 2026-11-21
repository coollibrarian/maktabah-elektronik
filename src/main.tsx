import { createRoot } from 'react-dom/client';
import { registerSW } from 'virtual:pwa-register';
import App from './App.tsx';
import './index.css';
import { isTauriRuntime } from './lib/platform/runtime';
import {
  cleanupStaleTauriServiceWorkers,
  shouldRegisterPwaServiceWorker
} from './lib/platform/tauriSwCleanup';

// Registrasi Service Worker PWA hanya untuk Web Browser;
// pada aplikasi native Tauri (Desktop & Android), bersihkan SW/precache versi lama agar selalu memuat aset biner terbaru (v4.0.0).
if (shouldRegisterPwaServiceWorker(isTauriRuntime())) {
  registerSW({ immediate: true });
} else {
  void cleanupStaleTauriServiceWorkers();
}

createRoot(document.getElementById('root')!).render(<App />);
