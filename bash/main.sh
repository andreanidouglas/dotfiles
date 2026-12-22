#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
ln -sfn "$SCRIPT_DIR/bashrc" "${HOME:?}/.bashrc"
