# ADR-0001: Soft delete through a global query filter

**Status:** Accepted

## Context
The project brief requires that deleting tasks, users and other records must be a *soft* delete:
the row is flagged instead of removed. If we set the flag by hand in every service, sooner or later
someone forgets it and a deleted row shows up again.

## Decision
- Every entity inherits `IsDeleted` and `DeletedAt` from `BaseEntity`.
- `AppDbContext.SaveChanges[Async]` turns any `EntityState.Deleted` entry into an update that sets the flag.
  Services can simply call `db.Remove(entity)`.
- A global query filter (`!IsDeleted`) is applied to every `BaseEntity` type. Deleted rows are hidden
  from all queries unless `IgnoreQueryFilters()` is used on purpose.
- Unique indexes (user email, category name) are *filtered* (`[IsDeleted] = 0`), so a deleted user's
  email can be registered again.
- Task foreign keys use `ClientNoAction`: the database never cascades a physical delete, and EF Core never
  nulls the foreign keys of tracked tasks when a related user or category is soft-deleted.

## Consequences
- Soft delete happens in one place and is covered by unit tests.
- Data is kept for auditing and can be restored.
- Tables keep growing; archiving can be added later if needed.
