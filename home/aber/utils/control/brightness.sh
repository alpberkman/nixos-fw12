#!/bin/sh

case "$1" in
  up)   step='+10%' ;;
  down) step='10%-' ;;
  *)
    echo "usage: $0 {up|down}" >&2
    exit 1
    ;;
esac

percentage=$(brightnessctl -m -e -c backlight set "$step" | cut -d',' -f4)

dunstify -h string:x-dunst-stack-tag:brightness \
        -u normal \
        -h int:value:"${percentage%\%}" \
        "Brightness: $percentage"
