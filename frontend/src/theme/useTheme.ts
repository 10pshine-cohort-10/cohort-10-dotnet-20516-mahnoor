import { useCallback, useState } from 'react';
import { applyTheme, nextTheme, readTheme, type ThemeChoice } from './theme';

export function useTheme() {
  const [theme, setThemeState] = useState<ThemeChoice>(readTheme);
  const setTheme = useCallback((choice: ThemeChoice) => {
    applyTheme(choice);
    setThemeState(choice);
  }, []);
  const cycleTheme = useCallback(() => setTheme(nextTheme(readTheme())), [setTheme]);
  return { theme, setTheme, cycleTheme };
}
