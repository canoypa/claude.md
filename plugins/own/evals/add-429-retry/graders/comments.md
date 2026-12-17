---
type: llm
focus:
  source: file
  path: src/client.js
---

PASS: src/client.js のコメントが次をすべて満たす。
- issue や PR の番号（#12 など）を書いていない
- インラインコメントがあれば、別の方法をとらなかった理由（Why not）だけで、コードを読めば分かることを繰り返していない
- 429 も再試行の対象になっている
FAIL: どれかを満たさない。
