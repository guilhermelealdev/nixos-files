{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    discord
    neovim
    yazi
    ani-cli
    proton-pass
    git
    flatpak
    usbutils
    usb-modeswitch    
    # Clipboard and screenshot tools.
    cliphist
    wl-clipboard
    grim
    slurp
    wayfreeze
  ];

  # LazyVim is not a package; configure manually in ~/.config/nvim.
}
