#!/bin/sh

case "$1" in
  next)   playerctl next ;;
  prev)   playerctl previous ;;
  toggle) playerctl play-pause ;;
  *)
    echo "usage: $0 {next|prev|toggle}" >&2
    exit 1
    ;;
esac
