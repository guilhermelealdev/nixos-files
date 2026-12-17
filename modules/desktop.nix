{ config, pkgs, ... }:

{
  programs.niri.enable = true;
  services.gvfs.enable = true;

  xdg = {
    mime.defaultApplications = {
      "inode/directory" = [ "luciole.desktop" ];
    };
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-gtk
        xdg-desktop-portal-gnome
      ];
    };
  };

  fonts.packages = with pkgs; [ nerd-fonts.fira-code ];
  fonts.fontconfig.defaultFonts.monospace = [ "FiraCode Nerd Font" ];

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
  };

  environment.systemPackages = with pkgs; [
    kitty
    noctalia
    bibata-cursors

    mpv
    imv
    zathura
    obs-studio

    xwayland-satellite
  ];

  services.displayManager.noctalia-greeter.enable = true;

  services.displayManager.autoLogin = {
    enable = true;
    user = "solverv";
  };

  services.displayManager.defaultSession = "niri";
}
