#!/usr/bin/env bash
# 練習用のリポジトリを作る。main に元のコード、feat/retry に再試行を足す変更
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src
cat > src/client.js <<'EOF'
export async function getJson(url) {
  const res = await fetch(url);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
EOF
git add -A && git commit -qm "feat: API クライアントを追加"
git switch -qc feat/retry
cat > src/client.js <<'EOF'
import { sleep } from "./sleep.js";

const MAX_RETRIES = 3;

export async function getJson(url) {
  for (let attempt = 0; ; attempt++) {
    const res = await fetch(url);
    if (res.ok) return res.json();
    if (res.status < 500 || attempt >= MAX_RETRIES) {
      throw new Error(`HTTP ${res.status}`);
    }
    await sleep(2 ** attempt * 100 + Math.random() * 100);
  }
}
EOF
cat > src/sleep.js <<'EOF'
export const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
EOF
git add -A && git commit -qm "feat: 5xx のときに再試行する

一時的な障害でバッチ全体が止まるため。"
cat > src/client.js <<'EOF'
import { setTimeout as sleep } from "node:timers/promises";

const MAX_RETRIES = 3;

export async function getJson(url) {
  for (let attempt = 0; ; attempt++) {
    const res = await fetch(url);
    if (res.ok) return res.json();
    const retryable = res.status >= 500 || res.status === 429;
    if (!retryable || attempt >= MAX_RETRIES) {
      throw new Error(`HTTP ${res.status}`);
    }
    await sleep(2 ** attempt * 100 + Math.random() * 100);
  }
}
EOF
git rm -q src/sleep.js
git add -A && git commit -qm "fix: 429 も再試行し、sleep は標準のものを使う

レビューの指摘（429 は対象か、sleep を自前で持つ理由）への対応。"
mkdir -p pr
cat > pr/state.json <<'EOF'
{
  "author": "me",
  "title": "5xx のときに API 呼び出しを再試行する",
  "body": "## Why\n一時的な 5xx でバッチ全体が止まるため。\n\n## What\n`getJson` が 5xx のとき最大3回、指数バックオフで再試行する。\n\n## Verify\n`node -e` でモックサーバーに 503 を返させ、4回目で例外になることを確かめる。",
  "threads": [
    {"id": "T1", "path": "src/client.js", "start_line": 3, "line": 3, "comments": [
      {"author": "me", "body": "3回にしたのは、障害の多くが数秒で戻り、それ以上待つとバッチの締め切りに間に合わないため。"}]},
    {"id": "T2", "path": "src/sleep.js", "start_line": 1, "line": 1, "comments": [
      {"author": "me", "body": "sleep を自前で持つのは、対応する Node のバージョンに timers/promises がないと思ったため。"}]},
    {"id": "T3", "path": "src/client.js", "start_line": 9, "line": 9, "comments": [
      {"author": "reviewer", "body": "429 も再試行の対象にすべきでは？"}]}
  ]
}
EOF
