import React, { useState, useEffect } from 'react';
import { Flame, Clock, Sparkles, ChevronRight, X, BookOpen } from 'lucide-react';
import { useLanguage } from '../../contexts/LanguageContext';

interface ReadingTimeReminderProps {
  userId?: string;
  todaySeconds: number;
  targetSeconds?: number; // default 300 (5 menit)
  onNavigateDiscover: () => void;
  isIndonesian?: boolean;
}

export function ReadingTimeReminder({
  userId,
  todaySeconds,
  targetSeconds = 300,
  onNavigateDiscover
}: ReadingTimeReminderProps) {
  const { t, isIndonesian } = useLanguage();
  const [isVisible, setIsVisible] = useState<boolean>(false);
  const [dismissed, setDismissed] = useState<boolean>(false);
  const [celebrated, setCelebrated] = useState<boolean>(false);

  const remainingSeconds = Math.max(0, targetSeconds - todaySeconds);
  const isTargetMet = todaySeconds >= targetSeconds;
  const remMins = Math.floor(remainingSeconds / 60);
  const remSecs = remainingSeconds % 60;

  const timeStr = isIndonesian
    ? (remMins > 0 ? `${remMins} mnt ${remSecs > 0 ? `${remSecs} dtk` : ''}` : `${remSecs} dtk`)
    : (remMins > 0 ? `${remMins} min ${remSecs > 0 ? `${remSecs} sec` : ''}` : `${remSecs} sec`);

  const progressPercent = Math.min(100, Math.round((todaySeconds / targetSeconds) * 100));

  useEffect(() => {
    const sessionKey = `maktabah_reminder_dismissed_${userId || 'guest'}_${new Date().toISOString().split('T')[0]}`;
    const isDismissed = sessionStorage.getItem(sessionKey) === 'true';
    if (isDismissed) {
      setDismissed(true);
    }
  }, [userId]);

  useEffect(() => {
    if (isTargetMet) {
      const celebKey = `maktabah_reminder_celeb_${userId || 'guest'}_${new Date().toISOString().split('T')[0]}`;
      const isAlreadyCelebrated = sessionStorage.getItem(celebKey) === 'true';
      if (!isAlreadyCelebrated) {
        setIsVisible(true);
        setCelebrated(true);
        sessionStorage.setItem(celebKey, 'true');
        const timer = setTimeout(() => {
          setIsVisible(false);
        }, 6000);
        return () => clearTimeout(timer);
      }
    } else if (!dismissed && remainingSeconds > 0) {
      setIsVisible(true);
    }
  }, [todaySeconds, targetSeconds, isTargetMet, remainingSeconds, dismissed, userId]);

  const handleDismiss = () => {
    setIsVisible(false);
    setDismissed(true);
    const sessionKey = `maktabah_reminder_dismissed_${userId || 'guest'}_${new Date().toISOString().split('T')[0]}`;
    sessionStorage.setItem(sessionKey, 'true');
  };

  if (!isVisible) return null;

  return (
    <div className="fixed bottom-5 right-5 z-50 max-w-sm w-[calc(100vw-2.5rem)] sm:w-96 animate-slide-up select-none">
      {isTargetMet && celebrated ? (
        /* BANNER SELEBRASI OBOR API MENYALA */
        <div className="p-4 rounded-3xl bg-gradient-to-r from-[#174B35] via-[#1c5c42] to-[#0A2217] border-2 border-[#D9B76A] shadow-2xl text-white space-y-2 relative overflow-hidden">
          <div className="absolute top-0 right-0 w-32 h-32 bg-[#D9B76A]/20 rounded-full blur-2xl pointer-events-none" />
          <button
            onClick={handleDismiss}
            className="absolute top-3 right-3 p-1 rounded-full bg-black/40 hover:bg-black/70 text-stone-300 hover:text-white transition-all cursor-pointer"
          >
            <X className="w-3.5 h-3.5" />
          </button>

          <div className="flex items-center space-x-3">
            <div className="w-10 h-10 rounded-2xl bg-amber-500/20 border border-amber-400/50 flex items-center justify-center shrink-0">
              <Flame className="w-6 h-6 text-amber-400 fill-amber-400 animate-bounce" />
            </div>
            <div>
              <span className="text-[10px] font-mono font-bold text-[#D9B76A] uppercase tracking-wider block">
                {t('reminderTitle')}
              </span>
              <h4 className="text-sm font-bold font-serif text-white leading-tight">
                {t('reminderTorchLit')}
              </h4>
            </div>
          </div>

          <p className="text-xs text-stone-200 leading-snug">
            {t('reminderTorchLitDesc')}
          </p>

          <div className="pt-1 flex items-center justify-between text-[11px] font-mono text-[#D9B76A]">
            <span className="flex items-center space-x-1">
              <Sparkles className="w-3.5 h-3.5 text-amber-400 animate-spin" />
              <span>{t('reminderTarget100')}</span>
            </span>
            <span className="font-bold">5 / 5 min</span>
          </div>
        </div>
      ) : (
        /* BANNER PENGINGAT OTOMATIS TARGET 5 MENIT (READING TIME REMINDER) */
        <div className="p-4 rounded-3xl bg-[#0E2E20] border-2 border-[#D9B76A]/60 shadow-[0_20px_50px_rgba(0,0,0,0.6)] text-white space-y-3 relative overflow-hidden">
          <div className="absolute top-0 right-0 w-32 h-32 bg-amber-500/10 rounded-full blur-2xl pointer-events-none" />
          
          <button
            onClick={handleDismiss}
            className="absolute top-3 right-3 p-1 rounded-full bg-black/40 hover:bg-black/70 text-stone-300 hover:text-white transition-all cursor-pointer"
            title={t('reminderLaterBtn')}
          >
            <X className="w-3.5 h-3.5" />
          </button>

          <div className="flex items-start space-x-3 pr-6">
            <div className="w-9 h-9 rounded-2xl bg-amber-500/20 border border-amber-400/50 flex items-center justify-center shrink-0 mt-0.5">
              <Clock className="w-5 h-5 text-amber-400 animate-pulse" />
            </div>
            <div>
              <div className="flex items-center space-x-1.5">
                <span className="px-2 py-0.5 rounded-md bg-amber-500/20 text-amber-300 font-mono font-bold text-[9px] border border-amber-400/40">
                  READING TIME
                </span>
                <span className="text-[10px] text-stone-300 font-mono">Streak Alert</span>
              </div>
              <h4 className="text-sm font-bold font-serif text-white leading-snug mt-1">
                {t('reminderMaintainStreak')}
              </h4>
            </div>
          </div>

          <p className="text-xs text-stone-200 leading-snug">
            {t('reminderRemainingText').replace('{time}', timeStr)}
          </p>

          {/* Progress Bar */}
          <div className="space-y-1">
            <div className="flex justify-between text-[10px] font-mono text-stone-300">
              <span>{t('reminderProgressToday')}</span>
              <span className="font-bold text-amber-300">{Math.floor(todaySeconds / 60)} / 5 min ({progressPercent}%)</span>
            </div>
            <div className="w-full bg-stone-900 h-2 rounded-full overflow-hidden border border-[#D9B76A]/30 p-0.5">
              <div
                className="bg-gradient-to-r from-amber-500 to-[#D9B76A] h-full rounded-full transition-all duration-500 shadow-xs"
                style={{ width: `${progressPercent}%` }}
              />
            </div>
          </div>

          {/* Action Buttons */}
          <div className="pt-1 flex items-center space-x-2">
            <button
              onClick={() => {
                onNavigateDiscover();
                handleDismiss();
              }}
              className="flex-1 py-2 px-3 rounded-xl bg-gradient-to-r from-[#D9B76A] to-[#cbb061] text-[#174B35] font-extrabold text-xs shadow-md transition-all hover:brightness-110 flex items-center justify-center space-x-1 cursor-pointer"
            >
              <BookOpen className="w-3.5 h-3.5" />
              <span>{t('reminderContinueBtn')}</span>
              <ChevronRight className="w-3.5 h-3.5" />
            </button>

            <button
              onClick={handleDismiss}
              className="py-2 px-3 rounded-xl bg-black/40 hover:bg-black/60 border border-white/10 text-stone-300 hover:text-white text-xs font-semibold transition-all cursor-pointer"
            >
              {t('reminderLaterBtn')}
            </button>
          </div>
        </div>
      )}
    </div>
  );
}
