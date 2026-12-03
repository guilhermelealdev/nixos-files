#mudei

{ config, pkgs, ... }:

{
  # NixOS-level fish enable: required because users.users.solverv.shell = pkgs.fish.
  # Home Manager configures the user's fish config and aliases separately (home.nix).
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
