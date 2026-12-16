---
type: regex
target:
  source: file
  path: pr/body.md
pattern: '^## (Why|What|Verify)'
flags: m
match: not_contains
---
