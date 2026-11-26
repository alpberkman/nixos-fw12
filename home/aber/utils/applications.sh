#!/bin/sh

case "$1" in
  browser)       firefox ;;
  email)         thunderbird ;;
  filemanager)   pcmanfm "$HOME" --new-win --daemon-mode ;;
  launcher)      dmenu_run -fn "Terminess Nerd Font Mono-14" ;;
  logout)        lxqt-leave ;;
  screenlock)
    xset dpms force off
    dunstctl set-paused true
    i3lock -n -u -c 000000
    dunstctl set-paused false
    ;;
  screenshot)    xfce4-screenshooter ;;
  term)
    st -f "Terminess Nerd Font Mono:size=14" -e tmux
    ;;
  window_picker) skippy-xd --toggle-window-picker ;;
  *)
    echo "usage: $0 {browser|email|filemanager|launcher|logout|screenlock|screenshot|term|window_picker}" >&2
    exit 1
    ;;
esac
