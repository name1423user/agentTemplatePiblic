#!/usr/bin/env bash
# 既存のプロジェクトにテンプレを入れる。既にあるファイルは上書きしない（.template を付けて置く）。
# 使い方: bash scripts/install.sh <プロジェクトのフォルダ>
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${1:?使い方: bash scripts/install.sh <プロジェクトのフォルダ>}"
DEST="$(cd "$DEST" && pwd)"

items=(
  ".claude/agents" ".claude/commands" ".claude/templates" ".claude/catalog" ".claude/skills" ".claude/settings.json"
  "CLAUDE.md" "compliance.json" "docs/CHECKS.md" "docs/PROGRESS.md" "docs/DECISIONS.md" "docs/VERSIONS.md"
  "scripts/check.sh" "scripts/compliance.py"
)

copy_one() {
  local rel="$1" to="$DEST/$1"
  mkdir -p "$(dirname "$to")"
  if [ -e "$to" ]; then
    cp "$SRC/$rel" "$to.template"
    echo "既存のため並べて置きました: $rel.template（中身を見て統合してください）"
  else
    cp "$SRC/$rel" "$to"
    echo "追加: $rel"
  fi
}

for item in "${items[@]}"; do
  if [ -d "$SRC/$item" ]; then
    while IFS= read -r f; do copy_one "${f#$SRC/}"; done < <(find "$SRC/$item" -type f | sort)
  else
    copy_one "$item"
  fi
done

if [ -f "$DEST/.gitignore" ]; then
  grep -qxF ".check/" "$DEST/.gitignore" || echo ".check/" >> "$DEST/.gitignore"
else
  printf '.check/\n.env\n.env.*\n' > "$DEST/.gitignore"
fi

echo
echo "完了。$DEST で claude を起動し、/adapt を実行してください。"
