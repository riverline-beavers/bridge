#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FUNCS="$(mktemp)"
trap 'rm -f "$FUNCS"' EXIT
awk '/^while \[ \$# -gt 0 \]; do/{exit} {print}' "$ROOT/bridge" > "$FUNCS"
# shellcheck source=/dev/null
source "$FUNCS"
declare -F codex_capture_ready_state >/dev/null

run_case() {
  local name="$1" expected="$2" text="$3" rc
  set +e
  codex_capture_ready_state "$text"
  rc=$?
  set -e
  if [ "$rc" -ne "$expected" ]; then
    echo "not ok - $name expected=$expected got=$rc" >&2
    printf '%s\n' "$text" >&2
    exit 1
  fi
  echo "ok - $name"
}

run_case idle_placeholder_explain 0 $'OpenAI Codex (v0.130.0)\nmodel: gpt-5.5 xhigh fast\n› Explain this codebase\ngpt-5.5 xhigh fast · ~/repo · gpt-5.5 · repo · main'
run_case idle_placeholder_use 0 $'OpenAI Codex (v0.130.0)\n› Use /skills to list available skills\ngpt-5.5 xhigh fast · ~/repo · gpt-5.5 · Ready · Context 100% left · Context 0% used'
run_case startup_not_ready 2 $'OpenAI Codex (v0.130.0)\nTip: Try the Codex App.\nUnder-development features enabled...'
run_case working_status 1 $'OpenAI Codex (v0.130.0)\n› last prompt\n• Working (3m 24s · esc to interrupt)\ngpt-5.5 xhigh fast · ~/repo · gpt-5.5 · Working · Context 75% left'
run_case baking_status 1 $'OpenAI Codex (v0.130.0)\nBaking… (23s · ↑ 1.4k tokens · thought for 2s)\ngpt-5.5 xhigh fast · ~/repo · gpt-5.5 · Working · Context 75% left'
run_case idle_footer_without_ready_word 0 $'OpenAI Codex (v0.130.0)\n› Write tests for @filename\ngpt-5.5 xhigh fast · ~/repo · gpt-5.5 · repo · feat/abc'
