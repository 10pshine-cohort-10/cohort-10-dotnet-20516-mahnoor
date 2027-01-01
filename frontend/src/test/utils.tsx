import { QueryClient, QueryClientProvider } from '@tanstack/react-query';
import { render } from '@testing-library/react';
import { MemoryRouter } from 'react-router';
import { vi } from 'vitest';
import { AppRoutes } from '../App';
import type { AuthResponse, User } from '../api/types';
import { AuthProvider } from '../auth/AuthProvider';
import { saveSession } from '../auth/session';

export const sara: User = {
  id: 2,
  fullName: 'Sara Ali',
  email: 'sara@example.com',
  role: 'User',
  createdAt: '2026-12-01T00:00:00Z',
};
export const ayesha: User = {
  id: 1,
  fullName: 'Ayesha Khan',
  email: 'admin@example.com',
  role: 'Admin',
  createdAt: '2026-11-01T00:00:00Z',
};

export function authResponse(user: User, minutes = 60): AuthResponse {
  return {
    token: `token-for-${user.id}`,
    expiresAtUtc: new Date(Date.now() + minutes * 60_000).toISOString(),
    user,
  };
}

export function signInAs(user: User) {
  saveSession(authResponse(user));
}

export function json(body: unknown, status = 200, headers: Record<string, string> = {}) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json', ...headers },
  });
}

export function problem(
  status: number,
  detail: string,
  extra: Record<string, unknown> = {},
  headers: Record<string, string> = {},
) {
  return new Response(JSON.stringify({ status, title: 'Error', detail, ...extra }), {
    status,
    headers: { 'Content-Type': 'application/problem+json', ...headers },
  });
}

type Handler = (url: string, init: RequestInit) => Response | Promise<Response>;

/** Replaces fetch with a router of handlers keyed by "METHOD /path". */
export function mockApi(handlers: Record<string, Handler>) {
  const fetchMock = vi.fn(async (input: RequestInfo | URL, init: RequestInit = {}) => {
    const url = typeof input === 'string' ? input : input.toString();
    const path = url.replace(/^https?:\/\/[^/]+/, '').split('?')[0] ?? '';
    const key = `${init.method ?? 'GET'} ${path}`;
    const handler = handlers[key];
    if (!handler) throw new Error(`Unexpected request: ${key}`);
    return handler(url, init);
  });
  vi.stubGlobal('fetch', fetchMock);
  return fetchMock;
}

export function renderApp(path = '/') {
  const queryClient = new QueryClient({ defaultOptions: { queries: { retry: false } } });
  return render(
    <QueryClientProvider client={queryClient}>
      <MemoryRouter initialEntries={[path]}>
        <AuthProvider>
          <AppRoutes />
        </AuthProvider>
      </MemoryRouter>
    </QueryClientProvider>,
  );
}
