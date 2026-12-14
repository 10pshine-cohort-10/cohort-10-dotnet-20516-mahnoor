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
in-memory database and do not run migrations):

```bash
dotnet ef database update -p src/TaskManagement.Api
```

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
