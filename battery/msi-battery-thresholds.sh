#!/bin/sh
set -eu

# msi-ec exposes these standard power_supply interfaces for supported MSI
# firmware. Apply the requested hysteresis to every battery it exposes.
for battery in /sys/class/power_supply/BAT*; do
	[ -d "$battery" ] || continue
	start="$battery/charge_control_start_threshold"
	end="$battery/charge_control_end_threshold"
	[ -w "$start" ] && [ -w "$end" ] || continue

	printf '%s\n' 70 > "$start"
	printf '%s\n' 80 > "$end"
done
