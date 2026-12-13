import { describe, expect, it } from 'vitest';
import { authResponse, sara } from '../test/utils';
import { clearSession, loadSession, saveSession, updateSessionUser } from './session';

describe('session', () => {
  it('saves and loads a session', () => {
    saveSession(authResponse(sara));
    expect(loadSession()?.user.fullName).toBe('Sara Ali');
    expect(loadSession()?.token).toBe('token-for-2');
  });

  it('uses sessionStorage, not localStorage', () => {
    saveSession(authResponse(sara));
    expect(localStorage.length).toBe(0);
    expect(sessionStorage.getItem('taskora.session')).not.toBeNull();
  });

  it('drops an expired session', () => {
    saveSession(authResponse(sara, -1));
    expect(loadSession()).toBeNull();
    expect(sessionStorage.getItem('taskora.session')).toBeNull();
  });

  it('drops malformed or tampered data', () => {
    sessionStorage.setItem('taskora.session', '{not json');
    expect(loadSession()).toBeNull();
    sessionStorage.setItem(
      'taskora.session',
      JSON.stringify({ token: 't', expiresAt: Date.now() + 60_000, user: { id: 1, role: 'SuperAdmin' } }),
    );
    expect(loadSession()).toBeNull();
  });

  it('updates the stored user and clears the session', () => {
    saveSession(authResponse(sara));
    updateSessionUser({ ...sara, fullName: 'Sara Khan' });
    expect(loadSession()?.user.fullName).toBe('Sara Khan');
    clearSession();
    expect(loadSession()).toBeNull();
    updateSessionUser(sara);
    expect(loadSession()).toBeNull();
  });
});
