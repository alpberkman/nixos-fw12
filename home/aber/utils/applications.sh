#!/bin/sh

case "$1" in
  browser)       chromium ;;
  email)         thunderbird ;;
  filemanager)   pcmanfm "$HOME" --new-win --daemon-mode ;;
  launcher)      dmenu_run -fn "Terminess Nerd Font Mono-14" ;;
  logout)
    case $(printf "logout\nreboot\npoweroff\n" | dmenu -fn "Terminess Nerd Font Mono-14" -p "leave:") in
      logout)   i3-msg exit ;;
      reboot)   systemctl reboot ;;
      poweroff) systemctl poweroff ;;
    esac ;;
  screenlock)
    xset dpms force off
    dunstctl set-paused true
    i3lock -n -u -c 000000
    dunstctl set-paused false
    ;;
  screenshot)
    file="$HOME/Downloads/Screenshot\ $(date +%Y-%m-%d_%H-%M-%S).png"
    mkdir -p "${file%/*}"
    case $(printf "screen\nwindow\nregion\n" | dmenu -fn "Terminess Nerd Font Mono-14" -p "screenshot:") in
      screen) sleep 0.2; maim "$file" ;;
      window) sleep 0.2; maim -i "$(xdotool getactivewindow)" "$file" ;;
      region) maim -s "$file" ;;
      *)      exit 0 ;;
    esac || exit 1
    xclip -selection clipboard -t image/png < "$file"
    dunstify -a screenshot "Screenshot saved" "$file"
    ;;
  term)
    st -f "Terminess Nerd Font Mono:size=14" -e tmux
    ;;
  window_picker) skippy-xd --toggle-window-picker ;;
  *)
    echo "usage: $0 {browser|email|filemanager|launcher|logout|screenlock|screenshot|term|window_picker}" >&2
    exit 1
    ;;
esac
