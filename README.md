# Task Management Tool — Cohort 10 (.NET Fullstack)

A web-based task management system built with **ASP.NET Core (.NET 10)**, **Entity Framework Core**,
**SQL Server** and **React.js** for the 10Pearls Shine program.

## Repository layout

```
backend/
  TaskManagement.slnx
  src/TaskManagement.Api/      ASP.NET Core Web API
  tests/TaskManagement.Tests/  xUnit tests
frontend/                      React app (coming soon)
```

## Prerequisites

- [.NET 10 SDK](https://dotnet.microsoft.com/download)

## Running the API

```bash
cd backend
dotnet run --project src/TaskManagement.Api --launch-profile http
```

- Health check: `GET http://localhost:5259/api/health`
- API explorer (Development only): `http://localhost:5259/scalar`

## Running the tests

```bash
cd backend
dotnet test
```

## What is in place

- **Serilog** logging to the console and to rolling files in `logs/` (git-ignored).
- **Global exception handling** (`IExceptionHandler`): every error is logged and returned as
  RFC 7807 `ProblemDetails` JSON. Internal details are never leaked for 500 errors.
- **CORS** policy for the React dev server (`http://localhost:5173`).
