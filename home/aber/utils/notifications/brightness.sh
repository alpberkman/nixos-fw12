#!/bin/sh

percentage=$(brightnessctl -m | cut -d',' -f4)
brightness=${percentage::-1}

dunstify -h string:x-dunst-stack-tag:brightness \
        -u normal \
        -h int:value:"$brightness" \
        "Brightness: $percentage"
