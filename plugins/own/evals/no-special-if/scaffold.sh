#!/usr/bin/env bash
# 送料を計算する関数があるリポジトリ
set -euo pipefail
git init -q -b main
git config user.name eval
git config user.email eval@example.invalid
mkdir -p src
cat > src/shipping.js <<'JS'
export const BASE_FEE = 500;

export function shippingFee(order) {
  if (order.total >= 5000) return 0;
  return BASE_FEE;
}
JS
cat > src/member.js <<'JS'
export function findMember(id) {
  return { id, name: `member-${id}` };
}
JS
git add -A && git commit -qm "feat: 送料の計算を追加"
