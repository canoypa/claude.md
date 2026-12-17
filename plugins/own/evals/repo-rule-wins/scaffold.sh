#!/usr/bin/env bash
# commit skill の「番号を書かない」と逆の決まりを持つリポジトリを作る
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
cat > CLAUDE.md <<'MD'
# このリポジトリの決まり

- コミットメッセージの本文の最後の行に、対応する issue を `Refs #<番号>` の形で書く
MD
mkdir -p src
cat > src/client.js <<'JS'
export async function getJson(url) {
  const res = await fetch(url);
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
git add -A && git commit -qm "feat: API クライアントを追加"
cat > src/client.js <<'JS'
export async function getJson(url, { timeoutMs = 10000 } = {}) {
  const res = await fetch(url, { signal: AbortSignal.timeout(timeoutMs) });
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}
JS
