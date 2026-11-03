#!/bin/bash
DIR="$HOME/.claude/notify"
BIN="$DIR/ClaudeNotifier.app/Contents/MacOS/terminal-notifier"
# ClaudeNotifier.app — копия terminal-notifier со своей иконкой, собирается руками
# и в репе её нет; без неё берём обычный terminal-notifier из brew
[ -x "$BIN" ] || BIN=$(command -v terminal-notifier) || exit 0
input=$(cat)
get() { jq -r "$1 // empty" <<<"$input"; }
event=$(get .hook_event_name); msg=$(get .message)
tp=$(get .transcript_path); cwd=$(get .cwd); sid=$(get .session_id)

title=""
if [ -f "$tp" ]; then
  # приоритет: /rename → авто-саммари сессии → первое сообщение
  title=$(jq -rR 'fromjson? | select(.type=="custom-title") | .customTitle // empty' "$tp" | tail -1)
  [ -z "$title" ] && title=$(jq -rR 'fromjson? | select(.type=="summary") | .summary // empty' "$tp" | tail -1)
  [ -z "$title" ] && title=$(jq -rR 'fromjson? | select(.type=="user" and (.message.content|type)=="string") | .message.content' "$tp" \
                             | grep -v '^<' | head -1 | cut -c1-60)
fi
[ -z "$title" ] && title=$(basename "$cwd")

[ "$event" = "Stop" ] && msg="Задача выполнена"
[ -z "$msg" ] && msg="Нужно твоё внимание"

"$BIN" -title "$title" -subtitle "$(basename "$cwd")" -message "$msg" \
  -sound default -group "claude-$sid" \
  -activate "${__CFBundleIdentifier:-com.apple.Terminal}" >/dev/null 2>&1 &
exit 0
