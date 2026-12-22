{
  config,
  pkgs,
  inputs,
  ...
}:

let
  dotfiles = "${config.home.homeDirectory}/.config/nixos-files/dotfiles";

  mocktail-stable =
    inputs.mocktail.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs
      (old: {
        postInstall = (old.postInstall or "") + ''
          rm -f $out/share/applications/*.desktop
        '';
      });

  mocktail-nightly =
    inputs.mocktail-nightly.packages.${pkgs.stdenv.hostPlatform.system}.default.overrideAttrs
      (old: {
        postInstall = (old.postInstall or "") + ''
          rm -f $out/share/applications/*.desktop
        '';
      });
in
{
  imports = [
    ./modules/noctalia.nix
    ./modules/ai.nix
    inputs.sops-nix.homeManagerModules.sops
  ];

  home.username = "solverv";
  home.homeDirectory = "/home/solverv";
  home.stateVersion = "27.05";

  sops = {
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    defaultSopsFile = ./secrets.yaml;
    defaultSopsFormat = "yaml";
    secrets.nvidia_api_key = { };
  };

  programs = {
    git = {
      enable = true;
      settings = {
        user = {
          name = "guilhermelealdev";
          email = "236849670+guilhermelealdev@users.noreply.github.com";
        };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
      };
    };

    fish = {
      enable = true;
      shellAliases = {
        ll = "eza -1a --icons --group-directories-first";
        ls = "eza --icons --group-directories-first";
        lt = "eza --tree --level=2 --icons";
        clean = "sudo nix-collect-garbage -d";
        music = "yt-dlp -x --audio-format mp3 --audio-quality 0 -f bestaudio --embed-metadata --embed-thumbnail --output '%(title)s.%(ext)s' -P ~/Music";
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
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    FILE_MANAGER = "luciole";
    QT_QPA_PLATFORM = "wayland;xcb";
    MOZ_DISABLE_RDD_SANDBOX = "1";
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "24";
    XDG_ICON_THEME = "Papirus-Dark";
    LIBVA_DRIVER_NAME = "nvidia";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      icon-theme = "Papirus-Dark";
      cursor-theme = "Bibata-Modern-Classic";
    };
  };

  xdg.enable = true;

  xdg.configFile = {
    "walker/themes".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/walker/themes";

    "fastfetch" = {
      source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/fastfetch";
      force = true;
    };
    "cava".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cava";
    "nvim".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
    "kitty".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kitty";
    "yazi".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/yazi";
    "kew".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kew";
    "niri/config.kdl".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/niri/config.kdl";
    "starship.toml".source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/starship/starship.toml";
  };

  xdg.dataFile."icons/hicolor" = {
    source = "${mocktail-stable}/share/icons/hicolor";
    recursive = true;
  };

  home.packages = with pkgs; [
    adwaita-icon-theme
    hicolor-icon-theme
    papirus-icon-theme
    eza
    bat
    python3
    lua
    starship
    yt-dlp
    ffmpeg
    dbeaver-bin
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    mocktail-stable
    mocktail-nightly
  ];

  xdg.desktopEntries = {
    mocktail-stable = {
      name = "Mocktail (stable)";
      comment = "Roblox compatibility runtime (Stable)";
      exec = "${mocktail-stable}/bin/mocktail";
      icon = "mocktail";
      terminal = false;
      categories = [ "Game" ];
    };

    mocktail-nightly = {
      name = "Mocktail (Nightly)";
      comment = "Roblox compatibility runtime (Nightly)";
      exec = "${mocktail-nightly}/bin/mocktail";
      icon = "mocktail";
      terminal = false;
      categories = [ "Game" ];
    };
  };

  systemd.user.services.nvidia-overclock = {
    Unit = {
      Description = "Apply NVIDIA Overclock";
      After = [ "graphical-session.target" ];
      PartOf = [ "graphical-session.target" ];
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
    Service = {
      Type = "oneshot";
      Environment = "DISPLAY=:0";
      ExecStart = "${pkgs.linuxPackages_zen.nvidiaPackages.legacy_580.settings}/bin/nvidia-settings -a '[gpu:0]/GPUGraphicsClockOffsetAllPerformanceLevels=50' -a '[gpu:0]/GPUMemoryTransferRateOffsetAllPerformanceLevels=100'";
    };
  };
}
