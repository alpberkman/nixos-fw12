{ pkgs, ... }:

{
  services.xidlehook = {
    enable = true;
    not-when-audio = true;
    not-when-fullscreen = true;
    timers = [
      {
        delay = 600;
        command = "${pkgs.xset}/bin/xset dpms force off";
      }
    ];
  };

  systemd.user.services.xidlehook.Service.ExecStartPre =
    "${pkgs.xset}/bin/xset s off dpms 0 0 0";
}
