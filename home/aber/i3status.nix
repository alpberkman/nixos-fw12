{ config, pkgs, lib, ... }:

let
  # Index 1..7 = %u (ISO weekday, Monday first).
  weekdays = [ "月" "火" "水" "木" "金" "土" "日" ];

  # The weekday module prints "@wd<N>@"; this replaces it with weekdays[N].
  replaceWeekday = lib.concatStrings
    (lib.imap1 (i: day: "s/@wd${toString i}@/${day}/;") weekdays);
in
{
  # The bar runs this instead of plain i3status (see statusCommand in i3.nix).
  home.packages = [
    (pkgs.writeShellScriptBin "i3status-weekday" ''
      ${pkgs.i3status}/bin/i3status | ${pkgs.gnused}/bin/sed -u '${replaceWeekday}'
    '')
  ];

  programs.i3status = {
    enable = true;
    enableDefault = false;

    general = {
      colors = true;
      output_format = "i3bar"; # auto-detection fails behind the sed wrapper
      interval = 5;
    };

    modules = {
      "wireless _first_" = {
        position = 1;
        settings = {
          format_up = "W: %essid %quality";
          format_down = "W: down";
        };
      };
      "battery all" = {
        position = 2;
        settings = {
          format = "%status %percentage %remaining";
          last_full_capacity = true; # % of the last full charge, not the design capacity
          integer_battery_capacity = true;
        };
      };
      "load" = {
        position = 3;
        settings.format = "%1min";
      };
      "memory" = {
        position = 4;
        settings.format = "%used";
      };
      "tztime date" = {
        position = 5;
        settings.format = "%Y-%m-%d";
      };
      "tztime weekday" = {
        position = 6;
        settings.format = "@wd%u@";
      };
      "tztime time" = {
        position = 7;
        settings.format = "%H:%M:%S";
      };
    };
  };
}
