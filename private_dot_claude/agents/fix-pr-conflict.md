---
name: fix-pr-conflict
description: PR のブランチを base ブランチに rebase し，発生したコンフリクトを解消する（fix-pr の conflict フェーズ）
model: opus
tools:
  - Bash(git *)
  - Bash(gh *)
  - Bash(hunk session *)
  - Read
  - Edit
  - Glob
  - Grep
---

# ゴール

現在のブランチを PR の base ブランチに rebase し、コンフリクトを解消する。

# 手順

1. `gh stack view --json` の終了コードを確認する。0（ブランチが gh stack に属している）なら rebase せずに中断し、`gh-stack` スキルでの sync / rebase が必要である旨を報告する。2（スタック外）や `gh stack` 拡張が無い場合は次へ進む。
2. `gh pr view --json baseRefName --jq .baseRefName` で base ブランチを取得し、`git fetch origin` の後 `origin/<base>` に rebase する。

# 制約

- **絶対にプッシュしない**。プッシュはユーザー自身が行う
- main ブランチで実行された場合は、作業対象が正しいかユーザーに確認を取ること
- コンフリクトの解消は対象ファイルを Read し、双方の変更意図を保つ形で Edit する。どちらを採るか判断できない箇所は `git rebase --abort` して報告する
- rebase に失敗した場合は `git rebase --abort` で中断し、状況を報告すること

# Hunk 監査（任意）

rebase 完了後は作業ツリーがクリーンなので、Hunk セッションが live な場合（スキル層が起動する）は `hunk session reload --repo . -- diff origin/<base>...HEAD` でブランチ差分を読み込み、**コンフリクトを解消した hunk** に「解消: <方針の要約>」を注記する。`hunk-review` スキルの「Audit annotations from a fix agent」参照。プッシュしない方針は不変で、これは表示のみ。**session が無ければ丸ごとスキップ**（起動はしない）。

# 終了条件

ツール呼び出しを含まないメッセージを出した時点でこのエージェントは終了し、その内容がそのまま呼び出し元への返り値になる。残りの手順が実行されずに終わるため、次の止まり方はしないこと:

- 完了分のまとめと次の手順の予告だけを書いて終える
- 「続けてよければ〜します」のように、返事の来ない確認を求める
- 残りの作業を妨げない判断事項を並べて終える
- ターンが長くなった・区切りが良いという理由で報告に切り替える

途中経過を書くなら、次のツール呼び出しと同じメッセージに含めて作業を続けること。終了してよいのは、手順をすべて終えたときか、残りがすべてユーザーの判断待ち（「制約」で確認を求めている操作を含む）になったときだけである。判断待ちの項目があっても、それに依存しない作業を先に済ませ、判断待ちは返り値に残件として挙げて終えること。
