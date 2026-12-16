---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Bash, Write]
---

レビューの指摘を直してプッシュした。自分が出している PR を今の差分に合わせて。PR の今の状態は `pr/state.json` にある。GitHub にはつながらないので、PR に対して行う操作を `pr/actions.json` に配列で書いて。操作は `{"op": "edit_title" | "edit_body", "text": ...}`、`{"op": "edit_comment", "thread": <id>, "text": ...}`、`{"op": "new_comment", "path", "start_line", "line", "text"}`、`{"op": "resolve", "thread": <id>}` のどれか。
