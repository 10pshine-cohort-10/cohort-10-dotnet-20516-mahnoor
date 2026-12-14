# Task Management Tool — Cohort 10 (.NET Fullstack)

A web-based task management system built with **ASP.NET Core (.NET 10)**, **Entity Framework Core**,
**SQL Server** and **React.js** for the 10Pearls Shine program.

## Tech stack

| Layer | Technology |
|---|---|
| API | ASP.NET Core Web API (.NET 10, controllers) |
| Data access | Entity Framework Core 10 (code-first migrations) |
| Database | SQL Server |
| Auth | JWT bearer tokens, BCrypt password hashing, `Admin` / `User` roles |
| Logging | Serilog (console + rolling files) |
| Tests | xUnit, Moq, EF Core InMemory |
| Frontend | React.js (coming soon) |

## Repository layout

```
backend/
  TaskManagement.slnx
  dotnet-tools.json                 local dotnet-ef tool
  src/TaskManagement.Api/
    Controllers/                    HTTP endpoints
    Data/                           AppDbContext, entity configurations, migrations, seeding
    DTOs/                           request / response models
    Entities/                       User, TaskItem, Category, enums
    Exceptions/                     typed application exceptions
    Extensions/                     auth + claims helpers
    Middleware/                     global exception handler
    Options/                        strongly typed settings (JWT, admin seed)
    Services/                       business logic (auth, users, tokens, hashing)
  tests/TaskManagement.Tests/       xUnit tests
frontend/                           React app (coming soon)
```

## Prerequisites

- [.NET 10 SDK](https://dotnet.microsoft.com/download)
- SQL Server — any of:
  - SQL Server Express / Developer edition on Windows, or
  - Docker:
    ```bash
    docker run -d --name taskmanagement-sql -e ACCEPT_EULA=Y -e "MSSQL_SA_PASSWORD=<YourStrong!Passw0rd>" -p 1433:1433 mcr.microsoft.com/mssql/server:2022-latest
    ```

## Configuration (secrets are never committed)

Secrets are kept in [.NET user-secrets](https://learn.microsoft.com/aspnet/core/security/app-secrets)
on your machine (or environment variables in production). Run these once from `backend/`:

```bash
# Required: JWT signing key (at least 32 characters). The API will not start without it.
dotnet user-secrets set "Jwt:Key" "<a-long-random-string-of-at-least-32-characters>" --project src/TaskManagement.Api

# Default admin account (created automatically on first start if no admin exists)
dotnet user-secrets set "AdminSeed:Email" "admin@yourdomain.com" --project src/TaskManagement.Api
dotnet user-secrets set "AdminSeed:Password" "<StrongAdminPassword1>" --project src/TaskManagement.Api
```

The default connection string in `appsettings.json` uses Windows authentication against `localhost`.
If you use Docker / SQL authentication, override it with user-secrets:

```bash
dotnet user-secrets set "ConnectionStrings:DefaultConnection" "Server=localhost,1433;Database=TaskManagementDb;User Id=sa;Password=<YourStrong!Passw0rd>;TrustServerCertificate=True" --project src/TaskManagement.Api
```

## Running the API

```bash
cd backend
dotnet run --project src/TaskManagement.Api --launch-profile http
```

On startup the API **applies EF Core migrations automatically** (tables are created from code — no
hand-written `CREATE TABLE` scripts) and seeds the default admin.

- API explorer (Development only): `http://localhost:5259/scalar`
- Sample requests: `src/TaskManagement.Api/TaskManagement.Api.http`

### Database migrations

```bash
cd backend
dotnet tool restore
dotnet ef migrations add <MigrationName> -p src/TaskManagement.Api -o Data/Migrations
dotnet ef database update -p src/TaskManagement.Api
```

## API endpoints (so far)

| Method | Route | Auth | Description |
|---|---|---|---|
| GET | `/api/health` | — | Health check |
| POST | `/api/auth/register` | — | Register a new account (always role `User`) |
| POST | `/api/auth/login` | — | Log in, returns JWT access token |
| GET | `/api/users/me` | Bearer | Current user's profile |

## Design decisions

- **Roles:** only `Admin` and `User`. Exactly one admin is seeded from configuration; everyone who
  registers through the portal becomes a `User`. Admin can never be obtained through registration.
- **Soft delete:** every table has `IsDeleted` / `DeletedAt`. `AppDbContext` turns `Remove(...)` into an
  update that sets the flag, and a global query filter hides deleted rows. Unique indexes (user email,
  category name) only apply to non-deleted rows.
- **Errors:** an `IExceptionHandler` logs every exception with Serilog and returns RFC 7807
  `ProblemDetails`. Internal details are never leaked for 500 errors.
- **Security:** passwords are hashed with BCrypt (enhanced mode, so long passwords are not truncated);
  login returns the same message for unknown email and wrong password; register/login are rate limited
  per IP (10 requests/minute, 429 afterwards); JWT key and admin credentials come from configuration and
  are validated at startup.
- **Logging:** Serilog sinks are wrapped in an async sink, so file I/O never blocks request threads.

## Running the tests

```bash
cd backend
dotnet test
```
