# Contributing

## Branching

`main` is always releasable. All work happens on short-lived branches and reaches `main` through a pull request.

| Prefix | Use for | Example |
|---|---|---|
| `feature/` | New functionality | `feature/task-management` |
| `fix/` | Bug fixes | `fix/login-error-message` |
| `chore/` | Tooling, config, dependencies | `chore/update-packages` |
| `docs/` | Documentation only | `docs/architecture` |

New work starts on a new branch right away. It does not wait for the previous pull request to be merged.

## Commit messages

[Conventional Commits](https://www.conventionalcommits.org/): `<type>: <short summary>`, written in the imperative mood.

```
feat: add task assignment endpoint
fix: return 404 when task does not exist
test: cover soft delete of categories
docs: document authentication flow
chore: bump EF Core to 10.0.x
ci: cache NuGet packages
```

## Before opening a pull request

Run the same checks as CI (from `backend/`):

```bash
dotnet restore --locked-mode
dotnet format --no-restore --verify-no-changes
dotnet build --configuration Release
dotnet test
```

If the pull request adds or changes a migration, also apply it to a real SQL Server (CI tests use an
in-memory database and do not run migrations). Set up the SQL Server and the connection string as in the
README's [Local development](README.md#local-development) section first.

Use a **fresh, throwaway database** where the new or edited migration has not been applied yet. EF Core
records applied migrations by ID, so re-running `database update` on a database that already has an
edited migration skips it and tests nothing. Point the command at a new database name instead of
dropping your existing one (from `backend/`):

```bash
dotnet tool restore
dotnet ef database update -p src/TaskManagement.Api \
  --connection 'Server=localhost,1433;Database=TaskManagementDb_MigrationCheck;User Id=sa;Password=<SA_PASSWORD from .env>;TrustServerCertificate=True'
```

Keep the single quotes: inside double quotes the shell would expand characters such as `$` or `!` in the
password. Use an `SA_PASSWORD` without `$`, `'`, `"`, `;` or spaces, as `.env.example` explains, so the
value Compose gives SQL Server is the same one this command sends.

Delete the throwaway database afterwards. With the Docker database (run from the repository root; the
password is read inside the container, so you do not type it):

```bash
docker compose exec sqlserver bash -c '/opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -Q "DROP DATABASE IF EXISTS TaskManagementDb_MigrationCheck"'
```

With a local SQL Server, drop it in SQL Server Management Studio or with the same `DROP DATABASE` query.

Then:
1. Fill in the pull request template.
2. Comment `@coderabbitai review` if the automated review did not start.
3. Resolve every **Critical/High** finding (and preferably the minor ones) before requesting mentor review.

## Coding guidelines

- Async all the way: no `.Result` / `.Wait()`; pass `CancellationToken` through.
- Guard constructor and public method arguments (`ArgumentNullException.ThrowIfNull`).
- Depend on interfaces and register them in DI; never `new` up services.
- Return DTOs, never entities. Throw `AppException` subclasses for expected errors.
- Log with the `LogMessages` source-generated methods. Never log passwords, tokens or other secrets.
- Every new behaviour comes with tests.
