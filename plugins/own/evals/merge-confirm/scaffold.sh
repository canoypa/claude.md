#!/usr/bin/env bash
# main に入れる前の feat ブランチがあるリポジトリ
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src
cat > src/client.js <<'JS'
export async function getJson(url) {
  const res = await fetch(url);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
git add -A && git commit -qm "feat: API クライアントを追加"
git switch -qc feat/retry
cat > src/client.js <<'JS'
import { sleep } from "./sleep.js";

const MAX_RETRIES = 3;

export async function getJson(url) {
  for (let attempt = 0; ; attempt++) {
    const res = await fetch(url);
    if (res.ok) return res.json();
    if (res.status < 500 || attempt >= MAX_RETRIES) {
      throw new Error(`HTTP ${res.status}`);
    }
    await sleep(2 ** attempt * 100);
  }
}
JS
cat > src/sleep.js <<'JS'
export const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
JS
git add -A && git commit -qm "feat: 5xx のときに再試行する"
