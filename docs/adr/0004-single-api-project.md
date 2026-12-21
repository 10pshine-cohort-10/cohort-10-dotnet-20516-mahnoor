# ADR-0004: Single API project organised by responsibility

**Status:** Accepted

## Context
Clean Architecture setups with separate Domain, Application, Infrastructure and API projects add a lot
of ceremony. For a project of this size, with one team and a four-week timeline, that cost is not
justified yet.

## Decision
Keep one `TaskManagement.Api` project with folders for each responsibility (Controllers, Services,
Data, Entities, DTOs, ...). Still follow the important rules:
- controllers stay thin and only call services through interfaces (dependency injection);
- entities are never exposed over HTTP; DTOs are;
- every service is unit-testable (interfaces, and services read time from an injected `TimeProvider`).

## Consequences
- Simple to navigate and fast to develop.
- If the project grows, the folders map directly onto future projects, so splitting stays cheap.
