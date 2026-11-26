# tmux. Generates ~/.config/tmux/tmux.conf.
{ config, pkgs, ... }:

{
  programs.tmux = {
    enable = true;

    keyMode = "vi";         # vi keys in copy mode (prefix [ to enter)
    mouse = false;          # terminal handles mouse: normal text selection
    historyLimit = 50000;   # scrollback lines per pane (tmux default: 2000)

    # home-manager's defaults differ from tmux's for these; restore tmux's.
    terminal = "tmux-256color"; # HM default "screen" breaks colours/italics
    clock24 = true;             # HM default is a 12-hour clock

    # Raw tmux.conf lines for things without a dedicated option.
    extraConfig = ''
      # PageUp enters copy mode and scrolls up, except in full-screen apps
      # (vim, less, ...) which get PageUp as usual.
      bind -n PageUp if -F '#{alternate_on}' 'send-keys PageUp' 'copy-mode -eu'
    '';
  };
}
