#!/bin/sh

xset dpms force off &
dunstctl set-paused toggle
i3lock -u -c 000000
dunstctl set-paused toggle
