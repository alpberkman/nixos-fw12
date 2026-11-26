#!/bin/sh

case "$1" in
  XF86AudioMute) $UTILS/control/volume.sh mute ;;
  XF86AudioLowerVolume) $UTILS/control/volume.sh down ;;
  XF86AudioRaiseVolume) $UTILS/control/volume.sh up ;;
  XF86AudioMicMute) $UTILS/control/volume.sh mic ;;
  XF86MonBrightnessDown) $UTILS/control/brightness.sh down ;;
  XF86MonBrightnessUp) $UTILS/control/brightness.sh up ;;
  XF86Favorites)
    blueman-manager &
    pavucontrol &
    spotify &
    ;;
  XF86Launch1) $UTILS/applications.sh screenlock ;;
  XF86Display | XF86WLAN | XF86Tools | XF86Bluetooth) ;;
  *)
    echo "usage: $0 XF86<key>" >&2
    exit 1
    ;;
esac
