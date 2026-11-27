# Framework Laptop 12 (Intel Core Series 3) hardware tweaks.
# Based on nixos-hardware's framework/12-inch/common module, minus the
# 13th-gen-specific bits (pinctrl_tigerlake) that don't apply to this CPU.
{ config, lib, pkgs, ... }:

{
  # Firmware blobs (WiFi, GPU, Bluetooth) and CPU microcode updates.
  hardware.enableRedistributableFirmware = true;

  # BIOS / EC / peripheral firmware updates: `fwupdmgr refresh && fwupdmgr update`
  services.fwupd.enable = true;

  # Accelerometer, so tablet mode / screen orientation can be detected.
  hardware.sensor.iio.enable = true;

  # Power management. Framework recommends power-profiles-daemon over TLP.
  services.power-profiles-daemon.enable = true;
  services.thermald.enable = true;
  powerManagement.enable = true;

  systemd.services.battery-charge-limit = {
    description = "Limit battery charging to 80%";
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.framework-tool}/bin/framework_tool --charge-limit 80";
    };
  };

  # Weekly TRIM for the NVMe SSD.
  services.fstrim.enable = true;

  # Intel GPU video acceleration (VA-API / oneVPL), used by mpv, ffmpeg and browsers.
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      vpl-gpu-rt
    ];
  };
  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

  environment.systemPackages = with pkgs; [
    framework-tool # Framework EC tool: battery charge limit, LEDs, etc.
    powertop
  ];
}
