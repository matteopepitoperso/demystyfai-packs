#!/usr/bin/env bash
# Run a routine prompt headlessly with Claude Code.
# Usage: ./run-routine.sh weekly-review.md
set -euo pipefail

PROMPT_FILE="${1:?usage: run-routine.sh <prompt-file.md>}"
cd "$(dirname "$0")"

mkdir -p reviews logs
LOG="logs/$(basename "$PROMPT_FILE" .md)-$(date +%Y-%m-%d).log"

# -p runs one prompt and exits (no interactive session).
# --allowedTools limits what the routine may do: read files, write files, run git log.
claude -p "$(cat "$PROMPT_FILE")" \
  --allowedTools "Read" "Write" "Bash(git log:*)" \
  >"$LOG" 2>&1 || { echo "routine failed, see $LOG" >&2; exit 1; }

echo "done, log at $LOG"
