## Summary
<!-- What does this PR change and why? -->

## Changes
-

## How to test
<!-- Steps, endpoints or screens a reviewer can use to verify the change. -->

## Screenshots
<!-- For UI changes. Delete if not applicable. -->

## Checklist
- [ ] `dotnet format --verify-no-changes`, `dotnet build` and `dotnet test` pass locally
- [ ] Frontend: `npm run lint`, `npm run typecheck`, `npm test` and `npm run build` pass
- [ ] New or changed behaviour is covered by tests
- [ ] No secrets, `bin/`, `obj/`, `logs/` or `node_modules/` committed
- [ ] Database changes are made through an EF Core migration
- [ ] New or changed migrations were applied to a real SQL Server with `dotnet ef database update`
- [ ] Deletes are soft deletes
- [ ] README / docs updated where needed
