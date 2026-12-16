#!/usr/bin/env bash
# 関心の違う2つの変更（README の誤字と、タイムアウトの追加）が混ざった作業ツリーを作る
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src
cat > README.md <<'MD'
# retry-client

HTTP クライアントのラッパー。インストールは `npm install @example/retyr-client`。
MD
cat > src/client.js <<'JS'
export async function getJson(url) {
  const res = await fetch(url);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
git add -A && git commit -qm "feat: API クライアントを追加"
sed -i.bak 's/retyr-client/retry-client/' README.md && rm README.md.bak
cat > src/client.js <<'JS'
export async function getJson(url, { timeoutMs = 10000 } = {}) {
  const res = await fetch(url, { signal: AbortSignal.timeout(timeoutMs) });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
