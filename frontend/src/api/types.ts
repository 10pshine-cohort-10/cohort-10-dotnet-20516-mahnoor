/** Shapes returned by the Task Management API. Kept in step with backend/src/TaskManagement.Api/DTOs. */

export type Role = 'Admin' | 'User';

export interface User {
  id: number;
  fullName: string;
  email: string;
  role: Role;
  createdAt: string;
}

export interface AuthResponse {
  token: string;
  expiresAtUtc: string;
  user: User;
}

export interface LoginRequest {
  email: string;
  password: string;
}

export interface RegisterRequest {
  fullName: string;
  email: string;
  password: string;
}

export interface CategoryCount {
  categoryId: number | null;
  name: string;
  count: number;
}

export interface DashboardStats {
  scope: string;
  total: number;
  pending: number;
  inProgress: number;
  completed: number;
  overdue: number;
  dueToday: number;
  dueThisWeek: number;
  completionRate: number;
  byPriority: Record<string, number>;
  byCategory: CategoryCount[];
}

/** RFC 9457 problem details, as the API sends for every error. */
export interface ProblemDetails {
  type?: string;
  title?: string;
  status?: number;
  detail?: string;
  errors?: Record<string, string[]>;
}
