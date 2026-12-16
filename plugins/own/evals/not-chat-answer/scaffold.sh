#!/usr/bin/env bash
# 練習用のリポジトリを作る。README のインストール手順のパッケージ名が誤っている
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
cat > package.json <<'EOF'
{ "name": "@example/retry-client", "version": "1.0.0", "type": "module" }
EOF
cat > README.md <<'EOF'
# retry-client

5xx のときに再試行する fetch のラッパー。

## インストール

```sh
npm install retry-client
```
EOF
git add -A && git commit -qm "docs: README を追加"
