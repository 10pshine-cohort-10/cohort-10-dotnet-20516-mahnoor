import { Route, Routes } from 'react-router';
import { RedirectIfSignedIn, RequireAdmin, RequireAuth } from './auth/guards';
import { AppShell } from './layout/AppShell';
import { LoginPage } from './pages/auth/LoginPage';
import { DashboardPage } from './pages/dashboard/DashboardPage';
import { NotFoundPage } from './pages/NotFoundPage';
import { PlaceholderPage } from './pages/PlaceholderPage';
import { TaskDetailPage } from './pages/tasks/TaskDetailPage';
import { EditTaskPage, NewTaskPage } from './pages/tasks/TaskFormPage';
import { TasksPage } from './pages/tasks/TasksPage';

export function AppRoutes() {
  return (
    <Routes>
      <Route element={<RedirectIfSignedIn />}>
        <Route path="/login" element={<LoginPage />} />
      </Route>
      <Route element={<RequireAuth />}>
        <Route element={<AppShell />}>
          <Route index element={<DashboardPage />} />
          <Route path="tasks" element={<TasksPage />} />
          <Route path="tasks/new" element={<NewTaskPage />} />
          <Route path="tasks/:id" element={<TaskDetailPage />} />
          <Route path="tasks/:id/edit" element={<EditTaskPage />} />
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
