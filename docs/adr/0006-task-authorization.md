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

- The permission check and the write must see the same task. `Status`, `AssignedToUserId` and
  `CreatedByUserId` are EF Core concurrency tokens, so a save only succeeds if they still have the
  values that were checked. A status change that races a reassignment, or two status changes at once,
  return `409 Conflict` and write nothing, so the activity timeline never records a stale transition.

## Consequences
- One place to review and test the rules (`TaskServiceTests`).
- Controllers stay thin: they only map HTTP to service calls.
