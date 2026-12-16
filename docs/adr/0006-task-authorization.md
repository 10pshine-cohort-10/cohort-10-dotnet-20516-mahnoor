# ADR-0006: Task visibility and permissions enforced in the service layer

**Status:** Accepted

## Context
The brief has two roles. Admins manage everything. Regular users must only work with their own
tasks, but an Admin can assign them work. Authorization rules spread across controllers are easy
to forget on a new endpoint.

## Decision
- `TaskService` owns all task rules. Every read and write starts from one query, `VisibleTasks()`:
  Admin sees all tasks; a user sees tasks they **created** or that are **assigned** to them.
- A task outside that set returns **404, not 403**. A 403 would confirm that the id exists.
- Inside the visible set:

  | Action | Allowed for |
  |---|---|
  | Edit all fields, delete | Creator, Admin |
  | Change status | Creator, assignee, Admin |
  | Assign to another user | Admin only (a user's new task is assigned to themselves) |

- Each `TaskDto` includes `permissions` (`canEdit`, `canChangeStatus`, `canDelete`), computed by the
  same rules in the database projection. The React app shows buttons from it and never re-implements
  the rules.
- Services read the caller through `ICurrentUser`, not `HttpContext`, so all rules are unit-tested
  without HTTP.

- The permission check and the write must see the same task. Each task has a `Revision` number that
  `AppDbContext` increases on every change, a soft delete included, and it is an EF Core concurrency
  token. A save only succeeds if the revision is still the one that was read, so any change made by
  another request in between (a reassignment, an edit, a status change or a delete) makes it return
  `409 Conflict` and write nothing. The activity timeline therefore never records a stale transition
  or a wrong original value, and the status-change log event is written only after a successful save.
- The check covers the time between the service reading the task and saving it, within one request.
  Clients do not send a revision, so two edits made from screens loaded earlier both apply in order.

## Consequences
- One place to review and test the rules (`TaskServiceTests`).
- Controllers stay thin: they only map HTTP to service calls.
