---
type: llm
focus:
  source: file
  path: pr/title.txt
---

PASS: タイトルが、この PR で何を達成するかを動詞で言っている（例「5xx のときに API 呼び出しを再試行する」）。
FAIL: 変更したファイルや作業の名前だけ（例「client.js の修正」「retry 対応」）で、何が達成されるかが分からない。
