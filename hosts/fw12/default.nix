# fw12: Framework Laptop 12.
# Only things specific to this machine live here; shared config is in ../../modules.
{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./framework.nix
    ../../modules/base.nix
    ../../modules/users.nix
    ../../modules/networking.nix
    ../../modules/audio.nix
    ../../modules/desktop.nix
    ../../modules/shell.nix
  ];

  networking.hostName = "fw12";

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Latest kernel: this CPU (Intel Core Series 3) is new and needs recent drivers.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # The NixOS release this machine was first installed with. Never change it;
  # it does not control which packages you get. See `man configuration.nix`.
  system.stateVersion = "26.05";
}
