# Graphical desktop: X11, LightDM, i3 (default session) and LXQt, plus printing.
{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.desktopManager.lxqt.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.displayManager.defaultSession = "none+i3";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
    options = "caps:swapescape";
  };
  console.useXkbConfig = true;

  services.printing.enable = true;

  programs.firefox.enable = true;
}
