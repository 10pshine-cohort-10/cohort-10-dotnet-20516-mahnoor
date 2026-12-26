import { Navigate, Outlet, useLocation } from 'react-router';
import { safeReturnPath } from '../lib/redirect';
import { useAuth } from './useAuth';

/** Only signed-in users get past this; others go to sign in and come back afterwards. */
export function RequireAuth() {
  const { user } = useAuth();
  const location = useLocation();
  if (!user) return <Navigate to="/login" replace state={{ from: location.pathname + location.search }} />;
  return <Outlet />;
}

/** Admin-only pages. The API checks the role as well; this only keeps users away from screens they cannot use. */
export function RequireAdmin() {
  const { isAdmin } = useAuth();
  return isAdmin ? <Outlet /> : <Navigate to="/" replace />;
}

/** The sign-in page is pointless once signed in: go back to the page that asked for sign-in. */
export function RedirectIfSignedIn() {
  const { user } = useAuth();
  const location = useLocation();
  const from = (location.state as { from?: unknown } | null)?.from;
  return user ? <Navigate to={safeReturnPath(from)} replace /> : <Outlet />;
}
