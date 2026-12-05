{ config, pkgs, inputs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;

    # Mitigate black window issue with xwayland-satellite.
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
    inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
