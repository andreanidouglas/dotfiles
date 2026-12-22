#!/bin/sh
set -eu

# Resolve the repository path when this script is launched through the
# ~/.config/waybar/weather.sh symlink.
SCRIPT_PATH=$(readlink -f "$0")
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$SCRIPT_PATH")" && pwd)
SECRETS="$SCRIPT_DIR/../secrets.env"

weather_error() {
	printf '%s\n' '{"text":"☁ weather unavailable","class":"unavailable"}'
}

if [ ! -r "$SECRETS" ]; then
	weather_error
	exit 0
fi

# shellcheck disable=SC1090
set -a
. "$SECRETS"
set +a

: "${OPENWEATHER_API_KEY:=}"
: "${OPENWEATHER_CITY:=Pocos de Caldas,BR}"

if [ -z "$OPENWEATHER_API_KEY" ]; then
	weather_error
	exit 0
fi

response=$(curl --fail --silent --show-error --max-time 10 --get \
	--data-urlencode "q=$OPENWEATHER_CITY" \
	--data-urlencode "appid=$OPENWEATHER_API_KEY" \
	--data-urlencode 'units=metric' \
	https://api.openweathermap.org/data/2.5/weather 2>/dev/null) || {
	weather_error
	exit 0
}

if ! printf '%s' "$response" | jq -e '.main.temp and .weather[0].description' >/dev/null 2>&1; then
	weather_error
	exit 0
fi

temperature=$(printf '%s' "$response" | jq -r '.main.temp | round | tostring')
description=$(printf '%s' "$response" | jq -r '.weather[0].description')
location=$(printf '%s' "$response" | jq -r '.name')
condition_id=$(printf '%s' "$response" | jq -r '.weather[0].id')

case "$condition_id" in
	2*) icon='󰖓' ;;
	3*|5*) icon='󰖗' ;;
	6*) icon='󰖘' ;;
	7*) icon='󰖑' ;;
	800) icon='󰖙' ;;
	80*) icon='󰖐' ;;
	*) icon='󰖕' ;;
esac

jq -cn \
	--arg text "$icon  ${temperature}°C" \
	--arg tooltip "$location: $description, ${temperature}°C" \
	'{text: $text, tooltip: $tooltip, class: "weather"}'
