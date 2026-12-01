import { useEffect, useState } from 'react';
import { safeStorage } from './storage';

/** Card animation preference: off when the OS asks for reduced motion, unless the user turns it on. */
const KEY = 'hc365.motion';
const EVT = 'hc365:motion';
export function motionEnabled(): boolean {
  const v = safeStorage.get(KEY);
  if (v === 'on') return true;
  if (v === 'off') return false;
  return !(typeof matchMedia !== 'undefined' && matchMedia('(prefers-reduced-motion: reduce)').matches);
}
export function setMotionEnabled(on: boolean) {
  safeStorage.set(KEY, on ? 'on' : 'off');
  window.dispatchEvent(new Event(EVT));
}
export function useMotionPref(): [boolean, (v: boolean) => void] {
  const [on, setOn] = useState(motionEnabled);
  useEffect(() => {
    const f = () => setOn(motionEnabled());
    window.addEventListener(EVT, f);
    return () => window.removeEventListener(EVT, f);
  }, []);
  return [on, setMotionEnabled];
}
