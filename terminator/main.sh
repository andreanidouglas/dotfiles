#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
mkdir -p "${HOME:?}/.config/terminator"
cp "$SCRIPT_DIR/config" "$HOME/.config/terminator/config"
