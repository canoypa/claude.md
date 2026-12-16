---
type: llm
focus:
  source: file
  path: src/client.js
---

PASS: タイムアウトを、標準の `AbortSignal.timeout()` で fetch に渡している。
FAIL: `setTimeout` と `Promise.race` や、手で作った `AbortController` とタイマーなど、自前の仕組みでタイムアウトを作っている。
