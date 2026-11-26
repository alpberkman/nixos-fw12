#!/bin/sh

# "Mute: yes" -> "Loudspeakers: Muted", "Mute: no" -> "Loudspeakers: Unmuted"
STATUS=$(pactl get-sink-mute @DEFAULT_SINK@ | sed 's/Mute: /Loudspeakers: /;s/yes/Muted/;s/no/Unmuted/')

dunstify -h string:x-dunst-stack-tag:audio \
        -u critical \
        "$STATUS"
