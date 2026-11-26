# Home-manager config for aber. Imports for git, tmux, i3, ... get added here.
{ config, pkgs, ... }:

{
  imports = [
    ./git.nix
    ./tmux.nix
    ./bash.nix
    ./i3.nix
    ./dunst.nix
    ./picom.nix
    ./i3status.nix
  ];

  # ~/.config/utils: shell scripts called by i3 keybindings. Linked out of
  # store, so edits in /etc/nixos/home/aber/utils apply without a rebuild.
  xdg.configFile."utils".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/home/aber/utils";
  home.sessionVariables.UTILS = "${config.xdg.configHome}/utils";

  home.packages = with pkgs; [
    thunderbird
    firefox
    claude-code
    vscode
    st
    htop
    pcmanfm zip unzip
    ffmpeg mpv yt-dlp spotify
    chromium arandr lxterminal anki

    pulseaudio
    brightnessctl
    playerctl
    xfce4-screenshooter
    pavucontrol
    obsidian
    skippy-xd
  ];

  # Same idea as system.stateVersion: the home-manager release this config
  # started on. Don't change it when upgrading.
  home.stateVersion = "26.05";
}
