{ config, pkgs, ... }:

{
  boot.kernelPackages = pkgs.linuxPackages_zen;

  hardware.enableAllFirmware = true;
  hardware.usb-modeswitch.enable = true;
  boot.kernelModules = [
    "rtw88_8188gu"
    "tcp_bbr"
  ];

  hardware.graphics.enable = true;

  boot.kernel.sysctl = {
    "net.ipv4.tcp_congestion_control" = "bbr";
    "net.core.default_qdisc" = "cake";
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  services.xserver.deviceSection = ''
    Option "Coolbits" "28"
  '';

  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    powerManagement.enable = true;
    nvidiaPersistenced = true;
    nvidiaSettings = true;
  };

  powerManagement.cpuFreqGovernor = "performance";
}
