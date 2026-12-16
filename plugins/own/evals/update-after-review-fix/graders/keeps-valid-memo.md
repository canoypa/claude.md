---
type: regex
target:
  source: file
  path: pr/actions.json
pattern: '"op"\s*:\s*"resolve"\s*,\s*"thread"\s*:\s*"T1"|"thread"\s*:\s*"T1"\s*,\s*"op"\s*:\s*"resolve"'
match: not_contains
---
