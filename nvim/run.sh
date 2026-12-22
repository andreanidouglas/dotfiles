#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
NVIM_CONFIG="${HOME:?}/.config/nvim"

mkdir -p "$NVIM_CONFIG/lua"
cp "$SCRIPT_DIR/init.lua" "$NVIM_CONFIG/"
cp -R "$SCRIPT_DIR/lua/." "$NVIM_CONFIG/lua/"
