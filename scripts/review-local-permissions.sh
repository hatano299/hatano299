#!/usr/bin/env bash
set -euo pipefail

THRESHOLD=50
EVENT_NAME="${1:-FileChanged}"
TARGET="$HOME/.claude/settings.local.json"
REPO_SETTINGS="/Users/hatanoyota/dev/apps/hatano299/settings.json"

[ -f "$TARGET" ] || exit 0

LINES=$(wc -l < "$TARGET" | tr -d ' ')

if [ "$LINES" -le "$THRESHOLD" ]; then
  exit 0
fi

MESSAGE="~/.claude/settings.local.json が${THRESHOLD}行を超えました(${LINES}行)。汎用的な許可ルールを ${REPO_SETTINGS} へ移動し、不要な許可ルールを削除する棚卸しを検討してください。"

jq -n --arg event "$EVENT_NAME" --arg ctx "$MESSAGE" \
  '{hookSpecificOutput: {hookEventName: $event, additionalContext: $ctx}}'
