#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if [ "$(id -u)" -ne 0 ]; then
	echo "Run this script with sudo: sudo $0" >&2
	exit 1
fi

install -Dm755 "$SCRIPT_DIR/msi-battery-thresholds.sh" \
	/usr/local/sbin/msi-battery-thresholds
install -Dm644 "$SCRIPT_DIR/msi-battery-threshold.service" \
	/etc/systemd/system/msi-battery-threshold.service

systemctl daemon-reload
systemctl enable --now msi-battery-threshold.service

for battery in /sys/class/power_supply/BAT*; do
	[ -d "$battery" ] || continue
	printf '%s: start=%s end=%s\n' \
		"${battery##*/}" \
		"$(cat "$battery/charge_control_start_threshold")" \
		"$(cat "$battery/charge_control_end_threshold")"
done
