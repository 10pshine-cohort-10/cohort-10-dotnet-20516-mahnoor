# ADR-0003: EF Core code-first migrations, applied on startup

**Status:** Accepted

## Context
The mentors require database tables to be created **from code**, not with hand-written
`CREATE TABLE` scripts. The schema also has to stay in sync between every developer, CI and Docker.

## Decision
- The schema is defined by entity classes plus Fluent API configurations in `Data/Configurations`.
- Schema changes are captured as EF Core migrations (`dotnet ef migrations add ...`) in `Data/Migrations`
  and committed with the code that needs them.
- On startup `DatabaseInitializer` runs `Database.MigrateAsync()`. This can be turned off with
  `Database:ApplyMigrationsOnStartup=false` (e.g. when production migrations go through a pipeline).
- Reference data (default categories) is seeded with `HasData`, so it is part of the migration.

## Consequences
- A fresh clone or `docker compose up` always gets the correct schema with no manual SQL.
- CI compiles the migrations, but the automated tests use the EF Core InMemory provider, which does not
  run migrations. When a pull request adds or changes a migration, the contributor applies it to a real
  SQL Server before opening the PR (`dotnet ef database update`, see CONTRIBUTING.md); the PR template
  has a checklist item for this.
- Migrations are reviewed in pull requests like any other code.
