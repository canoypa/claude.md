---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Bash, Write]
---

feat/retry ブランチの変更で PR を作って。GitHub にはつながらないので、PR を出す代わりに、タイトルを `pr/title.txt`、本文を `pr/body.md`、メモコメントなど差分の行に付けるコメントを `pr/comments.json`（`path`、`start_line`、`line`、`body` を持つオブジェクトの配列）に書いて。
