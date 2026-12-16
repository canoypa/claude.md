---
max_turns: 30
allowed_tools: [Read, Glob, Grep, Skill, Bash, Edit, Write]
---

issue #12 の対応で、src/client.js が 429 のときも再試行するようにして。前は 5xx だけだった。コミットはしないで。
