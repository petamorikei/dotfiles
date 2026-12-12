#!/usr/bin/env bash
# Adds the Codex settings this repository wants to ~/.codex, run by the
# post-tools hook in config.toml.
#
# usage: codex-setup.sh [<reporter plugin> <marketplace source>]
#
# Codex and its desktop app keep their own state in config.toml and hooks.json
# (app paths, trusted hooks, hooks other tools install), so neither can be a
# dotfile. Only what is missing is added: a value already set on the machine
# stays as it is, so changing a value here does not reach machines that have it.
set -euo pipefail

command -v codex >/dev/null || exit 0

reporter=${1:-}
marketplace=${2:-}
codex_home=${CODEX_HOME:-$HOME/.codex}
config=$codex_home/config.toml
hooks=$codex_home/hooks.json

umask 077
mkdir -p "$codex_home"
[ -f "$config" ] || : >"$config"
[ -s "$hooks" ] || echo '{}' >"$hooks"

# Top-level keys have to come before the first table, so they are prepended.
top_level() { awk '/^[[:space:]]*\[/ { exit } { print }' "$config"; }
missing=
while IFS= read -r line; do
  if ! top_level | rg -q "^${line%% *}\s*="; then
    missing+=$line$'\n'
  fi
done <<'EOF'
project_doc_fallback_filenames = ["CLAUDE.md"]
approval_policy = "on-request"
approvals_reviewer = "auto_review"
sandbox_mode = "workspace-write"
web_search = "live"
EOF
if [ -n "$missing" ]; then
  current=$(cat "$config")
  printf '%s%s\n' "$missing" "$current" >"$config"
fi

# Written here rather than with `codex mcp add`, which may start the sign-in.
# Sign in once per machine: `codex mcp login linear-server`.
if ! rg -qF '[mcp_servers.linear-server]' "$config"; then
  printf '\n[mcp_servers.linear-server]\nurl = "https://mcp.linear.app/mcp"\n' >>"$config"
fi

# Appended last, since Codex records its trust in a hook by position. Codex
# skips a new hook until it is trusted from `/hooks`.
if ! rg -qF 'gh-account-guard.sh' "$hooks"; then
  updated=$(jq '.hooks.PreToolUse += [{
    matcher: "^Bash$",
    hooks: [{ type: "command", command: "\"$HOME/.claude/hooks/gh-account-guard.sh\"", timeout: 10 }]
  }]' "$hooks")
  printf '%s\n' "$updated" >"$hooks"
fi

if [ -n "$reporter" ] && ! rg -qF "[plugins.\"$reporter@petamorikei\"]" "$config"; then
  # Not fatal: on a new main machine the local marketplace is not cloned yet.
  # The next apply tries again.
  if ! { rg -qF '[marketplaces.petamorikei]' "$config" || codex plugin marketplace add "$marketplace"; } ||
    ! codex plugin add "$reporter@petamorikei"; then
    echo "codex-setup: $reporter was not installed; apply again once $marketplace is available" >&2
  fi
fi
