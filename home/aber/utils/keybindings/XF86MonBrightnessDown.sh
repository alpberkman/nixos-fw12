#!/bin/sh
: "${UTILS:=$HOME/.config/utils}"  # default when UTILS is not set in the environment

$UTILS/control/brightness_down.sh
$UTILS/notifications/brightness.sh
