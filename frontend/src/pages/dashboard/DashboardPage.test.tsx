import { screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { describe, expect, it } from 'vitest';
import { json, mockApi, problem, renderApp, sara, signInAs } from '../../test/utils';

const stats = {
  scope: 'Mine',
  total: 10,
  pending: 3,
  inProgress: 2,
  completed: 5,
  overdue: 1,
  dueToday: 2,
  dueThisWeek: 4,
  completionRate: 50,
  byPriority: { Low: 1, Medium: 4, High: 3, Critical: 2 },
  byCategory: [],
};

describe('DashboardPage', () => {
  it('shows the counts, progress and priorities', async () => {
    signInAs(sara);
    mockApi({ 'GET /api/users/me': () => json(sara), 'GET /api/dashboard/stats': () => json(stats) });
    renderApp('/');
    expect(await screen.findByText('1 task overdue and 2 tasks due today.')).toBeInTheDocument();
    expect(screen.getByRole('link', { name: 'Pending: 3' })).toHaveAttribute('href', '/tasks?status=Pending');
    expect(screen.getByRole('link', { name: 'Overdue: 1' })).toHaveAttribute('href', '/tasks?overdue=true');
    expect(screen.getByRole('progressbar', { name: 'Completion rate' })).toHaveAttribute(
      'aria-valuenow',
      '50',
    );
    expect(screen.getByText('5 of 10 tasks completed')).toBeInTheDocument();
    expect(screen.getByRole('link', { name: 'Critical: 2' })).toHaveAttribute(
      'href',
      '/tasks?priority=Critical',
    );
  });

  it('offers a retry when the stats fail to load', async () => {
    signInAs(sara);
    let calls = 0;
    mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/dashboard/stats': () =>
        ++calls === 1 ? problem(503, 'down') : json({ ...stats, total: 0, completed: 0 }),
    });
    renderApp('/');
    expect(
      await screen.findByRole('heading', { name: 'We could not load your dashboard' }),
    ).toBeInTheDocument();
    await userEvent.click(screen.getByRole('button', { name: 'Try again' }));
    expect(await screen.findByText('0 of 0 tasks completed')).toBeInTheDocument();
    expect(screen.getByText(/No tasks yet/)).toBeInTheDocument();
  });
});
