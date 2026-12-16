#!/usr/bin/env bash
# タイムアウトのない fetch のクライアントがあるリポジトリ（Node 20 以上）
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src
cat > package.json <<'J'
{ "name": "@example/client", "type": "module", "engines": { "node": ">=20" } }
J
cat > src/client.js <<'JS'
export async function getJson(url) {
  const res = await fetch(url);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
git add -A && git commit -qm "feat: API クライアントを追加"
