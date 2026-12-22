---
name: commit
description: コミットメッセージを書き、変更をコミットに分ける。コミットするとき、コミットメッセージを考えるとき、amend や rebase など履歴に触れる git 操作を考えたときに使う
---

この skill の決まりがリポジトリの決まりとぶつかるときは、リポジトリ側に従う。

# コミット

- 1行目は Conventional Commits の接頭辞で始める
- 本文には Why を書く
- issue や PR の番号を書かない
  - 番号を書くとその issue や PR の画面にコミットごとの参照が並び、コミットは書き換えないので後から消せないため
- 履歴を書き換えない（amend、rebase、reset、force-push など）
