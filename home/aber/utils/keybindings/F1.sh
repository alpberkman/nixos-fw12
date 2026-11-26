#!/bin/sh
: "${UTILS:=$HOME/.config/utils}"  # default when UTILS is not set in the environment

$UTILS/control/kbd_toggle.sh
$UTILS/notifications/kbd.sh
