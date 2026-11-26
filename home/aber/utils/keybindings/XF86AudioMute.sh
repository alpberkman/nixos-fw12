#!/bin/sh
: "${UTILS:=$HOME/.config/utils}"  # default when UTILS is not set in the environment

$UTILS/control/mute_speaker.sh
$UTILS/notifications/mute.sh
