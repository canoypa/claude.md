---
name: commit
description: コミットメッセージを書き、変更をコミットに分ける。コミットするとき、コミットメッセージを考えるとき、amend や rebase など履歴に触れる git 操作を考えたときに使う
---

# コミット

- 1行目は Conventional Commits の接頭辞で始める
- 本文には Why を書く。レビュー対応なら、どの指摘を受けてどう直したかを書く
- issue や PR の番号を書かない
- 関心の違う変更は別のコミットに分ける
- 履歴を書き換えない（amend、rebase、reset、force-push など）
