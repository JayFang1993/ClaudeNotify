#!/bin/bash
# Claude Code notification hook: plays a sound and shows a macOS notification.
# Usage: notify.sh <stop|permission|notification>   (hook JSON arrives on stdin)

kind="$1"
input=$(cat)

json_field() {
  local key="$1"
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$input" | jq -r --arg k "$key" '.[$k] // ""' 2>/dev/null
  else
    printf '%s' "$input" | python3 -c "
import json, sys
try:
    print(json.load(sys.stdin).get('$key', ''))
except Exception:
    pass
" 2>/dev/null
  fi
}

message=$(json_field message)

case "$kind" in
  stop)
    title="Claude Code"
    body="任务已完成，回来看看结果吧"
    sound="${CLAUDE_NOTIFY_SOUND_STOP:-Glass}"
    ;;
  permission)
    title="Claude Code 需要确认"
    body=${message:-"Claude 正在等待你的权限确认"}
    sound="${CLAUDE_NOTIFY_SOUND_PERMISSION:-Funk}"
    ;;
  notification | *)
    title="Claude Code"
    body=${message:-"Claude 正在等待你的输入"}
    sound="${CLAUDE_NOTIFY_SOUND_NOTIFICATION:-Ping}"
    ;;
esac

# Escape for AppleScript string literal (only used in the osascript fallback)
escaped_body=${body//\\/\\\\}
escaped_body=${escaped_body//\"/\\\"}
escaped_title=${title//\\/\\\\}
escaped_title=${escaped_title//\"/\\\"}

afplay "/System/Library/Sounds/${sound}.aiff" >/dev/null 2>&1 &

if command -v terminal-notifier >/dev/null 2>&1; then
  terminal-notifier -title "$title" -message "$body" -sound "$sound" >/dev/null 2>&1
else
  osascript -e "display notification \"${escaped_body}\" with title \"${escaped_title}\"" >/dev/null 2>&1
fi

exit 0
