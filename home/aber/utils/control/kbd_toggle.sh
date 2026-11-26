#!/bin/sh

layouts="kr de"

current=$(setxkbmap -query | awk '/layout/ {print $2}')

# Next layout after the current one; wraps around, and falls back to the
# first one if the current layout isn't in the list.
set -- $layouts
next=$1
found=""
for layout in $layouts; do
  if [ -n "$found" ]; then
    next=$layout
    break
  fi
  [ "$layout" = "$current" ] && found=1
done

setxkbmap "$next"

dunstify -h string:x-dunst-stack-tag:kbmap \
        -u normal \
        "$next"
