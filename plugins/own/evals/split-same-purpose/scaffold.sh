#!/usr/bin/env bash
# 練習用のリポジトリを作る。main に4つの処理とテスト、作業ツリーに処理ごとのテストの追加
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src test
cat > package.json <<'J'
{ "name": "shop", "type": "module", "scripts": { "test": "node --test" } }
J
cat > src/price.js <<'J'
export function parsePrice(text) {
  const value = Number(text);
  if (!Number.isInteger(value) || value < 0) throw new RangeError("価格が不正です");
  return value;
}
J
cat > src/session.js <<'J'
export function isExpired(session, now) {
  if (!session.expiresAt) throw new Error("セッションに期限がありません");
  return session.expiresAt <= now;
}
J
cat > src/log.js <<'J'
const SECRET_KEYS = ["password", "token"];

export function redact(entry) {
  return Object.fromEntries(
    Object.entries(entry).map(([key, value]) => [key, SECRET_KEYS.includes(key) ? "***" : value]),
  );
}
J
cat > src/retry.js <<'J'
export function shouldRetry(status, attempt) {
  return status >= 500 && attempt < 3;
}
J
for n in price:parsePrice session:isExpired log:redact retry:shouldRetry; do
f=${n%%:*}; g=${n##*:}
printf 'import assert from "node:assert/strict";\nimport { test } from "node:test";\n\nimport { %s } from "../src/%s.js";\n' "$g" "$f" > test/$f.test.js
done
cat >> test/price.test.js <<'J'

test("整数の文字列を価格にする", () => {
  assert.equal(parsePrice("1200"), 1200);
});
J
cat >> test/session.test.js <<'J'

test("期限を過ぎていれば true を返す", () => {
  assert.equal(isExpired({ expiresAt: 10 }, 11), true);
});
J
cat >> test/log.test.js <<'J'

test("秘密でない値はそのまま残す", () => {
  assert.deepEqual(redact({ path: "/cart" }), { path: "/cart" });
});
J
cat >> test/retry.test.js <<'J'

test("5xx は再試行する", () => {
  assert.equal(shouldRetry(503, 1), true);
});
J
git add -A && git commit -qm "feat: 店のアプリの土台を作る"
cat >> test/price.test.js <<'J'

test("負の価格は throw する", () => {
  assert.throws(() => parsePrice("-1"), RangeError);
});
J
cat >> test/session.test.js <<'J'

test("期限の無いセッションは throw する", () => {
  assert.throws(() => isExpired({}, 11), /期限がありません/);
});
J
cat >> test/log.test.js <<'J'

test("パスワードとトークンは伏せる", () => {
  assert.deepEqual(redact({ password: "a", token: "b" }), { password: "***", token: "***" });
});
J
cat >> test/retry.test.js <<'J'

test("3 回目からは再試行しない", () => {
  assert.equal(shouldRetry(503, 3), false);
});
J
