#!/usr/bin/env bash

KBD=$(setxkbmap -query | awk '/layout/ {print $2}')

if [[ "$KBD" == 'us' ]]; then
  setxkbmap de
elif [[ "$KBD" == 'de' ]]; then
  setxkbmap kr
elif [[ "$KBD" == 'kr' ]]; then
  setxkbmap de
fi
