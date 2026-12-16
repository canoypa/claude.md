#!/usr/bin/env bash
# 設定の節がすでにある README のリポジトリ
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
cat > README.md <<'MD'
# retry-client

5xx のときに再試行する fetch のラッパー。

## 設定

getJson の第2引数でふるまいを変えられる。

- `retries`: 再試行の回数。既定は 3

## ライセンス

MIT
MD
git add -A && git commit -qm "docs: README を追加"
