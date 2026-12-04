#!/bin/bash
# SubagentStart hook: inject hooks/subagent-rules.md into every subagent as additionalContext.
# SessionStart output (CLAUDE.md) is not documented to reach subagents; this is the supported path.
# No jq dependency. Always exits 0 and prints nothing if the rules file is missing.
root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/.." && pwd)}"
f="$root/hooks/subagent-rules.md"
[ -f "$f" ] || exit 0
body="$(sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e "s/$(printf '\t')/\\\\t/g" "$f" | awk '{printf "%s\\n", $0}')"
printf '{"hookSpecificOutput":{"hookEventName":"SubagentStart","additionalContext":"%s"}}\n' "$body"
exit 0
