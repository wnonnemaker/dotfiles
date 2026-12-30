#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Expects this repo at ~/system/dotfiles.
# Existing non-symlink targets are moved to <target>.pre-dotfiles.
set -euo pipefail

DOT="$HOME/system/dotfiles"

links=(
	.bash_profile .bashrc .gitconfig .haskeline .tmux.conf .utoprc .xinitrc
	.gnupg/gpg-agent.conf
	.config/alacritty .config/i3 .config/i3blocks .config/neomutt .config/nix
	.config/nvim .config/picom .config/user-dirs.dirs .config/utop/init.ml
)

for f in "$DOT"/.local/bin/*; do
	links+=(".local/bin/$(basename "$f")")
done

for rel in "${links[@]}"; do
	src="$DOT/$rel"
	dst="$HOME/$rel"
	mkdir -p "$(dirname "$dst")"
	if [[ -e $dst && ! -L $dst ]]; then
		mv "$dst" "$dst.pre-dotfiles"
		echo "backed up $dst"
	fi
	ln -sfn "$src" "$dst"
	echo "$dst -> $src"
done

chmod 700 "$HOME/.gnupg"
