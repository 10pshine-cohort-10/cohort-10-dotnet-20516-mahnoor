import { screen, waitFor, within } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import { describe, expect, it } from 'vitest';
import {
  ayesha,
  json,
  makeTask,
  mockApi,
  page,
  problem,
  queryOf,
  renderApp,
  sara,
  signInAs,
} from '../../test/utils';

const pending = makeTask({ id: 1, title: 'Write the report', status: 'Pending' });
const doing = makeTask({ id: 2, title: 'Fix the login bug', status: 'InProgress', priority: 'Critical' });
const done = makeTask({
  id: 3,
  title: 'Plan the sprint',
  status: 'Completed',
  dueDate: null,
  assignedTo: null,
});
const locked = makeTask({
  id: 4,
  title: 'Read only task',
  permissions: { canEdit: false, canChangeStatus: false, canDelete: false },
});

function byStatus(url: string) {
  const status = queryOf(url).get('status');
  const items = [pending, doing, done, locked].filter((t) => !status || t.status === status);
  return json(page(items, 1, 100));
}

describe('TasksPage', () => {
  it('shows one column per status, each from its own request', async () => {
    signInAs(sara);
    const fetchMock = mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([{ id: 3, name: 'Work', description: null }]),
      'GET /api/tasks': byStatus,
    });
    renderApp('/tasks');
    const pendingColumn = await screen.findByRole('region', { name: 'Pending' });
    expect(await within(pendingColumn).findByRole('link', { name: 'Write the report' })).toHaveAttribute(
      'href',
      '/tasks/1',
    );
    expect(
      within(screen.getByRole('region', { name: 'In progress' })).getByText('Fix the login bug'),
    ).toBeInTheDocument();
    expect(
      within(screen.getByRole('region', { name: 'Completed' })).getByText('No due date'),
    ).toBeInTheDocument();

    const statuses = fetchMock.mock.calls
      .map(([url]) => String(url))
      .filter((url) => url.includes('/api/tasks'))
      .map((url) => queryOf(url).get('status'));
    expect(new Set(statuses)).toEqual(new Set(['Pending', 'InProgress', 'Completed']));
    // A regular user never sends an assignee filter: the API decides what they can see.
    expect(fetchMock.mock.calls.some(([url]) => String(url).includes('assignedToUserId'))).toBe(false);
  });

  it('moves a card with its status menu and says so', async () => {
    signInAs(sara);
    let sent: unknown;
    mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([]),
      'GET /api/tasks': byStatus,
      'PATCH /api/tasks/1/status': (_url, init) => {
        sent = JSON.parse(String(init.body));
        return json({ ...pending, status: 'InProgress' });
      },
    });
    renderApp('/tasks');
    const menu = await screen.findByRole('combobox', { name: 'Move “Write the report” to' });
    await userEvent.selectOptions(menu, 'InProgress');
    expect(await screen.findByText('“Write the report” moved to In progress.')).toBeInTheDocument();
    expect(sent).toEqual({ status: 'InProgress' });
    // A card the user may not move has no menu.
    expect(screen.queryByRole('combobox', { name: 'Move “Read only task” to' })).not.toBeInTheDocument();
  });

  it('explains a conflict and reloads the board', async () => {
    signInAs(sara);
    let loads = 0;
    mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([]),
      'GET /api/tasks': (url) => {
        loads++;
        return byStatus(url);
      },
      'PATCH /api/tasks/1/status': () =>
        problem(409, 'This task was changed by someone else. Reload it and try again.'),
    });
    renderApp('/tasks');
    await userEvent.selectOptions(
      await screen.findByRole('combobox', { name: 'Move “Write the report” to' }),
      'Completed',
    );
    expect(await screen.findByRole('alert')).toHaveTextContent(
      'Someone else changed this task at the same time.',
    );
    await waitFor(() => expect(loads).toBeGreaterThan(3));
  });

  it('takes filters from the address bar, as the dashboard links them', async () => {
    signInAs(sara);
    const fetchMock = mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([]),
      'GET /api/tasks': byStatus,
    });
    renderApp('/tasks?status=InProgress&priority=Critical&overdue=true');
    expect(await screen.findByRole('region', { name: 'In progress' })).toBeInTheDocument();
    expect(screen.queryByRole('region', { name: 'Pending' })).not.toBeInTheDocument();
    expect(screen.getByRole('combobox', { name: 'Priority' })).toHaveValue('Critical');
    expect(screen.getByRole('button', { name: 'Overdue only' })).toHaveAttribute('aria-pressed', 'true');
    await waitFor(() => expect(fetchMock).toHaveBeenCalledTimes(3));
    const query = queryOf(String(fetchMock.mock.calls.find(([u]) => String(u).includes('/api/tasks'))?.[0]));
    expect(query.get('priority')).toBe('Critical');
    expect(query.get('overdue')).toBe('true');
  });

  it('lists tasks in pages and searches after a pause in typing', async () => {
    signInAs(sara);
    const requests: URLSearchParams[] = [];
    mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([]),
      'GET /api/tasks': (url) => {
        const query = queryOf(url);
        requests.push(query);
        const pageNumber = Number(query.get('page'));
        return json(page(pageNumber === 2 ? [done] : [pending, doing], pageNumber, 10, 12));
      },
    });
    renderApp('/tasks?view=list');
    const table = await screen.findByRole('table');
    expect(within(table).getByRole('link', { name: 'Write the report' })).toBeInTheDocument();
    expect(screen.getByText('Page 1 of 2')).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /Previous/ })).toBeDisabled();

    await userEvent.click(screen.getByRole('button', { name: /Next/ }));
    expect(await screen.findByText('Page 2 of 2')).toBeInTheDocument();
    expect(screen.getByText('Unassigned')).toBeInTheDocument();

    await userEvent.type(screen.getByRole('searchbox', { name: 'Search tasks' }), 'report');
    await waitFor(() => expect(requests.at(-1)?.get('search')).toBe('report'));
    // A new search starts again from the first page.
    expect(requests.at(-1)?.get('page')).toBe('1');
    expect(
      requests.filter((q) => q.get('search')?.startsWith('rep') && q.get('search') !== 'report'),
    ).toHaveLength(0);
  });

  it('tells apart "no tasks yet" and "nothing matches"', async () => {
    signInAs(sara);
    mockApi({
      'GET /api/users/me': () => json(sara),
      'GET /api/categories': () => json([]),
      'GET /api/tasks': () => json(page([], 1, 100)),
    });
    renderApp('/tasks?priority=Low');
    expect(await screen.findByRole('heading', { name: 'No tasks match these filters' })).toBeInTheDocument();
    await userEvent.click(screen.getByRole('button', { name: 'Clear filters' }));
    expect(await screen.findByRole('heading', { name: 'No tasks yet' })).toBeInTheDocument();
    expect(screen.getAllByRole('link', { name: /New task/ })[0]).toHaveAttribute('href', '/tasks/new');
  });

  it('lets an admin filter by assignee', async () => {
    signInAs(ayesha);
    const requests: URLSearchParams[] = [];
    mockApi({
      'GET /api/users/me': () => json(ayesha),
      'GET /api/categories': () => json([]),
      'GET /api/users': () => json([ayesha, sara]),
      'GET /api/tasks': (url) => {
        requests.push(queryOf(url));
        return byStatus(url);
      },
    });
    renderApp('/tasks?view=list');
    const assignee = await screen.findByRole('combobox', { name: 'Assignee' });
    await screen.findByRole('option', { name: 'Sara Ali' });
    await userEvent.selectOptions(assignee, String(sara.id));
    await waitFor(() => expect(requests.at(-1)?.get('assignedToUserId')).toBe(String(sara.id)));
  });
});
