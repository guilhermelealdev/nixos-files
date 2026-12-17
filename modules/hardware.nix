{ config, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_zen;

  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"
  ];

  hardware.enableAllFirmware = true;
  hardware.usb-modeswitch.enable = true;
  boot.kernelModules = [
    "rtw88_8188gu"
    "tcp_bbr"
  ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  boot.kernel.sysctl = {
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "cake";
  };

  powerManagement.cpuFreqGovernor = "performance";
}
