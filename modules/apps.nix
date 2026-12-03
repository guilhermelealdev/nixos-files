{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    equibop
    neovim
    spotify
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

    # Music player
    kew
    spotify
  ];

  # LazyVim is not a package; configure manually in ~/.config/nvim.
}
