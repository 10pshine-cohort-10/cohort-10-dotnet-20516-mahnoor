import { Route, Routes } from 'react-router';
import { RedirectIfSignedIn, RequireAdmin, RequireAuth } from './auth/guards';
import { AppShell } from './layout/AppShell';
import { LoginPage } from './pages/auth/LoginPage';
import { DashboardPage } from './pages/dashboard/DashboardPage';
import { NotFoundPage } from './pages/NotFoundPage';
import { PlaceholderPage } from './pages/PlaceholderPage';

export function AppRoutes() {
  return (
    <Routes>
      <Route element={<RedirectIfSignedIn />}>
        <Route path="/login" element={<LoginPage />} />
      </Route>
      <Route element={<RequireAuth />}>
        <Route element={<AppShell />}>
          <Route index element={<DashboardPage />} />
          <Route
            path="tasks"
            element={
              <PlaceholderPage title="Tasks" description="Every task you can see, as a board or a list." />
            }
          />
          <Route
            path="profile"
            element={<PlaceholderPage title="Profile" description="Your name, password and activity." />}
          />
          <Route element={<RequireAdmin />}>
            <Route
              path="admin"
              element={<PlaceholderPage title="Admin" description="Manage users and categories." />}
            />
          </Route>
          <Route path="*" element={<NotFoundPage />} />
        </Route>
      </Route>
    </Routes>
  );
}
