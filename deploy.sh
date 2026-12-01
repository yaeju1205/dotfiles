#!/bin/sh
# Symlink everything listed in MANIFEST from this repo into $HOME.
# Safe to re-run: existing non-symlink targets are moved aside first.
set -eu
REPO="$(cd "$(dirname "$0")" && pwd)"
while IFS= read -r path; do
    [ -n "$path" ] || continue
    src="$REPO/$path"
    dst="$HOME/$path"
    if [ "$(readlink "$dst" 2>/dev/null || true)" = "$src" ]; then
        echo "ok      $path"
        continue
    fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        bak="$dst.bak.$(date +%Y%m%d%H%M%S)"
        mv "$dst" "$bak"
        echo "moved   $dst -> $bak"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked  $path"
done < "$REPO/MANIFEST"
