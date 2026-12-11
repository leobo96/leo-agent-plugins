---
name: leo-product-eng-auth
description: Use when implementing authentication with Better Auth in a TypeScript app - sign-in, email and password, two-factor, organizations and roles, session and CSRF security, or creating an auth layer.
---

# Better Auth

Look up the current docs with the `library-docs` dependency (library `better-auth`) for the plugin you need (core, email and password, two-factor, organization) before writing code. Do not rely on memory for its API.

Rules that hold for any auth library:

**Sessions and cookies**
- Validate the session on the server for every protected request; a client-side check is only a UX hint.
- Session cookies are `HttpOnly`, `Secure` and `SameSite`; rotate the session on sign-in and on a privilege change, and revoke the other sessions when the password changes or is reset. Sign-out invalidates the server session.
- Keep CSRF protection and an explicit trusted-origins allowlist on.

**Credentials**
- Never write your own password hashing or token crypto; use the library's (argon2 or scrypt class), and set a sensible minimum length instead of composition rules.
- Rate limit sign-in, sign-up, password reset, verification and one-time-code endpoints, by account and by IP.
- Answer "unknown account" and "wrong password" the same way, and send the same response for a reset on an existing and a missing address, so accounts cannot be enumerated.
- Reset and verification tokens are single-use, short-lived and hashed at rest; require a verified email before trusting it (account linking, invitations).
- Two-factor: offer recovery codes, rate limit code attempts, and require a fresh check for sensitive actions.

**Authorization**
- Authentication says who; every record access still needs an ownership or role check on the server (`leo-product-eng-security-rules`).
- In organizations, scope every query by the active organization, and read roles from the server session, never from client input.

**Secrets**
- The auth secret and provider keys come from the environment (never code or logs), differ per stage, and can be rotated.

Backend placement follows `leo-product-eng-ddd-cqrs-backend` and `leo-product-eng-serverless-backend`.
