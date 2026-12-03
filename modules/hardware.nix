{ config, pkgs, ... }:

{
  # Kernel pinned to 6.18 for NVIDIA legacy driver compatibility.
  boot.kernelPackages = pkgs.linuxPackages_6_18;

  # Wi-Fi RTL8188GU.
  hardware.enableAllFirmware = true;
  hardware.usb-modeswitch.enable = true;
  boot.kernelModules = [ "rtw88_8188gu" ];

  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;

  # NVIDIA legacy driver for GTX 750 Ti.
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };

  # Force CPU into maximum performance state.
  powerManagement.cpuFreqGovernor = "performance";
}
