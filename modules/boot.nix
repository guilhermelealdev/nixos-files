{ config, pkgs, ... }:

{
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    configurationLimit = 10;
  };
  
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.timeout = 1;
}