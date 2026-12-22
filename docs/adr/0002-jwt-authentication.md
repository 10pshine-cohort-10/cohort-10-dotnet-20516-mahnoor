# ADR-0002: Stateless JWT authentication with two roles

**Status:** Accepted

## Context
The React SPA and the API are separate applications. The brief needs registration, login and
role-based access, and the mentors require exactly two roles: `Admin` and `User`.

## Decision
- Passwords are hashed with **BCrypt** in enhanced mode (SHA-384 pre-hash), so long or multi-byte
  passwords are not truncated at BCrypt's 72-byte limit.
- Register/login are **rate limited** per client IP (default 10 requests/minute), which throttles
  brute-force attempts before any password verification happens.
- On login the API issues a signed **JWT** (HMAC-SHA256) with `sub`, `email`, `name` and `role` claims.
  The SPA sends it as `Authorization: Bearer <token>`.
- Self-registration always produces the `User` role. A **single Admin** is seeded at startup from
  configuration (`AdminSeed:Email` / `AdminSeed:Password`). No endpoint can grant Admin.
- The signing key is **never committed**. `JwtOptions` is validated on startup: the app refuses to run
  without a key of at least 32 characters.
- On **login**, an unknown email and a wrong password return the same 401 message, so the login
  endpoint does not reveal which emails are registered. Registration does answer `409` for an email
  that is already taken (users need to know why sign-up failed), so it can reveal registered emails.
  Both endpoints are rate limited per IP (10 requests per minute by default), which slows bulk email
  checks but does not prevent them over time or from many IPs.

- Login accepts passwords of up to 128 characters, which bounds the cost of password hashing. The
  seeder refuses a longer `AdminSeed:Password`. An admin that was seeded with a longer password before
  this limit existed can be recovered with `AdminSeed:ResetPassword=true` (see the README).

## Consequences
- The API is stateless and scales horizontally. No server-side session store is needed.
- Pure JWTs cannot be revoked before they expire. This is solved by a per-user token version,
  see [ADR-0005](0005-token-revocation.md). Expiry stays short (60 minutes by default).
