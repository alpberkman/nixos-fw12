#!/bin/sh

KBMAP=$(setxkbmap -query | sed -n '3p' | sed 's/.* //g')

dunstify -h string:x-dunst-stack-tag:kbmap \
        -u normal \
        "$KBMAP"
