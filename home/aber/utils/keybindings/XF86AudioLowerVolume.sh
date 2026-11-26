#!/bin/sh
: "${UTILS:=$HOME/.config/utils}"  # default when UTILS is not set in the environment

$UTILS/control/volume_down.sh
$UTILS/notifications/volume.sh
