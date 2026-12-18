#!/usr/bin/env bash
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.config/nvim"

if [ -L "$DEST" ] && [ "$(readlink -f "$DEST")" = "$SRC" ]; then
  echo "Already linked: $DEST -> $SRC"
  exit 0
fi

if [ -e "$DEST" ]; then
  BACKUP="$DEST.bak.$(date +%Y%m%d%H%M%S)"
  mv "$DEST" "$BACKUP"
  echo "Backed up existing config to $BACKUP"
fi

ln -s "$SRC" "$DEST"
echo "Linked: $DEST -> $SRC"
