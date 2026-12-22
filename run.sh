#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

for script in \
	"$ROOT_DIR/nvim/run.sh" \
	"$ROOT_DIR/bash/main.sh" \
	"$ROOT_DIR/openbox/main.sh" \
	"$ROOT_DIR/git/main.sh" \
	"$ROOT_DIR/terminator/main.sh" \
	"$ROOT_DIR/zsh/main.sh" \
	"$ROOT_DIR/wezterm/main.sh" \
	"$ROOT_DIR/sway/main.sh" \
	"$ROOT_DIR/opencode/main.sh"
do
	sh "$script"
	dir=${script%/*}
	echo "${dir##*/} [OK]"
done

