#mudei
{ config, pkgs, inputs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/.config/nixos-files/dotfiles";
in
{
  home.username = "solverv";
  home.homeDirectory = "/home/solverv";
  home.stateVersion = "27.05";

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    FILE_MANAGER = "luciole";
    QT_QPA_PLATFORM = "xcb";
  };

  # Catppuccin Sky cursor.
  home.pointerCursor = {
    enable = true;
    package = pkgs.catppuccin-cursors.mochaSky;
    name = "catppuccin-mocha-sky-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  xdg.configFile = {
    "cava".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cava";
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
    "kitty".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kitty";
    "rofi".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/rofi";
    "yazi".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/yazi";
    "kew".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kew";
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/niri/config.kdl";
    "starship.toml".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/starship/starship.toml";
    "fastfetch/config.jsonc".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/fastfetch/config.jsonc";
    "fastfetch/themes/noctalia.jsonc".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/fastfetch/themes/noctalia.jsonc";
    };

    xdg.desktopEntries.mocktail = {
    name = "Mocktail";
    comment = "Roblox compatibility runtime";
    exec = "${inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default}/bin/mocktail";
    icon = "mocktail"; # Opcional
    terminal = false;
    categories = [ "Game" ];
  };

  programs.fish = {
    enable = true;
    shellAliases = {
      ll = "eza -1a --icons --group-directories-first";
      ls = "eza --icons --group-directories-first";
      lt = "eza --tree --level=2 --icons";
      clean = "sudo nix-collect-garbage -d";
    };
    functions = {
      rebuild = ''
        sudo nixos-rebuild switch --flake ~/.config/nixos-files#nixos
      '';
      update = ''
        set -l dir ~/.config/nixos-files
        sudo -v; or return
        cd $dir; or return
        nix flake update; or return
        sudo nixos-rebuild switch --flake $dir#nixos
      '';

      sync = ''
        set -l dir ~/.config/nixos-files
        cd $dir; or return
        git add .
        git commit -m "Auto sync: "(date +%Y-%m-%d_%H:%M:%S) || true
        git pull --rebase || true
        git push
      '';
    };
    interactiveShellInit = ''
      function fish_greeting
        fastfetch
      end
    '';
  };

  home.packages = [
    pkgs.eza
    pkgs.bat
    pkgs.python3
    pkgs.lua
    pkgs.starship
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.kew
    pkgs.dbeaver-bin
  ];
}
