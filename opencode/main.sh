#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CONFIG_DIR="${HOME:?}/.config/opencode"

mkdir -p "$CONFIG_DIR"
ln -sfn "$SCRIPT_DIR/cli.json" "$CONFIG_DIR/cli.json"
ln -sfn "$SCRIPT_DIR/opencode.jsonc" "$CONFIG_DIR/opencode.jsonc"
