# dotfiles

i3 + i3status + kitty + picom + fish, themed with
[blossom](https://github.com/yaeju1205/blossom.vim) and Iosevka.

    git clone <this repo> ~/dotfiles && ~/dotfiles/deploy.sh

`deploy.sh` symlinks every path in `MANIFEST` into `$HOME`, moving anything
already there to `<name>.bak.<timestamp>`.

Not included: the Iosevka font (install into `~/.local/share/fonts`) and
nvim, which lives in its own repo.
