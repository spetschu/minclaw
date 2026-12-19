#!/usr/bin/env bash
set -euo pipefail

( crontab -l 2>/dev/null | sed '/# >>> MINCLAW HEARTBEAT START >>>/,/# <<< MINCLAW HEARTBEAT END <<</d'; cat <<'EOF'
# >>> MINCLAW HEARTBEAT START >>>
*/10 * * * * cd /Users/spetschu/sandbox/minclaw/test_vault && mkdir -p _assistant/logs && env PATH="/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin" /opt/homebrew/bin/codex exec --dangerously-bypass-approvals-and-sandbox "Read ./_assistant/HEARTBEAT.md and follow its instructions exactly." >> _assistant/logs/heartbeat-cli.log 2>&1
# <<< MINCLAW HEARTBEAT END <<<
EOF
) | crontab -
