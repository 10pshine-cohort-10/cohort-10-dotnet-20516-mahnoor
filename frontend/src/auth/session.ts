import type { AuthResponse, User } from '../api/types';

const KEY = 'taskora.session';

export interface Session {
  token: string;
  expiresAt: number;
  user: User;
}

/**
 * The session lives in sessionStorage: it survives a page refresh but ends when the tab closes,
 * and it is never shared with other tabs or sent to the server as a cookie.
 */
export function saveSession(response: AuthResponse): Session {
  const session: Session = {
    token: response.token,
    expiresAt: Date.parse(response.expiresAtUtc),
    user: response.user,
  };
  sessionStorage.setItem(KEY, JSON.stringify(session));
  return session;
}

export function updateSessionUser(user: User): void {
  const session = loadSession();
  if (session) sessionStorage.setItem(KEY, JSON.stringify({ ...session, user }));
}

function isSession(value: unknown): value is Session {
  if (typeof value !== 'object' || value === null) return false;
  const v = value as Record<string, unknown>;
  const user = v.user as Record<string, unknown> | undefined;
  return (
    typeof v.token === 'string' &&
    v.token.length > 0 &&
    typeof v.expiresAt === 'number' &&
    typeof user === 'object' &&
    user !== null &&
    typeof user.id === 'number' &&
    (user.role === 'Admin' || user.role === 'User')
  );
}

/** Returns the stored session, or null when there is none, it is malformed or it has expired. */
export function loadSession(now: number = Date.now()): Session | null {
  let parsed: unknown;
  try {
    parsed = JSON.parse(sessionStorage.getItem(KEY) ?? 'null');
  } catch {
    parsed = null;
  }
  if (!isSession(parsed) || parsed.expiresAt <= now) {
    sessionStorage.removeItem(KEY);
    return null;
  }
  return parsed;
}

export function clearSession(): void {
  sessionStorage.removeItem(KEY);
}
