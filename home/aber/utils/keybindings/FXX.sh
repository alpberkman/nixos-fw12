#!/bin/sh

case "$1" in
  F1)  ;;
  F2)  xset dpms force off ;;
  F3)  floaty.sh ;;
  F4)  swallow-stash detach ;;
  F5)  $UTILS/applications.sh filemanager ;;
  F6)  $UTILS/applications.sh browser ;;
  F7)  $UTILS/applications.sh email ;;
  F8)  obsidian ;;
  F9)  $UTILS/applications.sh screenlock ;;
  F10) $UTILS/control/music.sh prev ;;
  F11) $UTILS/control/music.sh toggle ;;
  F12) $UTILS/control/music.sh next ;;
  *)
    echo "usage: $0 F1..F12" >&2
    exit 1
    ;;
esac
