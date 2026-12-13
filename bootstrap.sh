#!/bin/bash
# Install mise, then hand everything else to `mise bootstrap` (see mise.toml).
# Usage: ./bootstrap.sh [--desktop]
# Safe to re-run; afterwards `mise -C ~/dotfiles bootstrap` alone is enough.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MISE="$HOME/.local/bin/mise"

if [ ! -x "$MISE" ]; then
    curl https://mise.run | sh
fi
"$MISE" trust "$DOTFILES"

# Machine-local env selection; config/mise/miserc.local.toml is gitignored.
if [ "${1:-}" = "--desktop" ]; then
    printf 'env = ["desktop"]\n' > "$DOTFILES/config/mise/miserc.local.toml"
    export MISE_ENV=desktop
fi

"$MISE" -C "$DOTFILES" bootstrap --force-dotfiles
