{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    equibop
    neovim
    yazi
    ani-cli
    proton-pass
    git
    usbutils
    usb-modeswitch
    cliphist
    wl-clipboard
    grim
    slurp
    wayfreeze
    kew
    proton-vpn
    wireguard-tools
  ];
}
