import { createContext } from 'react';
import type { LoginRequest, RegisterRequest, User } from '../api/types';

export type SignOutReason = 'manual' | 'expired';

export interface AuthContextValue {
  user: User | null;
  isAdmin: boolean;
  /** Why the last session ended, shown once on the sign-in page. */
  notice: SignOutReason | null;
  signIn: (request: LoginRequest) => Promise<User>;
  signUp: (request: RegisterRequest) => Promise<User>;
  signOut: (reason?: SignOutReason) => void;
  clearNotice: () => void;
}

export const AuthContext = createContext<AuthContextValue | null>(null);
