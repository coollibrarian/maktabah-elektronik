import { createRoot } from 'react-dom/client';
import { registerSW } from 'virtual:pwa-register';
import App from './App.tsx';
import './index.css';

// Registrasi Service Worker PWA otomatis untuk perangkat mobile & desktop
registerSW({ immediate: true });

createRoot(document.getElementById('root')!).render(<App />);
