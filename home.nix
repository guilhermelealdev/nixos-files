{ config, pkgs, inputs, ... }:

{
  home.username = "solverv";
  home.homeDirectory = "/home/solverv";
  home.stateVersion = "27.05";

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # Catppuccin Sky cursor.
  home.pointerCursor = {
    enable = true;
    name = "catppuccin-mocha-sky-cursors";
    package = pkgs.catppuccin-cursors.mochaSky;
    size = 24;
    gtk.enable = true;
  };

  # Dotfiles management.
  # We link entire directories to ensure subfolders (like themes and shaders) are copied.
  xdg.configFile = {
    "fastfetch".source = ./dotfiles/fastfetch;
    "cava".source = ./dotfiles/cava;
    "nvim".source = ./dotfiles/nvim;
    "kitty".source = ./dotfiles/kitty;
    "rofi".source = ./dotfiles/rofi;
    "yazi".source = ./dotfiles/yazi;
    "kew".source = ./dotfiles/kew;
    "niri".source = ./dotfiles/niri; # Apontando para a pasta dentro de dotfiles
    "starship.toml".source = ./dotfiles/starship/starship.toml;
  };

  programs.starship = {
    enable = true;
    # Nota: O Home Manager pode gerar um starship.toml próprio.
    # Se o seu customizado não estiver sendo lido, podemos remover o enable e deixar só o xdg.configFile.
    settings = { };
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
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
