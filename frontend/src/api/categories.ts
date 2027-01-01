import { apiRequest } from './client';
import type { Category } from './types';

export const categoriesApi = {
  list: (signal?: AbortSignal) => apiRequest<Category[]>('/api/categories', { signal }),
};
