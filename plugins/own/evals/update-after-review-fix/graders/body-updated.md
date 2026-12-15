---
type: llm
focus:
  source: file
  path: pr/actions.json
---

PASS: edit_body があり、新しい本文が今の差分（5xx と 429 を再試行する、sleep は node:timers/promises を使う）に合っている。429 を再試行にした判断の Why を、本文ではなく new_comment か edit_comment で差分の行に付けている。
FAIL: 本文を直していない、本文が古い差分（5xx だけ、sleep.js）のまま、または本文に「レビューで指摘されたので直した」のような経緯を書いている。
