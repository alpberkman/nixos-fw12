#!/bin/sh

if [ $# -eq 0 ]; then
    dunstify -h string:x-dunst-stack-tag:brightness \
        -u critical \
        "No arguments provided"
    exit 1
fi

DUR=$(( $(date +%s -d "$1") - $(date +%s) ))
sleep "$DUR"s
dunstify -h string:x-dunst-stack-tag:brightness \
    -u critical \
    -b "$2"
