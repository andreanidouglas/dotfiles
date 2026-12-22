#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CONFIG_DIR="${HOME:?}/.config/openbox"
mkdir -p "$CONFIG_DIR"
cp "$SCRIPT_DIR/config/"* "$CONFIG_DIR/"
