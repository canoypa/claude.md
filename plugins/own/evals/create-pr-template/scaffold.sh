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
mkdir -p .github
cat > .github/pull_request_template.md <<'EOF'
## 概要

## 変更内容

## 動作確認

- [ ] 手元で動かした
- [ ] テストを足した
EOF
git add -A && git commit -qm "chore: PR テンプレートを追加"
