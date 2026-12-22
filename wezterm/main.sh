#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "${HOME:?}/.config/wezterm"
ln -sfn "$SCRIPT_DIR/wezterm.lua" "$HOME/.config/wezterm/wezterm.lua"
