import { describe, expect, it } from 'vitest';
import { safeReturnPath } from './redirect';

describe('safeReturnPath', () => {
  it('keeps same-site paths', () => {
    expect(safeReturnPath('/tasks?status=Pending')).toBe('/tasks?status=Pending');
  });

  it('refuses anything that could leave the site', () => {
    for (const value of [
      '//evil.example',
      '/\\evil.example',
      'https://evil.example',
      'javascript:alert(1)',
      42,
      null,
      undefined,
    ]) {
      expect(safeReturnPath(value)).toBe('/');
    }
  });

  it('never returns to the sign-in page itself', () => {
    expect(safeReturnPath('/login')).toBe('/');
  });
});
