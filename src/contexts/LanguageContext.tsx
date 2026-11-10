import React, { createContext, useContext, useState, useEffect } from 'react';
import { 
  LanguageCode, 
  LANGUAGE_OPTIONS, 
  translations, 
  TranslationKey 
} from '../lib/translations';

interface LanguageContextType {
  language: LanguageCode;
  setLanguage: (lang: LanguageCode) => void;
  t: (key: TranslationKey) => string;
  isIndonesian: boolean;
  isEnglish: boolean;
  currentOption: typeof LANGUAGE_OPTIONS[number];
}

const STORAGE_KEY = 'maktabah_app_language';

const LanguageContext = createContext<LanguageContextType | undefined>(undefined);

export function LanguageProvider({ children }: { children: React.ReactNode }) {
  const [language, setLanguageState] = useState<LanguageCode>(() => {
    try {
      const saved = localStorage.getItem(STORAGE_KEY);
      if (saved === 'en' || saved === 'id') {
        return saved;
      }
    } catch {
      // Abaikan jika localStorage tidak dapat diakses
    }
    return 'id'; // Bahasa Default: Bahasa Indonesia
  });

  const setLanguage = (lang: LanguageCode) => {
    setLanguageState(lang);
    try {
      localStorage.setItem(STORAGE_KEY, lang);
    } catch {
      // Abaikan error kuota/akses
    }
  };

  useEffect(() => {
    const root = document.documentElement;
    root.setAttribute('lang', language);
  }, [language]);

  const t = (key: TranslationKey): string => {
    const langDict = translations[language] || translations.id;
    return langDict[key] ?? translations.id[key] ?? key;
  };

  const currentOption = LANGUAGE_OPTIONS.find(opt => opt.code === language) || LANGUAGE_OPTIONS[0];

  return (
    <LanguageContext.Provider
      value={{
        language,
        setLanguage,
        t,
        isIndonesian: language === 'id',
        isEnglish: language === 'en',
        currentOption
      }}
    >
      {children}
    </LanguageContext.Provider>
  );
}

export function useLanguage() {
  const context = useContext(LanguageContext);
  if (!context) {
    throw new Error('useLanguage harus digunakan di dalam LanguageProvider');
  }
  return context;
}
