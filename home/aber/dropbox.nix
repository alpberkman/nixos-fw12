{ config, lib, pkgs, ... }:

{
  services.dropbox.enable = true;

  systemd.user.services.dropbox.Service = {
    Environment = lib.mkForce [ "HOME=/home/aber" "DISPLAY=" ];
    PIDFile = lib.mkForce "/home/aber/.dropbox/dropbox.pid";
  };
}
