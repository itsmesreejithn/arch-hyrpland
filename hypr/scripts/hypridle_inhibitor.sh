#!/bin/bash

while true; do
    state=$(playerctl status 2>/dev/null)

    if [ "$state" = "Playing" ]; then
        pkill -SIGSTOP hypridle
    else
        pkill -SIGCONT hypridle
    fi

    sleep 10
done

