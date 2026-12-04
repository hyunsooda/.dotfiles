#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Merge, not symlink: machine-local keys (e.g. autoMode) must stay out of this public repo.
echo "==> Claude"
live="$HOME/.claude/settings.json"
mkdir -p "$HOME/.claude"
[ -L "$live" ] && rm "$live"
[ -f "$live" ] || echo '{}' > "$live"
jq -s '.[0] * .[1]' "$live" "$DOTFILES/settings.json" > "$live.tmp"
mv "$live.tmp" "$live"
echo "  merge $live"
