# Bash. Generates ~/.bashrc, ~/.profile, ~/.bash_profile and ~/.inputrc.
{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;

    # History
    historyControl = [ "ignoreboth" ]; # skip duplicates and lines starting with a space
    historySize = 10000;               # lines kept in memory
    historyFileSize = 20000;           # lines kept in ~/.bash_history

    shellAliases = {
      ll = "ls -l";
      la = "ls -A";
      "..." = "cd ../..";
      shade = "shade --quit-key ctrl+shift+q";
      screenoff = "xset dpms force off";
      nix-flake-update = "cd /etc/nixos && nix flake update";
    };
    # Prompt is system-wide (also for root): see modules/shell.nix
  };

  # ~/.inputrc: affects bash and every other readline program (python, gdb, ...).
  programs.readline = {
    enable = true;
    bindings = {
      "\\e[A" = "history-search-backward"; # Up:   previous command starting with what's typed
      "\\e[B" = "history-search-forward";  # Down: next command starting with what's typed
    };
    variables = {
      completion-ignore-case = true;       # Tab completion ignores case
    };
  };
}
