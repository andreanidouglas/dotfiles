#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
CONFIG_DIR="${HOME:?}/.config"

mkdir -p "$CONFIG_DIR/sway" "$CONFIG_DIR/waybar" "$CONFIG_DIR/fuzzel" "$CONFIG_DIR/mako"

ln -sfn "$SCRIPT_DIR/config" "$CONFIG_DIR/sway/config"
ln -sfn "$SCRIPT_DIR/waybar/config" "$CONFIG_DIR/waybar/config"
ln -sfn "$SCRIPT_DIR/waybar/style.css" "$CONFIG_DIR/waybar/style.css"
ln -sfn "$SCRIPT_DIR/waybar/weather.sh" "$CONFIG_DIR/waybar/weather.sh"
ln -sfn "$SCRIPT_DIR/fuzzel/fuzzel.ini" "$CONFIG_DIR/fuzzel/fuzzel.ini"
ln -sfn "$SCRIPT_DIR/mako/config" "$CONFIG_DIR/mako/config"

if [ -n "${SWAYSOCK:-}" ] && command -v swaymsg >/dev/null 2>&1; then
	swaymsg reload >/dev/null
	echo "sway reloaded"
fi
