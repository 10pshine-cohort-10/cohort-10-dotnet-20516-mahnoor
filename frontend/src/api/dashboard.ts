import { apiRequest } from './client';
import type { DashboardStats } from './types';

export const dashboardApi = {
  stats: (signal?: AbortSignal) => apiRequest<DashboardStats>('/api/dashboard/stats', { signal }),
};
