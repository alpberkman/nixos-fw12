# System-wide shell settings (all users, including root).
{ config, pkgs, ... }:

{
  # Prompt: blank line, then [host:dir]$ (green for users, red for root);
  # also sets the terminal title to host: dir.
  programs.bash.promptInit = ''
    PROMPT_COLOR="1;31m"
    ((UID)) && PROMPT_COLOR="1;32m"
    PS1="\n\[\033[$PROMPT_COLOR\][\[\e]0;\h: \w\a\]\h:\w]\$\[\033[0m\] "
  '';
}
