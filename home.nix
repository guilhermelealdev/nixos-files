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
  home.username = "solverv";
  home.homeDirectory = "/home/solverv";
  home.stateVersion = "27.05";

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

    fuzzel = {
      enable = true;
      settings = {
        main = {
          font = "FiraCode Nerd Font:size=13";
          dpi-aware = "no";
          prompt = ''"󰍉  "'';
          placeholder = "run...";
          lines = 10;
          width = 62;
          horizontal-pad = 24;
          vertical-pad = 20;
          inner-pad = 16;
          line-height = 32;
          image-size-ratio = 0.45;
          letter-spacing = 0;
          layer = "overlay";
          exit-on-keyboard-focus-loss = "yes";
        };
        colors = {
          background = "090a0cf2";
          text = "d4d4d8ff";
          prompt = "b48beaff";
          placeholder = "52525bff";
          input = "f4f4f5ff";
          match = "c4b5fdff";
          selection = "1f1d2bff";
          selection-text = "fafafaff";
          selection-match = "c4b5fdff";
        };
        border = {
          width = 0;
          radius = 6;
        };
        key-bindings = {
          cancel = "Escape Control+g";
          execute = "Return KP_Enter Control+y";
          prev = "Up Control+p Control+k";
          next = "Down Control+n Control+j";
          prev-with-wrap = "none";
          next-with-wrap = "none";
        };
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
      ExecStartPre = "${pkgs.xhost}/bin/xhost +SI:localuser:root";
      ExecStart = "/run/wrappers/bin/sudo DISPLAY=:0 ${pkgs.linuxPackages_zen.nvidiaPackages.legacy_580.settings}/bin/nvidia-settings -a '[gpu:0]/GPUGraphicsClockOffsetAllPerformanceLevels=50' -a '[gpu:0]/GPUMemoryTransferRateOffsetAllPerformanceLevels=100'";
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    FILE_MANAGER = "luciole";
    QT_QPA_PLATFORM = "xcb";
    LIBVA_DRIVER_NAME = "nvidia";
    MOZ_DISABLE_RDD_SANDBOX = "1";
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.catppuccin-cursors.mochaSky;
    name = "catppuccin-mocha-sky-cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  xdg.configFile = {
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

  home.packages = [
    pkgs.eza
    pkgs.bat
    pkgs.python3
    pkgs.lua
    pkgs.starship
    pkgs.yt-dlp
    pkgs.ffmpeg
    pkgs.dbeaver-bin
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
}
