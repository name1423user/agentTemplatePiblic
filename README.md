# agentsTemplate

Claude Code で「リード＋専門のサブエージェントのチーム」を組んで開発するためのテンプレート。
プロジェクトごとに `/adapt` で持ち場と規約を書き換えて使う。

```
テンプレ ──/adapt──▶ プロジェクト専用のチーム ──/retro──▶ 効いた型をテンプレに戻す
```

## 使い方

## ZIP でダウンロードして使う（git 不要）
1. このページの緑の **Code** → **Download ZIP** で落として、展開する
2. 展開してできたフォルダごと、自分のプロジェクトのフォルダに置く（または、そのフォルダをプロジェクトとして使う）
   - 既にあるプロジェクトに入れるなら: `bash <展開したフォルダ>/scripts/install.sh <プロジェクトのフォルダ>`
3. そのフォルダで `claude` を起動して `/adapt`
4. `/kickoff` → `/parallel` と `/check` を繰り返す → `/preflight`

必要なもの: [Claude Code](https://claude.com/claude-code)、Python 3、bash。
`.claude` は隠しフォルダです。Mac の Finder では `Cmd + Shift + .` で表示できます。コピーするときは `.claude` も忘れずに。

> 版番号は `docs/VERSIONS.md`（版の台帳）で管理します。手順は `.claude/skills/version-registry/SKILL.md`。


### 新しいリポジトリで使う
1. GitHub でこのリポジトリの **Use this template** から新しいリポジトリを作る（または clone してフォルダごとコピー）
2. そのフォルダで `claude` を起動して `/adapt`
3. `/kickoff` → `/parallel` と `/check` を繰り返す → `/preflight`

### 既にあるプロジェクトに入れる
```sh
git clone https://github.com/name1423user/agentTemplatePiblic ~/dev/agentTemplate
bash ~/dev/agentTemplate/scripts/install.sh ~/dev/<プロジェクト>
cd ~/dev/<プロジェクト> && claude    # → /adapt
```
既にあるファイル（CLAUDE.md など）は上書きせず、`.template` を付けて隣に置く。

## コマンド

| コマンド | いつ | やること |
|---|---|---|
| `/adapt` | 最初の1回 | 仕様を読み、持ち場を決め、実装担当を生成し、CLAUDE.md・検証・規約チェック・権限を設定し、台帳に登録する |
| `/kickoff` | `/adapt` の後 | 仕様の読み込み → 満たすべき項目の一覧 → 土台づくり |
| `/parallel` | 開発中ずっと | 実装担当を同時に動かして、TODO・FAIL の項目を潰す |
| `/check` | 機能を足すたび | 検証して、失敗を担当ごとに振り分ける |
| `/preflight` | リリース・提出の前 | 監査役を同時に動かして最終確認 |
| `/retro` | 区切りごと | 振り返って、テンプレへの変更案を作る |

## チーム構成

| 担当 | 常設 | 役割 |
|---|---|---|
| リード（メインセッション） | ✓ | 土台・共有の型・データ層・統合・判断 |
| `spec-analyst` | ✓ | 仕様・テスト・要件を読んで「満たすべき項目の一覧」を作る（コードは書かない） |
| `<area>-engineer` | `/adapt` が生成 | 持ち場ごとの実装担当（2〜5人）。雛形は `.claude/templates/implementer.md` |
| `grader` | ✓ | 検証を回して、失敗を担当に振り分ける |
| `release-auditor` | ✓ | リリース・提出前の監査（読むだけ） |
| `determinism-auditor` | 任意 | 再現性が条件のときに |
| `perf-engineer` | 任意 | 速度・スコアの競争があるときに |
| `security-auditor` | 任意 | 外部入力を受けるときに |
| `ui-reviewer` | 任意 | 画面があるときに |

任意のエージェントは `.claude/catalog/agents/` にあり、`/adapt` が必要なものだけ `.claude/agents/` に移す。

### 並列で衝突させない決まり
- 担当ごとに**書いてよいディレクトリ（持ち場）**を決め、CLAUDE.md の表に書く
- 共有の型・データ層はリードだけが変える。担当は変更が必要になったら止めて報告する
- 状態は `docs/CHECKS.md` に集約し、`grader` だけが状態欄を更新する

## 構成

```
CLAUDE.md                  プロジェクトの憲法（テンプレの状態では {{...}} の穴埋めが残っている）
compliance.json            規約チェックの設定（サイズ上限・禁止パターン・必須ファイル）
VERSION                    このテンプレ自身の版番号
.claude/
  settings.json            権限（秘密情報の読み取り・強制 push を禁止）
  agents/                  常設のエージェント
  catalog/agents/          任意のエージェント
  templates/implementer.md 実装担当の雛形
  commands/                スラッシュコマンド
  skills/version-registry  版番号と台帳の照合
docs/                      CHECKS（満たすべき項目）・PROGRESS（進捗）・DECISIONS（設計判断）
scripts/
  check.sh                 検証の入口（/adapt が検証コマンドを設定する）
  compliance.py            規約チェック（Python 標準ライブラリのみ。秘密情報の検査は常に行う）
  install.sh               既存プロジェクトへの導入
```

## 決めごと
- 言語の既定は Rust、パソコン向けアプリの画面は GPUI。外部の規定（大会のルールなど）があればそちらに従う
- 版番号は版の台帳（docs/VERSIONS.md）と照合する（version-registry スキル）
- 署名・提出・公開設定など、人間が操作するものは Claude に実行させない

## ライセンス
MIT
