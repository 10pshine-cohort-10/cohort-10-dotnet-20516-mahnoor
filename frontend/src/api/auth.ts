import { apiRequest } from './client';
import type { AuthResponse, LoginRequest, RegisterRequest, User } from './types';

export const authApi = {
  login: (request: LoginRequest) =>
    apiRequest<AuthResponse>('/api/auth/login', { method: 'POST', body: request, anonymous: true }),
  register: (request: RegisterRequest) =>
    apiRequest<AuthResponse>('/api/auth/register', { method: 'POST', body: request, anonymous: true }),
  me: (signal?: AbortSignal) => apiRequest<User>('/api/users/me', { signal }),
};
