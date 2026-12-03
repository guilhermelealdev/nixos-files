{ config, pkgs, ... }:

{
  # GRUB UEFI bootloader (replaces systemd-boot).
  boot.loader.grub = {
    enable = true;
    device = "nodev";
    efiSupport = true;
    
    # Limit the number of generations shown in the GRUB boot menu.
    configurationLimit = 10;
  };
  
  boot.loader.efi.canTouchEfiVariables = true;
}
