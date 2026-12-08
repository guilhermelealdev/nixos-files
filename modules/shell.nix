{ config, pkgs, ... }:
{
  programs.fish.enable = true;
  programs.starship = {
    enable = true;
  };
  environment.systemPackages = with pkgs; [
    btop
    fastfetch
    cava
    cmatrix
    asciiquarium
  ];
}
