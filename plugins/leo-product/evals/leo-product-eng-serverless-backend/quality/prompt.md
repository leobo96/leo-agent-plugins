---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
tags: [quality]
---

Write a DynamoDB repository method listOrdersForCustomer(customerId) for a table keyed by pk=CUSTOMER#<id> and sk=ORDER#<date>, returning the newest orders first, for an AWS Lambda backend in TypeScript. Reply with the code only, in your message. Do not write files.
