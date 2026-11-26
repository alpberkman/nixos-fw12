# Home-manager config for aber. Imports for git, tmux, i3, ... get added here.
{ config, pkgs, ... }:

{
  imports = [
    ./git.nix
  ];

  home.packages = with pkgs; [
    thunderbird
    firefox
    claude-code
    vscode
    st
    tmux
    htop
    pcmanfm
    ffmpeg mpv yt-dlp spotify
    chromium arandr lxterminal anki
  ];

  # Same idea as system.stateVersion: the home-manager release this config
  # started on. Don't change it when upgrading.
  home.stateVersion = "26.05";
}
