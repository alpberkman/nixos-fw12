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
    ./dropbox.nix
    ./mime.nix
    ./theme.nix
    ./nvim.nix
    ./idle.nix
  ];

  # ~/.config/utils: shell scripts called by i3 keybindings. Linked out of
  # store, so edits in /etc/nixos/home/aber/utils apply without a rebuild.
  xdg.configFile."utils".source =
    config.lib.file.mkOutOfStoreSymlink "/etc/nixos/home/aber/utils";
  home.sessionVariables.UTILS = "${config.xdg.configHome}/utils";

  services.polkit-gnome.enable = true;

  home.packages = with pkgs; [
    # Apps
    firefox chromium tor-browser thunderbird
    obsidian anki spotify
    libreoffice calibre
    vscode claude-code

    # Terminal
    st

    # Files, documents, images
    pcmanfm file-roller ffmpegthumbnailer
    zathura poppler-utils
    feh imagemagick

    # Media
    mpv ffmpeg yt-dlp

    # Desktop helpers
    pulseaudio pavucontrol
    brightnessctl playerctl
    maim xdotool xclip
    skippy-xd arandr

    # Command-line tools
    htop curl wget tree rsync zip unzip
    python3
    jq ripgrep
    texliveFull
    gnumake cmake gcc gdb pkg-config
    xev xkill
  ];

  # Same idea as system.stateVersion: the home-manager release this config
  # started on. Don't change it when upgrading.
  home.stateVersion = "26.05";
}
