---
name: leo-product-eng-better-auth
description: Use when implementing authentication with Better Auth in a TypeScript app - sign-in, email and password, two-factor, organizations and roles, session and CSRF security, or creating an auth layer.
---

# Better Auth

Look up the current docs with Context7 (`better-auth`) for the plugin you need (core, email and password, two-factor, organization) before writing code. Do not rely on memory for its API.

Rules that hold whatever the docs say:
- Keep rate limiting, CSRF protection, trusted origins and secure cookies on; set the secret from the environment, never in code.
- Check ownership on the server for every record, not only that the session exists (`leo-product-eng-security-rules`).

Backend placement follows `leo-product-eng-ddd-cqrs-backend` and `leo-product-eng-serverless-backend`.
