{ config, pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;

    package = pkgs.steam.override {
      extraArgs = "-cef-disable-gpu-compositing";
    };
  };

  environment.systemPackages = with pkgs; [
    protonup-qt
    prismlauncher
    lutris
    melonds
    azahar
    appimage-run
  ];
}
