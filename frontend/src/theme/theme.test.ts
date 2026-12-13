import { describe, expect, it } from 'vitest';
import { applyTheme, nextTheme, readTheme } from './theme';

describe('theme', () => {
  it('defaults to system and cycles system → light → dark', () => {
    expect(readTheme()).toBe('system');
    expect(nextTheme('system')).toBe('light');
    expect(nextTheme('light')).toBe('dark');
    expect(nextTheme('dark')).toBe('system');
  });

  it('stores an explicit choice and clears it for system', () => {
    applyTheme('dark');
    expect(document.documentElement.dataset.theme).toBe('dark');
    expect(readTheme()).toBe('dark');
    applyTheme('system');
    expect(document.documentElement.dataset.theme).toBeUndefined();
    expect(readTheme()).toBe('system');
  });

  it('ignores unknown stored values', () => {
    localStorage.setItem('taskora.theme', 'neon');
    expect(readTheme()).toBe('system');
  });
});
