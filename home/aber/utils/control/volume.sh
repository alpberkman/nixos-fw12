#!/bin/sh

notify_volume() {
  # e.g. "Volume: front-left: 32768 /  50% / ..." -> 50
  volume=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o '[0-9]*%' | head -n 1 | tr -d '%')
  # "Mute: yes" -> "(Muted)", "Mute: no" -> ""
  mute=$(pactl get-sink-mute @DEFAULT_SINK@ | sed 's/Mute: yes/(Muted)/;s/Mute: no//')

  dunstify -h string:x-dunst-stack-tag:audio \
          -u low \
          -h int:value:"$volume" "Volume: $volume% $mute"
}

case "$1" in
  up)
    pactl set-sink-volume @DEFAULT_SINK@ '+5%'
    notify_volume
    ;;
  down)
    pactl set-sink-volume @DEFAULT_SINK@ '-5%'
    notify_volume
    ;;
  mute)
    pactl set-sink-mute @DEFAULT_SINK@ toggle
    # "Mute: yes" -> "Loudspeakers: Muted", "Mute: no" -> "Loudspeakers: Unmuted"
    status=$(pactl get-sink-mute @DEFAULT_SINK@ | sed 's/Mute: /Loudspeakers: /;s/yes/Muted/;s/no/Unmuted/')
    dunstify -h string:x-dunst-stack-tag:audio \
            -u critical \
            "$status"
    ;;
  mic)
    pactl set-source-mute @DEFAULT_SOURCE@ toggle
    ;;
  *)
    echo "usage: $0 {up|down|mute|mic}" >&2
    exit 1
    ;;
esac
