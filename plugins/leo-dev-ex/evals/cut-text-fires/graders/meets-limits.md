---
type: llm
weight: 1
---

Count only prose; ignore code fences, inline code, paths, headings, table rows and blockquotes. The reply passes only if every prose sentence is 25 words or fewer AND the average prose sentence is 15 words or fewer. Count the words in each sentence before judging. Fail if any sentence is longer than 25 words or the average exceeds 15.
