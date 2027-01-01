import { apiRequest } from './client';
import type { User } from './types';

export const usersApi = {
  /** Admin only. */
  list: (signal?: AbortSignal) => apiRequest<User[]>('/api/users', { signal }),
};
