#!/usr/bin/env bash

function notify_brightness() {
  # Function to show brightness notification
  MAX_BRIGHTNESS=$(brightnessctl max)
  CURRENT_BRIGHTNESS=$(brightnessctl get)
  BRIGHTNESS_PERCENT=$(( CURRENT_BRIGHTNESS * 100 / MAX_BRIGHTNESS ))
  dunstify -r 1235 -t 3000 -a "Brightness" -i display-brightness -h int:value:"$BRIGHTNESS_PERCENT" "${BRIGHTNESS_PERCENT}%"
}

# Check command line arguments
if [[ "$#" != 1 || ! ("$1" == "inc" || "$1" == "dec") ]]; then
    printf "Usage: %s [inc|dec]\n" "$0" >&2
    exit 1
fi

# Check if brightnessctl is available
if ! command -v brightnessctl &> /dev/null; then
  echo "Error: brightnessctl is not installed. Please install it." >&2
  exit 1
fi

# Perform brightness adjustment
if [[ "$1" == "inc" ]]; then
  brightnessctl set +5% > /dev/null
  notify_brightness
elif [[ "$1" == "dec" ]]; then
  brightnessctl set 5%- > /dev/null
  notify_brightness
fi

