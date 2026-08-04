#!/bin/bash
# SessionStart hook: auto-enable all Financial Services plugins in ephemeral
# (Claude Code on the web) sessions.
#
# Why this exists: remote/web sessions boot a fresh container each time and wipe
# ~/.claude, so plugin installs do not persist. Only what is committed to the repo
# survives. This hook rebuilds a local marketplace from the repo's own plugins on
# every session start and enables them, so all skills/commands/agents are active
# without a manual reinstall.
#
# It is a no-op on local machines (where installs persist on their own) and is
# safe to run repeatedly (idempotent).
set -euo pipefail

# Only ephemeral remote sessions need this; local installs persist by themselves.
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

REPO="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)}"
CLAUDE_BIN="$(command -v claude || true)"
[ -z "$CLAUDE_BIN" ] && CLAUDE_BIN=/opt/node22/bin/claude
[ -x "$CLAUDE_BIN" ] || { echo "session-start: claude CLI not found; skipping plugin enable" >&2; exit 0; }

# Marketplace name must be non-reserved: 'financial-services-plugins' is reserved
# for the official anthropics org and cannot be added from a fork.
MARKET="fsi-local"
MP="${HOME}/.cache/${MARKET}"

# Plugins to enable (must match names declared in .claude-plugin/marketplace.json).
# claude-in-office is intentionally excluded: it is an Office add-in deployment
# wizard requiring Azure/tenant config, not a skills plugin.
PLUGINS=(
  financial-analysis
  investment-banking
  equity-research
  private-equity
  wealth-management
  pitch-agent
  gl-reconciler
  market-researcher
  lseg
  sp-global
)

# --- Build a local marketplace from the repo's plugins -----------------------
# Sources in a local marketplace manifest must be './child' dirs, and the repo's
# canonical manifest uses a reserved name, so we mirror the plugin dirs via
# symlinks under a scratch dir and generate a manifest with a non-reserved name.
rm -rf "$MP"
mkdir -p "$MP/.claude-plugin"
for d in financial-analysis investment-banking equity-research private-equity \
         wealth-management pitch-agent gl-reconciler market-researcher partner-built; do
  [ -e "$REPO/$d" ] && ln -sfn "$REPO/$d" "$MP/$d"
done

# Generate the manifest: copy the canonical one, override only the name.
python3 - "$REPO/.claude-plugin/marketplace.json" "$MP/.claude-plugin/marketplace.json" "$MARKET" <<'PY'
import json, sys
src, dst, name = sys.argv[1], sys.argv[2], sys.argv[3]
m = json.load(open(src))
m["name"] = name
json.dump(m, open(dst, "w"), indent=2)
PY

# --- Register the marketplace (idempotent) -----------------------------------
if ! "$CLAUDE_BIN" plugin marketplace list 2>/dev/null | grep -q "$MARKET"; then
  "$CLAUDE_BIN" plugin marketplace add "$MP" >/dev/null 2>&1 || true
fi

# --- Enable each plugin ------------------------------------------------------
enabled=0
for p in "${PLUGINS[@]}"; do
  if "$CLAUDE_BIN" plugin install "${p}@${MARKET}" >/dev/null 2>&1; then
    enabled=$((enabled + 1))
  else
    echo "session-start: could not enable ${p}@${MARKET}" >&2
  fi
done

echo "session-start: enabled ${enabled}/${#PLUGINS[@]} financial-services plugins from ${MARKET}" >&2
exit 0
