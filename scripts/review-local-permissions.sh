#!/usr/bin/env bash
set -euo pipefail

THRESHOLD="${LOCAL_PERMISSIONS_THRESHOLD:-50}"
EVENT_NAME="${1:-SessionStart}"
TARGET="$HOME/.claude/settings.local.json"
REPO_SETTINGS="/Users/hatanoyota/dev/apps/hatano299/settings.json"

[ -f "$TARGET" ] || exit 0

LINES=$(wc -l < "$TARGET" | tr -d ' ')

if [ "$LINES" -le "$THRESHOLD" ]; then
  exit 0
fi

MESSAGE="~/.claude/settings.local.json が${THRESHOLD}行を超えました(現在${LINES}行)。汎用的・恒久的な許可ルールを ${REPO_SETTINGS} (symlink元、hatano299リポジトリ管理)へ移動する棚卸しを検討してください。タスク限定の一時的なルールはlocal.jsonに残してください。settings.jsonの変更をcommit/pushするかはユーザーに確認してから実施してください。"

jq -n --arg event "$EVENT_NAME" --arg ctx "$MESSAGE" \
  '{hookSpecificOutput: {hookEventName: $event, additionalContext: $ctx}}'
