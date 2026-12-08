#!/usr/bin/env bash

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Map "path/in/repo" -> "target/path/in/HOME"
declare -A LINKS=(
    ["bashrc/.bash_profile"]=".bash_profile"
    ["bashrc/.bashrc"]=".bashrc"
    ["git/.gitconfig"]=".gitconfig"
    ["powerline"]=".config/powerline"
)

for src_rel in "${!LINKS[@]}"; do
    src="$DOTFILES_DIR/$src_rel"
    dest="$HOME/${LINKS[$src_rel]}"

    # Ensure parent directory exists (e.g., ~/.config)
    mkdir -p "$(dirname "$dest")"

    # Back up existing real file or directory (skip if already a symlink)
    if [ -e "$dest" ] && [ ! -L "$dest" ]; then
        mv -v "$dest" "$dest.backup"
    fi

    # -n prevents ln from nesting a symlink inside an existing folder
    ln -sfnv "$src" "$dest"
done
