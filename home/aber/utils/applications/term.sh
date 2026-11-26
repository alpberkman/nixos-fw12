#!/bin/sh

#st -z 18 -e tmux
export PATH="$HOME/.local/bin:$PATH"
#swallow-wm lxterminal -e tmux &
#lxterminal -e tmux &
st -f "monospace:size=14" -e tmux &
