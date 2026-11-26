# User accounts.
{ config, pkgs, ... }:

{
  users.users.aber = {
    isNormalUser = true;
    description = "Alp Berkman";
    extraGroups = [ "networkmanager" "wheel" ];
    # These move to home-manager (home/aber) in a later step.
    packages = with pkgs; [
      thunderbird
      firefox
      claude-code
      vscode
      git
      st
      tmux
      htop
      pcmanfm
      ffmpeg mpv yt-dlp spotify
      chromium arandr lxterminal anki
    ];
  };
}
