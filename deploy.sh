#!/bin/sh

set -eu

repo=$(cd "$(dirname "$0")" && pwd)

link() {
    target="$HOME/$1"

    if [ -L "$target" ]; then
        rm "$target"
    fi

    if [ -e "$target" ]; then
        mv "$target" "$target.bak"
    fi

    mkdir -p "$(dirname "$target")"
    ln -s "$repo/$1" "$target"
    echo "linked $1"
}

link .config/i3
link .config/i3status
link .config/kitty
link .config/picom
link .config/fish
link .config/hypr
link .config/quickshell
link .fehbg
