# Dunst notification daemon (shows dunstify popups from ./utils scripts).
# Generates ~/.config/dunst/dunstrc and runs dunst as a systemd user service.
# Only settings that differ from dunst's defaults are listed.
{ config, pkgs, ... }:

{
  services.dunst = {
    enable = true;

    settings = {
      global = {
        follow = "mouse";          # show on the monitor with the mouse
        font = "Monospace 13";
        offset = "(30, 50)";       # from the top-right corner (old geometry -30+50)
        notification_limit = 0;    # no limit on visible notifications
        transparency = 5;
        min_icon_size = 0;
        max_icon_size = 32;

        # Defaults point at /usr/bin, which doesn't exist on NixOS.
        dmenu = "${pkgs.dmenu}/bin/dmenu -p dunst:";
        browser = "${pkgs.xdg-utils}/bin/xdg-open";
      };

      urgency_low.timeout = 3;      # seconds
      urgency_normal.timeout = 5;
      urgency_critical.timeout = 10;
    };
  };
}
