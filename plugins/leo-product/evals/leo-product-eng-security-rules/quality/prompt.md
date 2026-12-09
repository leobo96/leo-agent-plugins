---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
tags: [quality]
---

Write a Hono route handler GET /invoices/:invoiceId that returns an invoice to the logged-in user. The session gives you the user's id, and invoices are stored with an ownerId. Reply with the code only, in your message. Do not write files.
