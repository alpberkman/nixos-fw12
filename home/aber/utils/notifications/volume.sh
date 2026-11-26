#!/bin/sh

# e.g. "Volume: front-left: 32768 /  50% / ..." -> 50
volume=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o '[0-9]*%' | head -n 1 | tr -d '%')
# "Mute: yes" -> "(Muted)", "Mute: no" -> ""
mute=$(pactl get-sink-mute @DEFAULT_SINK@ | sed 's/Mute: yes/(Muted)/;s/Mute: no//')

dunstify -h string:x-dunst-stack-tag:audio \
        -u low \
        -h int:value:"$volume" "Volume: $volume% $mute"
