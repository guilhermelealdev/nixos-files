{ config, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_6_18;

  hardware.enableAllFirmware = true;
  hardware.usb-modeswitch.enable = true;
  boot.kernelModules = [ "rtw88_8188gu" "tcp_bbr" ];

  hardware.enableRedistributableFirmware = true;
  hardware.graphics.enable = true;

  boot.kernel.sysctl = {
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "cake";
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    powerManagement.enable = true;
    nvidiaPersistenced = true;
  };

  powerManagement.cpuFreqGovernor = "performance";
}