#!/bin/bash

# Function to get the current volume
get_current_volume() {
    pactl get-sink-volume @DEFAULT_SINK@ | awk '{print $5}' | sed 's/%//'
}

# Check command line arguments
if [[ "$#" != 1 || ! ("$1" == "inc" || "$1" == "dec" || "$1" == "mute" ) ]]; then
    printf "Usage: $0 [inc|dec|mute]\n"
    exit 1
fi

# Check if pactl is installed
if ! command -v pactl &> /dev/null; then
    echo "Error: pactl is not installed. Please install it and try again."
    exit 1
fi

# Perform volume adjustment
if [[ "$1" == "inc" ]]; then
    pactl set-sink-mute @DEFAULT_SINK@ 0
    if [ "$(get_current_volume)" -lt 150 ]; then
        pactl set-sink-volume @DEFAULT_SINK@ +10%
        VOLUME=$(get_current_volume)
        dunstify -r 1234 -t 3000 -a "Volume" -i audio-speakers -h int:value:"$VOLUME" "$VOLUME%"
    fi
elif [[ "$1" == "dec" ]]; then
    pactl set-sink-volume @DEFAULT_SINK@ -10%
    VOLUME=$(get_current_volume)
    dunstify -r 1234 -t 3000 -a "Volume" -i audio-speakers -h int:value:"$VOLUME" "$VOLUME%"
elif [[ "$1" == "mute" ]]; then
    pactl set-sink-mute @DEFAULT_SINK@ toggle
    dunstify -r 1234 -t 3000 -a "Volume" -i audio-speakers -h int:value:"0" "0%"
fi

