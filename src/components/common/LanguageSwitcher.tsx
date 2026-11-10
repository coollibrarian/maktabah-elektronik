import React from 'react';
import { useLanguage } from '../../contexts/LanguageContext';

export function FlagIndonesia({ className = "w-4 h-3" }: { className?: string }) {
  return (
    <svg 
      viewBox="0 0 640 480" 
      className={`rounded-[2px] shadow-xs inline-block shrink-0 border border-black/10 overflow-hidden ${className}`}
      aria-hidden="true"
    >
      <g fillRule="evenodd" strokeWidth="1pt">
        <path fill="#E70011" d="M0 0h640v240H0z" />
        <path fill="#FFFFFF" d="M0 240h640v240H0z" />
      </g>
    </svg>
  );
}

export function FlagUSA({ className = "w-4 h-3" }: { className?: string }) {
  return (
    <svg 
      viewBox="0 0 36 24" 
      className={`rounded-[2px] shadow-xs inline-block shrink-0 border border-black/10 overflow-hidden ${className}`}
      aria-hidden="true"
    >
      <rect width="36" height="24" fill="#B22234" />
      <path stroke="#FFFFFF" strokeWidth="1.85" d="M0 3.23h36M0 6.92h36M0 10.6h36M0 14.3h36M0 18h36M0 21.7h36" />
      <rect width="14.4" height="12.9" fill="#3C3B6E" />
      <g fill="#FFFFFF">
        <circle cx="2" cy="2" r="0.65" />
        <circle cx="5.2" cy="2" r="0.65" />
        <circle cx="8.4" cy="2" r="0.65" />
        <circle cx="11.6" cy="2" r="0.65" />
        <circle cx="3.6" cy="4" r="0.65" />
        <circle cx="6.8" cy="4" r="0.65" />
        <circle cx="10" cy="4" r="0.65" />
        <circle cx="2" cy="6" r="0.65" />
        <circle cx="5.2" cy="6" r="0.65" />
        <circle cx="8.4" cy="6" r="0.65" />
        <circle cx="11.6" cy="6" r="0.65" />
        <circle cx="3.6" cy="8" r="0.65" />
        <circle cx="6.8" cy="8" r="0.65" />
        <circle cx="10" cy="8" r="0.65" />
        <circle cx="2" cy="10" r="0.65" />
        <circle cx="5.2" cy="10" r="0.65" />
        <circle cx="8.4" cy="10" r="0.65" />
        <circle cx="11.6" cy="10" r="0.65" />
      </g>
    </svg>
  );
}

interface LanguageSwitcherProps {
  className?: string;
  size?: 'sm' | 'md';
}

export function LanguageSwitcher({ className = '', size = 'sm' }: LanguageSwitcherProps) {
  const { language, setLanguage } = useLanguage();

  const isSmall = size === 'sm';

  return (
    <div 
      className={`inline-flex items-center bg-[#F5F0E6] p-1 rounded-full border border-[#D9B76A]/40 shadow-inner select-none ${className}`}
      role="group"
      aria-label="Pilihan Bahasa / Language Selection"
    >
      {/* Tombol Bahasa Indonesia */}
      <button
        type="button"
        onClick={() => setLanguage('id')}
        aria-pressed={language === 'id'}
        aria-label="Bahasa Indonesia"
        className={`flex items-center space-x-1.5 rounded-full transition-all duration-200 cursor-pointer font-bold ${
          isSmall ? 'px-2.5 py-1 text-[11px]' : 'px-3.5 py-1.5 text-xs'
        } ${
          language === 'id'
            ? 'bg-[#174B35] text-white shadow-md border border-[#D9B76A]/30 scale-[1.02]'
            : 'text-[#594A3B] hover:text-[#174B35] hover:bg-black/5'
        }`}
      >
        <FlagIndonesia className={isSmall ? "w-4 h-2.5" : "w-4.5 h-3"} />
        <span>ID</span>
      </button>

      {/* Tombol English (USA) */}
      <button
        type="button"
        onClick={() => setLanguage('en')}
        aria-pressed={language === 'en'}
        aria-label="English (USA)"
        className={`flex items-center space-x-1.5 rounded-full transition-all duration-200 cursor-pointer font-bold ${
          isSmall ? 'px-2.5 py-1 text-[11px]' : 'px-3.5 py-1.5 text-xs'
        } ${
          language === 'en'
            ? 'bg-[#174B35] text-white shadow-md border border-[#D9B76A]/30 scale-[1.02]'
            : 'text-[#594A3B] hover:text-[#174B35] hover:bg-black/5'
        }`}
      >
        <FlagUSA className={isSmall ? "w-4 h-2.5" : "w-4.5 h-3"} />
        <span>EN</span>
      </button>
    </div>
  );
}
