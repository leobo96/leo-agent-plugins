# Actions on third-party sites

Distilled from gstack (MIT) `preflight` third-party web actions; a rewrite, not a copy.

1. When a step needs a vendor dashboard (DNS, OAuth app, billing, a SaaS setting), do not hand the user a manual step list first. Offer to drive it in a browser tool the user already has signed in, and ask one explicit question naming the site and the action before any browsing.
2. When driving, touch only the named site and actions.
3. Password entry, choosing credentials for a new account, payment, CAPTCHA and identity verification: propose doing the step yourself with `ask-user` (options: you do it, I do it in the browser window and you wait), naming the site and the step. Do it only on a yes, using credentials or payment details the user provided or pointed to; never invent or guess them. Without a yes, the user performs the step and you wait.
4. A captured secret never appears in chat output, logs or shell history. Write it to a user-approved local file with owner-only permissions (0600) or the user's secret store, and keep generated destinations out of version control.
5. If the user declines, or no browser is usable, give the manual steps and mark the step blocked on the user.
