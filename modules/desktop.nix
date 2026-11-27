# Graphical desktop: X11, LightDM, i3 (default session) and Openbox, fonts, printing, night light.
{ config, pkgs, ... }:

{
  services.xserver.enable = true;
  services.xserver.windowManager.i3.enable = true;
  services.xserver.windowManager.openbox.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.displayManager.defaultSession = "none+i3";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
    options = "caps:swapescape";
  };
  console.useXkbConfig = true;

  services.keyd = {
    enable = true;
    keyboards.mk321bt = {
      ids = [ "245a:8276" ];
      settings.main = {
        a = "space";
        b = "1";
        c = "r";
      };
    };
  };

  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  services.autorandr.enable = true;

  # The autorandr module only reacts to hotplug and resume, not to the lid.
  systemd.services.autorandr-lid-listener = {
    description = "Run autorandr when the lid opens or closes";
    wantedBy = [ "multi-user.target" ];
    path = with pkgs; [ libinput coreutils gnugrep systemd ];
    serviceConfig = {
      Restart = "always";
      RestartSec = 30;
    };
    script = ''
      stdbuf -oL libinput debug-events \
        | grep -E --line-buffered '^[[:space:]-]+event[0-9]+[[:space:]]+SWITCH_TOGGLE[[:space:]]' \
        | while read -r _; do systemctl start autorandr.service; done
    '';
  };

  services.gvfs.enable = true;
  services.gnome.gnome-keyring.enable = true;
  programs.dconf.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = "gtk";
  };

  services.printing = {
    enable = true;
    drivers = [ pkgs.gutenprint ];
  };
  programs.system-config-printer.enable = true;

  services.redshift = {
    enable = true;
    temperature = {
      day = 6500;
      night = 5500;
    };
  };
  location.provider = "geoclue2";

  programs.firefox.enable = true;
}
