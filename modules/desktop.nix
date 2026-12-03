{ config, pkgs, ... }:
{
  programs.niri.enable = true;
  services.gvfs.enable = true;

  xdg = {
    mime.defaultApplications = {
      "inode/directory" = [ "luciole.desktop" ];
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];
  };

  fonts.packages = with pkgs; [ nerd-fonts.fira-code ];
  fonts.fontconfig.defaultFonts.monospace = [ "FiraCode Nerd Font" ];

  environment.systemPackages = with pkgs; [
    kitty
    rofi
    noctalia
    catppuccin-cursors.mochaSky

    # Media and CLI tools
    mpv
    imv
    zathura
    obs-studio

    # Bridge for X11 apps
    xwayland-satellite
  ];

  # Noctalia Greeter (mantido).
  services.displayManager.noctalia-greeter.enable = true;

  services.displayManager.autoLogin = {
    enable = true;
    user = "solverv";
  };

  services.displayManager.defaultSession = "niri";
}